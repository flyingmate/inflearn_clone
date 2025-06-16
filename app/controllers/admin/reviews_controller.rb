class Admin::ReviewsController < Admin::ApplicationController
  before_action :set_review, only: [:show, :edit, :update, :destroy]
  
  def index
    @reviews = Review.includes(:user, course: :instructor)
                    .order(created_at: :desc)
                    .page(params[:page])
  end
  
  def show
  end
  
  def edit
  end
  
  def update
    if @review.update(review_params)
      redirect_to admin_review_path(@review), notice: '리뷰 정보가 성공적으로 업데이트되었습니다.'
    else
      render :edit, status: :unprocessable_entity
    end
  end
  
  def destroy
    @review.destroy
    redirect_to admin_reviews_path, notice: '리뷰가 삭제되었습니다.'
  end
  
  private
  
  def set_review
    @review = Review.find(params[:id])
  end
  
  def review_params
    params.require(:review).permit(:rating, :content)
  end
end