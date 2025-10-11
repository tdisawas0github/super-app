Rails.application.routes.draw do
  # Devise authentication
  devise_for :users
  
  # Authenticated user routes
  authenticated :user do
    root "dashboard#index", as: :authenticated_root
    
    # All features as RESTful resources
    resources :notes
    resources :documents
    resources :spreadsheets
    resources :presentations do
      resources :slides
    end
    resources :tasks do
      member do
        patch :toggle_complete
      end
    end
    resources :events
    resources :transactions
    
    # Dashboard
    get "dashboard", to: "dashboard#index"
  end
  
  # Public root (for non-authenticated users)
  root "dashboard#index"
  
  # Health check
  get "up" => "rails/health#show", as: :rails_health_check

  # PWA files
  get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
  get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
end
