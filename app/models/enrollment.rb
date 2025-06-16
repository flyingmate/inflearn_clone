class Enrollment < ApplicationRecord
  belongs_to :user
  belongs_to :course
  
  validates :user_id, uniqueness: { scope: :course_id, message: '이미 수강 중인 강의입니다.' }
  
  enum :status, { in_progress: 'in_progress', completed: 'completed' }, default: 'in_progress'
  
  def progress_percentage
    progress.to_f / course.lessons.count * 100
  end
end
