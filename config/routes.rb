Rails.application.routes.draw do
  root "pages#home"

  get "about", to: "pages#about"

  resources :posts

  devise_for :users
  resources :users, only: [ :show ]   # plural, not :user
  get "profile", to: "users#profile", as: "profile"  # optional shortcut route

  resources :listings


  get "up" => "rails/health#show", as: :rails_health_check
end
