Rails.application.routes.draw do
  devise_for :users

  root "pages#home"

  resources :articles
  resources :pages, only: [] do
    collection do
      get :home
    end
  end

  namespace :admin do
    root "dashboard#index"
    get "dashboard", to: "dashboard#index"

    resources :users do
      member do
        post :toggle_admin
      end
    end

    resources :articles, only: [:index, :destroy]

    resources :notifications, only: [] do
      member do
        post :mark_as_read
      end
    end
  end

  get "up" => "rails/health#show", as: :rails_health_check
end
