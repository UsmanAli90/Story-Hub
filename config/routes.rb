Rails.application.routes.draw do
  resources :news
  root 'home#index'
  devise_for :users

  devise_scope :user do
    get '/admin/login', to: 'devise/sessions#new', as: :admin_login
  end
  namespace :admin do
    root to: 'dashboard#index'
  end
  # resources :admin, only: [ :index]
  # get "/admin/login", to: "admin#login"
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get 'up' => 'rails/health#show', as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/*
  get 'service-worker' => 'rails/pwa#service_worker', as: :pwa_service_worker
  get 'manifest' => 'rails/pwa#manifest', as: :pwa_manifest

  # Defines the root path route ("/")
  # root "posts#index"
end
