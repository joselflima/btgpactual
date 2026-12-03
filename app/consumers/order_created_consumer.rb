# frozen_string_literal: true

require 'json'
require_relative '../services/create_order_service'

# Consumidor da fila de pedidos
class OrderCreatedConsumer
  QUEUE_NAME = 'orders.created'
  DEAD_LETTER_QUEUE = 'orders.created.failed'

  def initialize(connection)
    @channel = connection.create_channel
    @channel.prefetch(1)

    @channel.queue(DEAD_LETTER_QUEUE, durable: true)

    @queue = @channel.queue(
      QUEUE_NAME,
      durable: true,
      arguments: {
        'x-dead-letter-exchange' => '',
        'x-dead-letter-routing-key' => DEAD_LETTER_QUEUE
      }
    )
  end

  def listen
    puts "[Consumer] Listening to #{QUEUE_NAME}"

    @queue.subscribe(
      manual_ack: true,
      block: true
    ) do |delivery_info, _properties, body|
      process(delivery_info, body)
    end
  end

  private

  def process(delivery_info, body)
    payload = JSON.parse(body, decimal_class: BigDecimal)

    order = CreateOrderService.call(payload)

    puts "[Consumer] Order #{order.order_id} created"

    @channel.ack(delivery_info.delivery_tag)

  rescue StandardError => e
    warn "[Consumer] #{e.class}: #{e.message}"

    @channel.reject(delivery_info.delivery_tag, false)
  end
end
