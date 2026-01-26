Rails.application.routes.draw do
  resources :events
  resources :users
  resources :categories
  
  root "events#index"
end