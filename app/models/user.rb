class User < ApplicationRecord
  has_secure_password
  
  has_many :courses, foreign_key: :instructor_id
  has_many :enrollments
  has_many :enrolled_courses, through: :enrollments, source: :course
  has_many :reviews
  has_many :cart_items
  has_many :payments
  
  validates :email, presence: true, uniqueness: true
  validates :name, presence: true
  validates :password, length: { minimum: 6 }, allow_blank: true
  
  enum :role, { student: 'student', instructor: 'instructor', admin: 'admin' }, default: 'student'
  
  def instructor?
    role == 'instructor'
  end
  
  def admin?
    role == 'admin'
  end
  
  def enrolled_in?(course)
    enrollments.exists?(course: course)
  end
end
