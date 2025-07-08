class Lesson < ApplicationRecord
  belongs_to :course
  
  has_one_attached :image
  has_one_attached :video
  
  validates :title, presence: true
  validates :order, presence: true, numericality: { only_integer: true }
  
  def next_lesson
    course.lessons.where(Arel.sql('`order` > ?'), order).order(Arel.sql('`order` ASC')).first
  end
  
  def prev_lesson
    course.lessons.where(Arel.sql('`order` < ?'), order).order(Arel.sql('`order` DESC')).first
  end
  
  def has_video?
    video.attached? || video_url.present?
  end
  
  def video_source
    if video.attached?
      Rails.application.routes.url_helpers.url_for(video)
    elsif video_url.present?
      video_url
    else
      nil
    end
  end
end
