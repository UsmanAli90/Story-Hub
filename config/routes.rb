Rails.application.routes.draw do
  get 'profiles/show'
  resources :news do
    member do
      post :submit
      post :approve
      post :reject
      patch :change_category
    end

    resources :likes, only: %i[create destroy]
    resources :bookmarks, only: %i[create destroy index]
    resources :comments, only: %i[create destroy update] do
      resources :comments, only: %i[create destroy update]
    end
  end

  resources :profiles, only: [:show] do
    member do
      post :follow
      delete :unfollow
      patch :toggle_notifications
    end
    resources :bookmarks, only: [:index]
  end

  root 'news#index'
  get 'nyt_top_stories', to: 'news#live', as: :live_news
  devise_for :users, controllers: {
    sessions: 'users/sessions'
  }

  devise_scope :user do
    get '/admin/login', to: 'devise/sessions#new', as: :admin_login
  end
  namespace :admin do
    root to: 'dashboard#index'
  end
  get 'up' => 'rails/health#show', as: :rails_health_check
  get 'service-worker' => 'rails/pwa#service_worker', as: :pwa_service_worker
  get 'manifest' => 'rails/pwa#manifest', as: :pwa_manifest
end
