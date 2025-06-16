class PaymentsController < ApplicationController
  before_action :require_login
  protect_from_forgery except: [:webhook]
  
  def new
    @cart_items = current_user.cart_items.includes(:course)
    
    if @cart_items.empty?
      flash[:alert] = "장바구니가 비어있습니다."
      redirect_to cart_path
      return
    end
    
    @total_amount = @cart_items.sum { |item| item.course.price }
    @order_id = Payment.generate_order_id
    
    # 결제 정보 생성
    @payment = current_user.payments.build(
      order_id: @order_id,
      amount: @total_amount,
      status: 'pending',
      customer_name: current_user.name,
      customer_email: current_user.email,
      course_items: @cart_items.map do |item|
        {
          course_id: item.course.id,
          title: item.course.title,
          price: item.course.price,
          instructor: item.course.instructor.name
        }
      end
    )
    
    unless @payment.save
      flash[:alert] = "결제 정보 생성에 실패했습니다: #{@payment.errors.full_messages.join(', ')}"
      redirect_to cart_path
      return
    end
  end
  
  def success
    order_id = params[:orderId]
    payment_key = params[:paymentKey]
    amount = params[:amount]&.to_i
    
    @payment = current_user.payments.find_by(order_id: order_id)
    
    unless @payment
      flash[:alert] = "결제 정보를 찾을 수 없습니다."
      redirect_to cart_path
      return
    end
    
    # 토스페이먼츠 API로 결제 승인 요청
    begin
      toss_response = approve_payment(payment_key, order_id, amount)
      
      if toss_response[:success]
        @payment.complete_payment!({
          payment_key: payment_key,
          method: toss_response[:data]['method'],
          card_type: toss_response[:data]['card']&.dig('cardType')
        })
        
        flash[:notice] = "결제가 성공적으로 완료되었습니다!"
        redirect_to my_courses_path
      else
        @payment.fail_payment!(toss_response[:error])
        flash[:alert] = "결제 승인에 실패했습니다: #{toss_response[:error]}"
        redirect_to payments_fail_path(order_id: order_id)
      end
    rescue => e
      @payment.fail_payment!(e.message)
      Rails.logger.error "Payment approval error: #{e.message}"
      flash[:alert] = "결제 처리 중 오류가 발생했습니다."
      redirect_to payments_fail_path(order_id: order_id)
    end
  end
  
  def fail
    order_id = params[:orderId] || params[:order_id]
    code = params[:code]
    message = params[:message]
    
    @payment = current_user.payments.find_by(order_id: order_id) if order_id
    
    if @payment
      @payment.fail_payment!("#{code}: #{message}")
    end
    
    @error_message = message || "결제가 실패했습니다."
    @error_code = code
  end
  
  def show
    @payment = current_user.payments.find(params[:id])
  rescue ActiveRecord::RecordNotFound
    flash[:alert] = "결제 내역을 찾을 수 없습니다."
    redirect_to my_courses_path
  end
  
  # 웹훅 처리 (향후 구현)
  def webhook
    # 토스페이먼츠 웹훅 처리 로직
    head :ok
  end
  
  private
  
  def approve_payment(payment_key, order_id, amount)
    require 'net/http'
    require 'json'
    require 'base64'
    
    # 토스페이먼츠 API 설정
    secret_key = Rails.application.credentials.toss_payments&.dig(:secret_key) || ENV['TOSS_PAYMENTS_SECRET_KEY']
    
    unless secret_key
      return { success: false, error: "토스페이먼츠 시크릿 키가 설정되지 않았습니다." }
    end
    
    uri = URI('https://api.tosspayments.com/v1/payments/confirm')
    http = Net::HTTP.new(uri.host, uri.port)
    http.use_ssl = true
    
    request = Net::HTTP::Post.new(uri)
    request['Authorization'] = "Basic #{Base64.strict_encode64("#{secret_key}:")}"
    request['Content-Type'] = 'application/json'
    request.body = {
      paymentKey: payment_key,
      orderId: order_id,
      amount: amount
    }.to_json
    
    response = http.request(request)
    response_data = JSON.parse(response.body)
    
    if response.code == '200'
      { success: true, data: response_data }
    else
      error_message = response_data['message'] || '알 수 없는 오류가 발생했습니다.'
      { success: false, error: error_message }
    end
  rescue => e
    { success: false, error: e.message }
  end
end
