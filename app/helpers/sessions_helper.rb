module SessionsHelper
  # 사용자 로그인
  def log_in(user)
    session[:user_id] = user.id
  end

  # 현재 로그인한 사용자 반환
  def current_user
    @current_user ||= User.find_by(id: session[:user_id]) if session[:user_id]
  end

  # 사용자가 로그인 중인지 확인
  def logged_in?
    !current_user.nil?
  end

  # 사용자 로그아웃
  def log_out
    session.delete(:user_id)
    @current_user = nil
  end

  # 강사 권한 확인
  def require_instructor
    unless logged_in? && current_user.instructor?
      flash[:alert] = '강사 권한이 필요합니다.'
      redirect_to root_path
    end
  end

  # 관리자 권한 확인
  def require_admin
    unless logged_in? && current_user.admin?
      flash[:alert] = '관리자 권한이 필요합니다.'
      redirect_to root_path
    end
  end

  # 로그인 필요 확인
  def require_login
    unless logged_in?
      flash[:alert] = '로그인이 필요합니다.'
      redirect_to login_path
    end
  end
end
