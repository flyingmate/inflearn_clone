class Lesson < ApplicationRecord
  belongs_to :course
  
  validates :title, presence: true
  validates :order, presence: true, numericality: { only_integer: true }
  
  def next_lesson
    course.lessons.where(Arel.sql('`order` > ?'), order).order(Arel.sql('`order` ASC')).first
  end
  
  def prev_lesson
    course.lessons.where(Arel.sql('`order` < ?'), order).order(Arel.sql('`order` DESC')).first
  end
end
