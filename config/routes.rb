Rails.application.routes.draw do
  namespace :admin do
    resources :users, only: [:index, :edit, :update, :destroy]
  end
  root "static_pages#home"
  post "sign_up", to: "users#create"
  get "sign_up", to: "users#new"
  put "account", to: "users#update"
  get "account", to: "users#edit"
  delete "account", to: "users#destroy"
  resources :confirmations, only: [:create, :edit, :new], param: :confirmation_token
  post "login", to: "sessions#create"
  delete "logout", to: "sessions#destroy"
  get "login", to: "sessions#new"
  resources :passwords, only: [:create, :edit, :new, :update], param: :password_reset_token
  resources :active_sessions, only: [:destroy] do
    collection do
      delete "destroy_all"
    end
  end
  get "/auth/github/callback", to: "omniauth_callbacks#github"
  get "/auth/google_oauth2/callback", to: "omniauth_callbacks#google"

  get '/courses', to: 'courses#index', as: 'courses'
  get '/courses/new', to: 'courses#new', as: 'new_course'
  post '/courses', to: 'courses#create', as: 'create_course'
  get '/courses/:id', to: 'courses#show', as: 'course'
  get '/courses/:id/edit', to: 'courses#edit', as: 'edit_course'
  patch '/courses/:id', to: 'courses#update', as: 'update_course'
  delete '/courses/:id', to: 'courses#destroy', as: 'delete_course'

  resources :courses do
    resources :lessons
    resources :reviews, only: [:new, :create, :edit, :update, :destroy]
  end

  delete '/courses/:course_id/lessons/:id', to: 'lessons#destroy', as: 'delete_lesson'

end
