class LessonsController < ApplicationController
  before_action :require_login
  before_action :set_course_and_lesson
  before_action :check_enrollment

  def show
    @next_lesson = @lesson.next_lesson
    @prev_lesson = @lesson.prev_lesson
    @course_lessons = @course.lessons.order(:order)
  end

  private

  def set_course_and_lesson
    @course = Course.find(params[:course_id])
    @lesson = @course.lessons.find(params[:id])
  end

  def check_enrollment
    unless current_user.enrolled_in?(@course)
      redirect_to course_path(@course), alert: '이 강의를 수강하려면 먼저 수강신청을 해주세요.'
    end
  end
end
