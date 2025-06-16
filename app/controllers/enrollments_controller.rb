class EnrollmentsController < ApplicationController
  before_action :require_login
  
  def index
    @enrollments = current_user.enrollments.includes(:course).paginate(page: params[:page], per_page: 8)
  end

  def create
    @course = Course.find(params[:course_id])
    
    # 이미 수강 중인지 확인
    if current_user.enrolled_courses.include?(@course)
      flash[:alert] = '이미 수강 중인 강의입니다.'
      redirect_to course_path(@course)
      return
    end
    
    @enrollment = current_user.enrollments.build(course: @course, status: :in_progress, progress: 0)
    
    if @enrollment.save
      flash[:notice] = '강의 수강신청이 완료되었습니다.'
      redirect_to course_lesson_path(@course, @course.lessons.first) if @course.lessons.any?
    else
      flash[:alert] = '수강신청에 실패했습니다. ' + @enrollment.errors.full_messages.join(', ')
      redirect_to course_path(@course)
    end
  end

  def update
    @enrollment = current_user.enrollments.find(params[:id])
    
    if @enrollment.update(enrollment_params)
      flash[:notice] = '진도가 업데이트되었습니다.'
      redirect_to my_courses_path
    else
      flash[:alert] = '진도 업데이트에 실패했습니다.'
      redirect_to my_courses_path
    end
  end
  
  def mark_completed
    @enrollment = current_user.enrollments.find(params[:id])
    @enrollment.update(status: :completed, progress: 100)
    
    flash[:notice] = '강의를 완료했습니다!'
    redirect_to my_courses_path
  end
  
  private
  
  def enrollment_params
    params.require(:enrollment).permit(:progress)
  end
end
