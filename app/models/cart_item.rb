class CartItem < ApplicationRecord
  belongs_to :user
  belongs_to :course
  
  validates :user_id, uniqueness: { scope: :course_id, message: '이미 장바구니에 담겨있는 강의입니다.' }
  
  def self.total_price(user_id)
    joins(:course).where(user_id: user_id).sum('courses.price')
  end
end
