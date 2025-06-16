class Course < ApplicationRecord
  belongs_to :instructor, class_name: 'User'
  has_many :enrollments
  has_many :enrolled_users, through: :enrollments, source: :user
  has_many :reviews
  has_many :cart_items
  has_many :lessons, -> { order(order: :asc) }
  
  validates :title, presence: true
  validates :price, presence: true, numericality: { greater_than_or_equal_to: 0 }
  
  def average_rating
    reviews.average(:rating) || 0
  end
  
  def total_students
    enrollments.count
  end
end
