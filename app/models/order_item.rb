# frozen_string_literal: true

require 'mongoid'
require 'bigdecimal'

# Entidade de OrderItem
class OrderItem
  include Mongoid::Document

  field :product, type: String
  field :quantity, type: Integer
  field :total, type: BigDecimal

  embedded_in :order, inverse_of: :items

  validates :product, presence: true

  validates :quantity, numericality: {
    only_integer: true,
    greater_than: 0
  }

  validates :price, numericality: {
    greater_than_or_equal_to: 0
  }

  def subtotal
    quantity * price
  end
end
