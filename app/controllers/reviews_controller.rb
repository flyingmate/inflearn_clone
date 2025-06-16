class ReviewsController < ApplicationController
  before_action :require_login
  before_action :set_course
  before_action :check_enrollment
  before_action :check_existing_review
  
  def create
    @review = @course.reviews.build(review_params)
    @review.user = current_user
    
    if @review.save
      flash[:notice] = '리뷰가 성공적으로 작성되었습니다.'
      redirect_to @course
    else
      flash[:alert] = '리뷰 작성에 실패했습니다. 다시 시도해주세요.'
      redirect_to @course
    end
  end
  
  private
  
  def set_course
    @course = Course.find(params[:course_id])
  end
  
  def review_params
    params.require(:review).permit(:content, :rating)
  end
  
  def check_enrollment
    unless current_user.enrolled_courses.include?(@course)
      flash[:alert] = '수강 중인 강의에만 리뷰를 작성할 수 있습니다.'
      redirect_to @course
    end
  end
  
  def check_existing_review
    if current_user.reviews.exists?(course: @course)
      flash[:alert] = '이미 이 강의에 리뷰를 작성하셨습니다.'
      redirect_to @course
    end
  end
end
