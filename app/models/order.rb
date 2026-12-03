# frozen_string_literal: true

require 'mongoid'
require 'bigdecimal'

require_relative 'order_item'

# Entidade de Order
class Order
  include Mongoid::Document
  include Mongoid::Timestamps

  field :order_id, type: Integer
  field :customer_id, type: Integer
  field :total, type: BigDecimal

  embeds_many :items,
              class_name: 'OrderItem',
              inverse_of: :items

  validates :order_id, presence: true
  validates :customer_id, presence: true
  validates :items, presence: true

  validates :total, numericality: {
    greater_than_or_equal_to: 0
  }

  # Índices
  index({ order_id: 1 }, { unique: true })
  index({ customer_id: 1 })
end
