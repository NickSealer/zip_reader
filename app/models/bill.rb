# frozen_string_literal: true

class Bill < ApplicationRecord
  belongs_to :user
  has_many :bill_items, dependent: :destroy

  validates :bill_number, presence: true
  validates :cufe, presence: true, uniqueness: true
  validates :issue_date, presence: true
  validates :emitter_name, presence: true
  validates :emitter_nit, presence: true
  validates :buyer_name, presence: true
  validates :buyer_nit, presence: true
  validates :total_amount, presence: true, numericality: { greater_than_or_equal_to: 0 }

  validates :subtotal, numericality: { greater_than_or_equal_to: 0 }, allow_nil: true
  validates :discount_amount, numericality: { greater_than_or_equal_to: 0 }, allow_nil: true
  validates :tax_amount, numericality: { greater_than_or_equal_to: 0 }, allow_nil: true
  validates :tax_base_amount, numericality: { greater_than_or_equal_to: 0 }, allow_nil: true
  validates :iva_rate, numericality: { greater_than_or_equal_to: 0 }, allow_nil: true
  validates :consumption_tax_rate, numericality: { greater_than_or_equal_to: 0 }, allow_nil: true
  validates :exchange_rate, numericality: { greater_than_or_equal_to: 0 }, allow_nil: true

  enum document_type: { invoice: 0, credit_note: 1, debit_note: 2, unknown: 3 }
  enum status: { pending: 0, processed: 1, error: 2, rejected: 3, cancelled: 4, other: 5 }, _suffix: true
  enum dian_status: { pending: 0, accepted: 1, error: 2, rejected: 3, other: 4 }, _prefix: :dian

  scope :by_emitter_nit, ->(nit) { where(emitter_nit: nit) }
  scope :by_buyer_nit, ->(nit) { where(buyer_nit: nit) }
  scope :by_issue_date_range, ->(from:, to:) { where(issue_date: from..to) }
end
