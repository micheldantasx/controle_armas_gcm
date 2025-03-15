Rails.application.routes.draw do
  devise_for :users, controllers: { 
    registrations: 'users/registrations',
    sessions: 'users/sessions'
  }
  
  root 'home#index'
  
  resources :armas do
    member do
      patch :update_status
    end
  end
  
  resources :guardas
  resources :movimentacoes
  resources :unidades
  resources :equipes
  
  get 'users/change_password', to: 'users#change_password'
  patch 'users/update_password', to: 'users#update_password'
  
  get 'up', to: 'rails/health#show', as: :rails_health_check
  
  get '/icon.png', to: 'static#icon', as: 'icon'
  
  match "/404", to: "errors#not_found", via: :all
  match "/422", to: "errors#unacceptable", via: :all
  match "/500", to: "errors#internal_error", via: :all
end