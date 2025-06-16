class UsersController < ApplicationController
  before_action :require_login, only: [:show, :edit, :update]
  before_action :correct_user, only: [:edit, :update]
  
  def new
    @user = User.new
  end

  def create
    @user = User.new(user_params)
    
    if @user.save
      log_in(@user)
      flash[:notice] = '회원가입이 완료되었습니다.'
      redirect_to root_path
    else
      render :new, status: :unprocessable_entity
    end
  end

  def show
    @user = User.find(params[:id])
    @enrolled_courses = @user.enrolled_courses.paginate(page: params[:page], per_page: 8)
    
    if @user.instructor?
      @instructor_courses = @user.courses.paginate(page: params[:page], per_page: 8)
    end
  end

  def edit
    @user = User.find(params[:id])
  end

  def update
    @user = User.find(params[:id])
    
    # 비밀번호가 비어있으면 비밀번호 관련 파라미터 제거
    update_params = user_params
    if update_params[:password].blank?
      update_params = update_params.except(:password, :password_confirmation)
    end
    
    if @user.update(update_params)
      flash[:notice] = '프로필이 업데이트되었습니다.'
      redirect_to @user
    else
      render :edit, status: :unprocessable_entity
    end
  end
  
  private
  
  def user_params
    params.require(:user).permit(:name, :email, :password, :password_confirmation, :profile_image)
  end
  
  def correct_user
    @user = User.find(params[:id])
    redirect_to(root_url) unless current_user?(@user)
  end
  
  def current_user?(user)
    user && user == current_user
  end
end
