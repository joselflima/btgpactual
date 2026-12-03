# frozen_string_literal: true

require 'sinatra/base'
require 'json'
require 'mongoid'

require_relative 'config/mongodb'
require_relative 'config/rabbitmq'

# Classe principal da aplicação
class App < Sinatra::Base
  before do
    content_type :json
  end

  get '/health' do
    { status: :ok }.to_json
  end
end
