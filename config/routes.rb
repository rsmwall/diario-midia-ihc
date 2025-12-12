Rails.application.routes.draw do
  root 'search#index'
  get 'search_results', to: 'search#results'

  devise_for :users

  resources :media_items, only: [:index, :new, :create, :show, :edit, :update, :destroy] do
    member do
      patch :mark_as_watched
    end
  end
end