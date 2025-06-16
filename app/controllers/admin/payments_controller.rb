class Admin::PaymentsController < Admin::ApplicationController
  before_action :set_payment, only: [:show, :destroy]
  
  def index
    @payments = Payment.includes(:user)
                      .order(created_at: :desc)
                      .page(params[:page])
  end
  
  def show
  end
  
  def destroy
    @payment.destroy
    redirect_to admin_payments_path, notice: '결제 정보가 삭제되었습니다.'
  end
  
  private
  
  def set_payment
    @payment = Payment.find(params[:id])
  end
end