class CoursesController < ApplicationController
  def index
    @courses = Course.all
    
    if params[:category].present?
      @courses = @courses.where(category: params[:category])
      @category = params[:category]
    end
    
    if params[:level].present?
      @courses = @courses.where(level: params[:level])
      @level = params[:level]
    end
    
    @courses = @courses.order(created_at: :desc).paginate(page: params[:page], per_page: 12)
  end

  def show
    @course = Course.find(params[:id])
    @reviews = @course.reviews.recent.paginate(page: params[:page], per_page: 5)
    @review = Review.new
    @enrolled = current_user && current_user.enrollments.exists?(course: @course) if current_user
    @in_cart = current_user && current_user.cart_items.exists?(course: @course) if current_user
  end

  def search
    @query = params[:query]
    @courses = Course.where('title LIKE ? OR description LIKE ?', "%#{@query}%", "%#{@query}%")
                    .order(created_at: :desc)
                    .paginate(page: params[:page], per_page: 12)
    render :index
  end
end
