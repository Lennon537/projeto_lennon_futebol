Rails.application.routes.draw do
  # Outras rotas podem estar aqui em cima...
  
  resources :jogadores
  
  # Defines the root path route ("/")
  # root "posts#index"
end