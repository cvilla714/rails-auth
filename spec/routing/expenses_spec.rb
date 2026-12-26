require 'rails_helper'

RSpec.describe 'expenses route' do
  it 'routes to expenses#index' do
    expect(get('/api/expenses')).to route_to('expenses#index', format: :json)
  end

  it 'routes to create new expense' do
    expect(post('/api/expenses')).to route_to('expenses#create', format: :json)
  end

  it 'routes to update expense' do
    expect(put('/api/expenses/1')).to route_to('expenses#update', format: :json, id: '1')
    expect(patch('/api/expenses/1')).to route_to('expenses#update', format: :json, id: '1')
  end

  it 'should route to destroy expense' do
    expect(delete('/api/expenses/1')).to route_to('expenses#destroy', format: :json, id: '1')
  end
end
