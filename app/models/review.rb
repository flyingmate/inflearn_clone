class Review < ApplicationRecord
  belongs_to :user
  belongs_to :course
  
  validates :rating, presence: true, numericality: { only_integer: true, greater_than_or_equal_to: 1, less_than_or_equal_to: 5 }
  validates :content, presence: true
  validates :user_id, uniqueness: { scope: :course_id, message: '이미 리뷰를 작성하셨습니다.' }
  
  scope :recent, -> { order(created_at: :desc) }
end
