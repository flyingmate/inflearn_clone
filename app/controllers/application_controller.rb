class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern
  
  include SessionsHelper
  
  before_action :set_categories
  
  private
  
  def set_categories
    @categories = [
      { name: '웹 개발', slug: 'web' },
      { name: '프론트엔드', slug: 'frontend' },
      { name: '백엔드', slug: 'backend' },
      { name: '모바일', slug: 'mobile' },
      { name: '데이터 과학', slug: 'data-science' },
      { name: '디자인', slug: 'design' },
      { name: '인공지능', slug: 'ai' }
    ]
  end
end
