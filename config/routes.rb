Rails.application.routes.draw do
  root to: ->(_env) { [200, { 'content-type' => 'text/plain' }, ['Expenses Tracker API']] }

  scope :api, defaults: { format: :json } do
    resources :expenses, only: %i[index create update destroy]
    resources :sessions, only: [:create]
    resources :registrations, only: [:create]
    delete :logout, to: 'sessions#logout'
    get :logged_in, to: 'sessions#logged_in'
  end
end
