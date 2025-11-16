# config/routes.rb
Rails.application.routes.draw do
  root "home#index"

  resources :estudiantes
  resources :cursos do
    resources :inscripciones, only: [:create, :destroy]
  end
  resources :inscripciones, only: [:index]

  get  "/login",  to: "sessions#new"
  post "/login",  to: "sessions#create"
  delete "/logout", to: "sessions#destroy"

  # Usuarios opcional (solo admin) — no exponemos scaffold por simplicidad
end

