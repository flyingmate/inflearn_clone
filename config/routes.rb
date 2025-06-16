Rails.application.routes.draw do
  get "payments/new"
  get "payments/show"
  get "payments/success"
  get "payments/fail"
  root 'courses#index'
  
  # 코스 관련 라우팅
  resources :courses do
    collection do
      get :search
    end
    resources :lessons, only: [:show]
    resources :reviews, only: [:create]
  end
  
  # 사용자 관련 라우팅
  resources :users, except: [:index, :destroy]
  get '/signup', to: 'users#new'
  
  # 세션 관련 라우팅
  get '/login', to: 'sessions#new'
  post '/login', to: 'sessions#create'
  delete '/logout', to: 'sessions#destroy'
  
  # 수강신청 관련 라우팅
  resources :enrollments, only: [:index, :create, :destroy]
  get '/my_courses', to: 'enrollments#index'
  
  # 장바구니 관련 라우팅
  resources :cart_items, only: [:index, :create, :destroy]
  get '/cart', to: 'cart_items#index'
  
  # 결제 관련 라우팅
  resources :payments, only: [:new, :show] do
    collection do
      get :success
      get :fail
      post :webhook
    end
  end
  
  # 강사 대시보드
  namespace :instructor do
    resources :courses do
      resources :lessons
    end
  end
  
  # 관리자 대시보드
  namespace :admin do
    resources :users
    resources :courses
    resources :lessons
    resources :reviews
    resources :payments, only: [:index, :show, :destroy]
  end
  
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker

  # Defines the root path route ("/")
  # root "posts#index"
end
