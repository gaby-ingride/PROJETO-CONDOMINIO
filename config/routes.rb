Rails.application.routes.draw do
 
  # ── Autenticação ────────────────────────────────────────────────────────────
  get    "/login",  to: "sessions#new",     as: :login
  post   "/login",  to: "sessions#create"
  delete "/logout", to: "sessions#destroy", as: :logout
 
  # ── Chamados ─────────────────────────────────────────────────────────────────
  resources :chamados do

    member do
      patch :alterar_status
    end
 
    resources :comentarios, only: [:create]
  end
 
  # ── Recursos de administração ────────────────────────────────────────────────
  resources :blocos
  resources :tipo_chamados
  resources :status_chamados
  resources :unidades, only: [:index, :show]
 
  resources :usuarios do
    member do
      get  :vincular   
      post :vincular   
    end
  end
 
  mount GoodJob::Engine => "good_job"
 
  root to: "chamados#index"
end