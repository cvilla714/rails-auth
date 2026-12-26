require 'rails_helper'

RSpec.describe 'API', type: :request do
  let(:body) { response.parsed_body }
  let(:expense) { { title: 'New TV', amount: 59.99, date: '2026-05-01' } }

  def register(email = 'ada@example.com', password: 'long-password')
    post '/api/registrations',
         params: { user: { name: 'Ada', email:, password:, password_confirmation: password } }, as: :json
  end

  it 'registers, signs out and signs in' do
    register
    expect(response).to have_http_status(:created)
    expect(body['user'].keys).to contain_exactly('id', 'name', 'email')

    get '/api/logged_in'
    expect(response.parsed_body['logged_in']).to be true

    delete '/api/logout'
    get '/api/logged_in'
    expect(response.parsed_body).to eq('logged_in' => false)

    post '/api/sessions', params: { user: { email: 'ADA@example.com', password: 'long-password' } }, as: :json
    expect(response).to have_http_status(:created)
  end

  it 'explains why registering or signing in failed' do
    register(password: 'short')
    expect(body['errors']).to include(/Password is too short/)

    post '/api/sessions', params: { user: { email: 'nobody@example.com', password: 'x' } }, as: :json
    expect(response).to have_http_status(:unauthorized)
  end

  it 'creates, changes and deletes an expense' do
    register
    post '/api/expenses', params: expense, as: :json
    expect(body).to include('amount' => 59.99, 'date' => '2026-05-01')
    id = body['id']

    put "/api/expenses/#{id}", params: { amount: 70 }, as: :json
    expect(response.parsed_body['amount']).to eq 70

    delete "/api/expenses/#{id}"
    get '/api/expenses'
    expect(response.parsed_body).to eq []
  end

  it 'keeps the expenses of each user private' do
    get '/api/expenses'
    expect(response).to have_http_status(:unauthorized)

    register
    post '/api/expenses', params: expense, as: :json
    id = body['id']
    delete '/api/logout'

    register('bob@example.com')
    get '/api/expenses'
    expect(response.parsed_body).to eq []
    put "/api/expenses/#{id}", params: { amount: 1 }, as: :json
    expect(response).to have_http_status(:not_found)
    delete "/api/expenses/#{id}"
    expect(response).to have_http_status(:not_found)
    expect(Expense.find(id).amount).to eq 59.99
  end
end
