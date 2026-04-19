Rails.application.routes.draw do
  devise_for :users

  authenticate :user do
    root 'dashboard#index', as: :dashboard
    resources :goals
    resources :fitness_logs
    resources :food_logs
    resources :sleep_logs
  end

  root to: redirect('/users/sign_in')
end
