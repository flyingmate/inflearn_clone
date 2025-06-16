class SessionsController < ApplicationController
  def new
    # 이미 로그인한 사용자는 홈으로 리다이렉트
    redirect_to root_url if logged_in?
  end

  def create
    user = User.find_by(email: params[:session][:email].downcase)
    
    if user && user.authenticate(params[:session][:password])
      # 로그인 성공
      log_in user
      flash[:notice] = '로그인되었습니다.'
      
      # 리다이렉트 (이전 페이지 또는 기본값)
      redirect_back_or root_url
    else
      # 로그인 실패
      flash.now[:alert] = '이메일 또는 비밀번호가 올바르지 않습니다.'
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    log_out
    flash[:notice] = '로그아웃되었습니다.'
    redirect_to root_url
  end
  
  private
  
  # 사용자가 요청한 URL 또는 기본 URL로 리다이렉트
  def redirect_back_or(default)
    redirect_to(session[:forwarding_url] || default)
    session.delete(:forwarding_url)
  end
  
  # 요청한 URL을 저장
  def store_location
    session[:forwarding_url] = request.original_url if request.get?
  end
end
