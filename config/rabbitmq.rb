# frozen_string_literal: true

require 'bunny'

# Configuração de conexão ao RabbitMQ
module RabbitMQ
  CONNECTION = Bunny.new(
    ENV.fetch('RABBITMQ_URL'),
    automatically_recover: true,
    network_recovery_interval: 5
  )

  CONNECTION.start

  def self.connection
    CONNECTION
  end

  at_exit do
    CONNECTION.close if CONNECTION.open?
  end
end
