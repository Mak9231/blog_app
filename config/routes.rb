Rails.application.routes.draw do
  devise_scope :user do
    get '/users/sign_out', to: 'devise/sessions#destroy'
  end

  devise_for :users

  # Définition de la route principale
  root "articles#index"

  # Routes des articles, commentaires et likes
  resources :articles do
    resources :comments, only: [:create, :destroy]
    resources :likes, only: [:create, :destroy]
  end

  # API versionnée
  namespace :api do
    namespace :v1 do
      resources :articles, only: [:index, :show] do
        resources :comments, only: [:index, :create]
      end
    end
  end
end




















# Rails.application.routes.draw do
#   devise_for :users
#   # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

#   # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
#   # Can be used by load balancers and uptime monitors to verify that the app is live.
#   get "up" => "rails/health#show", as: :rails_health_check

#   # Render dynamic PWA files from app/views/pwa/*
#   get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
#   get "manifest" => "rails/pwa#manifest", as: :pwa_manifest

#    # Defines the root path route ("/")

#    root "articles#index"
#    resources :articles
#    resources :articles do
#     resources :comments, only: [:create, :destroy]
#     resources :likes, only: [:create, :destroy]

#     namespace :api do
#       namespace :v1 do
#         resources :articles, only: [:index, :show] do
#           resources :comments, only: [:index, :create]
#         end
#       end
#     end
#    end
#   # root "posts#index"
# end
