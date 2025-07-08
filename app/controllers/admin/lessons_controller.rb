class Admin::LessonsController < Admin::ApplicationController
  before_action :set_lesson, only: [:show, :edit, :update, :destroy]
  
  def index
    @lessons = Lesson.joins(:course)
                    .includes(course: :instructor)
                    .order(created_at: :desc)
                    .page(params[:page])
  end
  
  def show
  end
  
  def edit
  end
  
  def update
    if @lesson.update(lesson_params)
      redirect_to admin_lesson_path(@lesson), notice: '수업 정보가 성공적으로 업데이트되었습니다.'
    else
      render :edit, status: :unprocessable_entity
    end
  end
  
  def destroy
    @lesson.destroy
    redirect_to admin_lessons_path, notice: '수업이 삭제되었습니다.'
  end
  
  private
  
  def set_lesson
    @lesson = Lesson.find(params[:id])
  end
  
  def lesson_params
    params.require(:lesson).permit(:title, :content, :duration, :course_id)
  end
end