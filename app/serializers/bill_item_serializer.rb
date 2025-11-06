# frozen_string_literal: true

class BillItemSerializer
  include JSONAPI::Serializer

  attributes :id, :name, :sku, :reference, :description, :unit_measure, :quantity, :unit_price, :discount, :tax_rate, :tax_amount, :total_amount
end
