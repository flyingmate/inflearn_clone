class CartItemsController < ApplicationController
  before_action :require_login

  def index
    @cart_items = current_user.cart_items.includes(:course)
    @total_price = current_user.cart_items.total_price(current_user.id)
  end

  def create
    @course = Course.find(params[:course_id])
    @cart_item = current_user.cart_items.build(course: @course)

    if @cart_item.save
      flash[:notice] = "강의가 장바구니에 추가되었습니다."
      redirect_to cart_path
    else
      flash[:alert] = "장바구니에 추가하지 못했습니다. " + @cart_item.errors.full_messages.join(", ")
      redirect_to course_path(@course)
    end
  end

  def destroy
    @cart_item = current_user.cart_items.find(params[:id])
    @cart_item.destroy

    flash[:notice] = "강의가 장바구니에서 삭제되었습니다."
    redirect_to cart_path
  end


end
