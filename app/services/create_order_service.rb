# frozen_string_literal: true

require 'bigdecimal'
require_relative '../models/order'

# Serviço para criação de pedidos
class CreateOrderService
  def self.call(payload)
    order = Order.new(
      order_id: payload.fetch('order_id'),
      customer_id: payload.fetch('customer_id')
    )

    payload.fetch('items').each do |item|
      order.items.build(
        product: item.fetch('product'),
        quantity: item.fetch('quantity'),
        price: BigDecimal(item.fetch('price'))
      )
    end

    order.total = order.items.sum(&:subtotal)
    order.save!

    order
  end
end
