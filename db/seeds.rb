# 기존 데이터 삭제
puts "기존 데이터 삭제 중..."
Review.destroy_all
Enrollment.destroy_all
Lesson.destroy_all
Course.destroy_all
CartItem.destroy_all
User.destroy_all

# 샘플 사용자 생성
puts "샘플 사용자 생성 중..."

# 관리자 계정
User.create!(
  name: "관리자",
  email: "admin@example.com",
  password: "password",
  password_confirmation: "password",
  role: "admin"
)

# 강사 계정들
instructors = []
5.times do |i|
  instructors << User.create!(
    name: "강사#{i+1}",
    email: "instructor#{i+1}@example.com",
    password: "password",
    password_confirmation: "password",
    role: "instructor"
  )
  puts "강사 #{i+1} 생성 완료"
end

# 학생 계정들
students = []
20.times do |i|
  students << User.create!(
    name: "학생#{i+1}",
    email: "student#{i+1}@example.com",
    password: "password",
    password_confirmation: "password",
    role: "student"
  )
  puts "학생 #{i+1} 생성 완료" if (i+1) % 5 == 0
end

# 카테고리 목록 (슬러그 형태)
categories = [
  "web-development", 
  "mobile-development", 
  "programming-language", 
  "data-science", 
  "devops", 
  "artificial-intelligence", 
  "game-development", 
  "design", 
  "marketing", 
  "business"
]

# 카테고리 슬러그를 표시명으로 매핑
category_names = {
  "web-development" => "웹 개발",
  "mobile-development" => "모바일 개발", 
  "programming-language" => "프로그래밍 언어",
  "data-science" => "데이터 사이언스",
  "devops" => "데브옵스",
  "artificial-intelligence" => "인공지능",
  "game-development" => "게임 개발",
  "design" => "디자인",
  "marketing" => "마케팅",
  "business" => "비즈니스"
}

# 레벨 목록
levels = ["beginner", "intermediate", "advanced"]

# 샘플 강의 이미지 URL
sample_images = [
  "https://placehold.co/600x400/3b82f6/ffffff?text=Programming+Course",
  "https://placehold.co/600x400/22c55e/ffffff?text=Development+Course",
  "https://placehold.co/600x400/ef4444/ffffff?text=Design+Course",
  "https://placehold.co/600x400/eab308/ffffff?text=Marketing+Course",
  "https://placehold.co/600x400/8b5cf6/ffffff?text=AI+Course",
  "https://placehold.co/600x400/ec4899/ffffff?text=Data+Analysis",
  "https://placehold.co/600x400/14b8a6/ffffff?text=Web+Development",
  "https://placehold.co/600x400/f97316/ffffff?text=Mobile+Development",
  "https://placehold.co/600x400/6366f1/ffffff?text=Game+Development",
  "https://placehold.co/600x400/a855f7/ffffff?text=Database+Course"
]

# 샘플 강의 생성
puts "샘플 강의 생성 중..."
courses = []

30.times do |i|
  instructor = instructors.sample
  price = [0, 19900, 29900, 34900, 44900, 55000, 66000, 77000, 88000, 99000].sample
  duration = rand(1.0..20.0).round(1)
  category = categories.sample
  level = levels.sample
  
  category_display_name = category_names[category]
  
  course = Course.create!(
    title: "#{category_display_name} #{level == 'beginner' ? '입문' : (level == 'intermediate' ? '중급' : '고급')} 강의 #{i+1}",
    description: "이 강의는 #{category_display_name}에 대한 #{level == 'beginner' ? '입문' : (level == 'intermediate' ? '중급' : '고급')} 수준의 강의입니다. 다양한 예제와 실습을 통해 #{category_display_name}의 핵심 개념을 배우게 됩니다.",
    price: price,
    level: level,
    category: category,
    thumbnail: sample_images.sample,
    duration: duration,
    instructor_id: instructor.id
  )
  
  courses << course
  puts "강의 #{i+1} 생성 완료" if (i+1) % 5 == 0
  
  # 각 강의에 대한 강의 목차 생성
  lesson_count = rand(5..15)
  lesson_count.times do |j|
    lesson_titles = [
      "기초 개념과 환경 설정",
      "핵심 이론 이해하기", 
      "실습을 통한 학습",
      "프로젝트 시작하기",
      "심화 학습 및 응용",
      "문제 해결 방법론",
      "실전 예제 분석",
      "성능 최적화 기법",
      "디버깅과 테스팅",
      "마무리 및 정리"
    ]
    
    lesson_descriptions = [
      "이번 강의에서는 #{category_display_name}의 기본 개념을 배우고 실습을 통해 이해도를 높여보겠습니다.",
      "#{category_display_name}에서 가장 중요한 핵심 개념들을 상세히 설명하고 예제를 통해 학습합니다.",
      "실제 프로젝트에서 사용되는 기법들을 직접 구현해보며 실무 능력을 기릅니다.",
      "지금까지 배운 내용을 바탕으로 실제 프로젝트를 시작해보겠습니다.",
      "더 깊이 있는 내용을 다루며 고급 기법들을 배워보겠습니다."
    ]
    
    Lesson.create!(
      title: "#{j+1}. #{lesson_titles.sample}",
      content: "이 강의에서는 #{category_display_name}의 중요한 개념을 다룹니다.",
      description: lesson_descriptions.sample,
      duration: rand(10..45), # 10분에서 45분 사이
      video_url: "https://example.com/video#{i+1}_#{j+1}",
      thumbnail_url: "https://placehold.co/640x360/#{['3b82f6', '22c55e', 'ef4444', 'eab308', '8b5cf6'].sample}/ffffff?text=Lesson+#{j+1}",
      course_id: course.id,
      order: j+1
    )
  end
  puts "강의 #{i+1}의 강의 목차 #{lesson_count}개 생성 완료"
