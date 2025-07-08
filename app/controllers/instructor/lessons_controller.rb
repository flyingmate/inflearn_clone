class Instructor::LessonsController < ApplicationController
  before_action :require_login
  before_action :require_instructor
  before_action :load_course
  before_action :load_lesson, only: [:show, :edit, :update, :destroy]

  def index
    @lessons = @course.lessons.order(Arel.sql('`order`'))
    @total_lessons = @lessons.count
    @total_duration = @lessons.sum(:duration)
  end

  def show
  end

  def new
    @lesson = @course.lessons.build
    @next_order = (@course.lessons.maximum(:order) || 0) + 1
  end

  def create
    @lesson = @course.lessons.build(lesson_params)
    
    if @lesson.save
      redirect_to instructor_course_lessons_path(@course), notice: '수업이 성공적으로 생성되었습니다.'
    else
      @next_order = (@course.lessons.maximum(:order) || 0) + 1
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @lesson.update(lesson_params)
      redirect_to instructor_course_lessons_path(@course), notice: '수업이 성공적으로 수정되었습니다.'
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @lesson.destroy
    redirect_to instructor_course_lessons_path(@course), notice: '수업이 성공적으로 삭제되었습니다.'
  end

  private

  def load_course
    @course = current_user.courses.find(params[:course_id])
  rescue ActiveRecord::RecordNotFound
    redirect_to instructor_courses_path, alert: '강의를 찾을 수 없습니다.'
  end

  def load_lesson
    @lesson = @course.lessons.find(params[:id])
  rescue ActiveRecord::RecordNotFound
    redirect_to instructor_course_lessons_path(@course), alert: '수업을 찾을 수 없습니다.'
  end

  def lesson_params
    params.require(:lesson).permit(:title, :content, :video_url, :order, :description, :duration, :thumbnail_url, :image, :video)
  end
end
