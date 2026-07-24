Rails.application.routes.draw do

  devise_for :users, controllers: { invitations: 'users/invitations', sessions: 'users/sessions', passwords: 'users/passwords'}
  
  resources :frameworks , only: [:index]
  resources :devices
  resources :groups
  resources :documents
  resources :vendors
  resources :policies do
    member do
      post :publish
      post :approve
      post :draft
      get :setup
    end
  end
  resources :users do
    collection do
      post :import
    end
  end
  resources :preferences do 
    collection do 
      get :index
      get :user_permissions
      get :notifications
      put :update
    end
  end

  namespace :employees, path: '/my' do
    resources :policies, only: [:index, :show] do
      member do
        post :accept
      end
    end
    resources :devices, only: [:index, :show]
    get 'tasks', only: [:index], to: 'dashboard#index'
  end

  namespace :integrations do
    post 'google/auth', to: 'google#new'
    get 'google/callback', to: 'google#callback'
  end

  mount DelayedJobWeb, at: "/jobs"


  get 'frameworks/requirement/show', to: 'frameworks#show', as: :requirement_show_path
  get 'frameworks/requirement', to: 'frameworks#requirement', as: :requirement
  get 'home', to: "onboarding#home", as: :home
  get 'integrations/show', as: :integrations
  get "upload", to: 'users#upload', as: :upload
  get 'integrations/google', to: 'integrations#google', as: :integrations_google
  get 'integrations/bamboohr', to: 'integrations#bamboo_hr', as: :integrations_bamboohr
  get 'integrations/github', to: 'integrations#github', as: :integrations_github
  get 'template_doc', to: "policies#template_doc"
  get 'employee_oboarding/sign_in', to: "employee_oboarding#sign_in", as: :sign_in
  get 'employee_oboarding/journey', to: "employee_oboarding#get_started", as: :employee_journey

  root  to: "onboarding#home"
end
