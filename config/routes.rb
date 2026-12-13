Rails.application.routes.draw do
  # Health check used by load balancers and uptime monitors.
  get "up" => "rails/health#show", as: :rails_health_check

  root "products#index"
  resources :products
end
