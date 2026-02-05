Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Root path - landing page
  root "pages#home"

  # Static pages
  get "privacy", to: "pages#privacy", as: :privacy

  # Sticker requests
  resources :sticker_requests, only: [ :new, :create ] do
    collection do
      get :pdf_success
      get :mail_success
    end
  end

  # API endpoints
  namespace :api do
    namespace :v1 do
      get "statistics", to: "statistics#index"
    end
  end

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/* (remember to link manifest in application.html.erb)
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
end
