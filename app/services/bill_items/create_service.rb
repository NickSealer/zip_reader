# frozen_string_literal: true

module BillItems
  class CreateService < ApplicationService
    attr_reader :xml_item

    def initialize(xml_item)
      @xml_item = Nokogiri::XML(xml_item.to_xml).remove_namespaces!
    end

    def call
      BillItem.new(
        name: text('.//Item//Name'),
        description: text('.//Item//Description'),
        sku: text('.//SellersItemIdentification//ID'),
        reference: text('.//StandardItemIdentification//ID'),
        unit_measure: text('.//InvoicedQuantity/@unitCode'),
        quantity: number('.//InvoicedQuantity'),
        unit_price: number('.//PriceAmount'),
        discount: number('.//AllowanceCharge//Amount'),
        tax_rate: rate('.//Percent'),
        tax_amount: number('.//TaxTotal//TaxAmount'),
        total_amount: number('.//LineExtensionAmount') + number('.//TaxTotal//TaxAmount'),
        xml_raw: xml_item
      )
    rescue StandardError => e
      Rails.logger.error(e)
      raise "#{self.class} Error: BillItem error - #{e.message}"
    end

    private

    def text(xpath)
      xml_item.at_xpath(xpath)&.text&.strip
    end

    def number(xpath)
      text(xpath).to_d
    end

    def rate(xpath)
      value = number(xpath)
      value > 1 ? value / 100 : value
    end
  end
end
