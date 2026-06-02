Rails.application.routes.draw do
  root to: "static_pages#index"

  get "sobre", to: "static_pages#sobre"
  get "contacto", to: "static_pages#contacto"
end
