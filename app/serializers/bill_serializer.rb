# frozen_string_literal: true

class BillSerializer
  include JSONAPI::Serializer

  attributes :id, :document_type, :reference_document_number, :operation_type, :prefix, :bill_number, :cufe, :cude, :issue_date, :due_date,
             :emitter_name, :emitter_nit, :emitter_dv, :emitter_legal_responsibility, :emitter_phone, :emitter_address, :emitter_city, :emitter_department,
             :buyer_name, :buyer_nit, :buyer_dv, :buyer_email, :buyer_phone, :buyer_address, :buyer_city, :buyer_department, :subtotal, :discount_amount,
             :tax_base_amount, :tax_amount, :total_amount, :tax_included, :iva_rate, :consumption_tax_rate, :withholding_tax, :withholding_ica, :stamp_tax,
             :currency, :exchange_rate, :payment_method, :payment_terms, :delivery_method

  has_many :bill_items
end
