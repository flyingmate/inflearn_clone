class Admin::CoursesController < Admin::ApplicationController
  before_action :set_course, only: [:show, :edit, :update, :destroy]
  
  def index
    @courses = Course.includes(:instructor, :enrollments, :reviews)
                    .order(created_at: :desc)
                    .page(params[:page])
  end
  
  def show
  end
  
  def edit
  end
  
  def update
    if @course.update(course_params)
      redirect_to admin_course_path(@course), notice: '강의 정보가 성공적으로 업데이트되었습니다.'
    else
      render :edit, status: :unprocessable_entity
    end
  end
  
  def destroy
    @course.destroy
    redirect_to admin_courses_path, notice: '강의가 삭제되었습니다.'
  end
  
  private
  
  def set_course
    @course = Course.find(params[:id])
  end
  
  def course_params
    params.require(:course).permit(:title, :description, :price, :category, :instructor_id)
  end
end