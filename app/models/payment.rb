class Payment < ApplicationRecord
  belongs_to :user
  
  # 상태 관리
  enum :status, {
    pending: 'pending',         # 결제 대기
    approved: 'approved',       # 결제 승인
    failed: 'failed',          # 결제 실패
    cancelled: 'cancelled',     # 결제 취소
    refunded: 'refunded'       # 환불
  }
  
  # JSON 직렬화
  serialize :course_items, coder: JSON
  
  # 유효성 검증
  validates :order_id, presence: true, uniqueness: true
  validates :amount, presence: true, numericality: { greater_than: 0 }
  validates :status, presence: true
  validates :course_items, presence: true
  validates :customer_name, presence: true
  validates :customer_email, presence: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  
  # 결제 승인 시 approved_at 자동 설정
  before_save :set_approved_at
  
  # 주문 ID 생성
  def self.generate_order_id
    "ORDER-#{Time.current.strftime('%Y%m%d%H%M%S')}-#{SecureRandom.hex(4).upcase}"
  end
  
  # 강의 목록 조회
  def courses
    return [] unless course_items
    
    course_ids = course_items.map { |item| item['course_id'] }
    Course.where(id: course_ids).includes(:instructor)
  end
  
  # 총 강의 수
  def total_courses
    course_items&.length || 0
  end
  
  # 결제 완료 처리
  def complete_payment!(payment_data)
    transaction do
      update!(
        status: 'approved',
        payment_key: payment_data[:payment_key],
        payment_method: payment_data[:method],
        card_type: payment_data[:card_type],
        approved_at: Time.current
      )
      
      # 수강 신청 처리
      enroll_courses!
    end
  end
  
  # 결제 실패 처리
  def fail_payment!(reason)
    update!(
      status: 'failed',
      failure_reason: reason
    )
  end
  
  private
  
  def set_approved_at
    if status_changed? && approved?
      self.approved_at = Time.current
    end
  end
  
  def enroll_courses!
    courses.each do |course|
      # 이미 수강 중이 아닌 경우에만 수강 신청
      unless user.enrolled_courses.include?(course)
        user.enrollments.create!(
          course: course,
          status: :in_progress,
          progress: 0
        )
      end
    end
    
    # 장바구니에서 해당 강의들 제거
    course_ids = course_items.map { |item| item['course_id'] }
    user.cart_items.where(course_id: course_ids).destroy_all
  end
end