end

# 샘플 수강 신청 및 리뷰 생성
puts "샘플 수강 신청 및 리뷰 생성 중..."

students.each do |student|
  # 각 학생은 2~5개의 강의를 수강
  enrolled_courses = courses.sample(rand(2..5))
  
  enrolled_courses.each do |course|
    progress = rand(0..100)
    status = progress == 100 ? "completed" : "in_progress"
    
    Enrollment.create!(
      user_id: student.id,
      course_id: course.id,
      progress: progress,
      status: status
    )
    
    # 완료된 강의에 대해서만 리뷰 작성 (80% 확률로 리뷰 작성)
    if status == "completed" && rand < 0.8
      rating = rand(1..5)  # 1~5점 별점
      
      # 별점에 따른 리뷰 내용 분류
      review_contents = case rating
      when 5
        [
          "정말 최고의 강의입니다! 강사님의 설명이 너무 명확하고 이해하기 쉬워요.",
          "이런 퀄리티의 강의를 온라인으로 들을 수 있다니 정말 감사합니다.",
          "실무에 바로 적용할 수 있는 내용들로 가득해서 매우 만족스럽습니다.",
          "강의 자료도 완벽하고 예제도 풍부해서 따라하기 쉬웠어요.",
          "다른 강의들과는 차원이 다른 퀄리티입니다. 강력 추천!",
          "초보자도 쉽게 따라할 수 있도록 차근차근 설명해주셔서 좋았습니다."
        ]
      when 4
        [
          "전반적으로 만족스러운 강의였습니다. 내용도 알차고 설명도 좋아요.",
          "유익한 강의였어요. 몇 가지 아쉬운 부분이 있지만 추천합니다.",
          "실습 위주의 강의라 실제로 많이 배울 수 있었습니다.",
          "강사님의 경험담도 들을 수 있어서 좋았고, 전체적으로 만족해요.",
          "내용이 체계적으로 잘 정리되어 있어서 학습하기 좋았습니다.",
          "가격 대비 만족스러운 강의입니다. 추천해요!"
        ]
      when 3
        [
          "보통 수준의 강의입니다. 나쁘지는 않지만 특별하지도 않아요.",
          "기본적인 내용은 잘 다뤄졌지만 좀 더 심화 내용이 있었으면 좋겠어요.",
          "설명은 괜찮은데 예제가 좀 더 다양했으면 좋겠습니다.",
          "전체적으로 무난한 강의예요. 초보자에게는 도움이 될 것 같아요.",
          "내용은 좋은데 진행 속도가 조금 아쉬웠습니다."
        ]
      when 2
        [
          "기대했던 것보다는 아쉬운 강의였어요. 내용이 너무 기초적이에요.",
          "설명이 좀 더 자세했으면 좋겠어요. 이해하기 어려운 부분이 있었습니다.",
          "강의 자료가 부족한 느낌이에요. 좀 더 보완이 필요할 것 같습니다.",
          "진행이 너무 빨라서 따라가기 힘들었어요.",
          "예제가 실무와 좀 동떨어진 느낌이에요."
        ]
      else # rating == 1
        [
          "기대했던 내용과 너무 달라서 실망스러웠어요.",
          "설명이 불친절하고 이해하기 어려웠습니다.",
          "강의 퀄리티가 많이 아쉬워요. 개선이 필요합니다.",
          "내용이 너무 부실해서 돈이 아까웠어요.",
          "다른 강의를 찾아보시는 것을 추천드려요."
        ]
      end
      
      Review.create!(
        content: review_contents.sample,
        rating: rating,
        user_id: student.id,
        course_id: course.id,
        created_at: rand(30.days).seconds.ago
      )
    end
  end
  
  # 각 학생은 1~3개의 강의를 장바구니에 추가
  cart_courses = (courses - enrolled_courses).sample(rand(1..3))
  
  cart_courses.each do |course|
    CartItem.create!(
      user_id: student.id,
      course_id: course.id
    )
  end
  
  puts "학생 #{student.id}의 수강 신청 및 리뷰 생성 완료" if student.id % 5 == 0
end

puts "샘플 데이터 생성 완료!"
puts "관리자 계정: admin@example.com / password"
puts "강사 계정: instructor1@example.com ~ instructor5@example.com / password"
puts "학생 계정: student1@example.com ~ student20@example.com / password"
