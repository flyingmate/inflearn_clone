class Instructor::CoursesController < ApplicationController
  before_action :require_login
  before_action :require_instructor
  before_action :set_course, only: [:edit, :update, :destroy]
  before_action :check_owner, only: [:edit, :update, :destroy]
  
  def index
    @courses = current_user.courses.paginate(page: params[:page], per_page: 10)
  end

  def new
    @course = Course.new
  end

  def create
    @course = current_user.courses.build(course_params)
    
    if @course.save
      flash[:notice] = '강의가 성공적으로 생성되었습니다.'
      redirect_to instructor_courses_path
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @course.update(course_params)
      flash[:notice] = '강의가 업데이트되었습니다.'
      redirect_to instructor_courses_path
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @course.destroy
    flash[:notice] = '강의가 삭제되었습니다.'
    redirect_to instructor_courses_path
  end
  
  private
  
  def set_course
    @course = Course.find(params[:id])
  end
  
  def check_owner
    unless @course.instructor == current_user
      flash[:alert] = '다른 강사의 강의를 수정할 수 없습니다.'
      redirect_to instructor_courses_path
    end
  end
  
  def course_params
    params.require(:course).permit(:title, :description, :price, :level, :category, :thumbnail, :duration)
  end
  
  def require_instructor
    unless current_user.instructor?
      flash[:alert] = '강사 권한이 필요합니다.'
      redirect_to root_path
    end
  end
end
