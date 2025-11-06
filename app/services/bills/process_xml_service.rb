# frozen_string_literal: true

module Bills
  class ProcessXmlService < ApplicationService
    attr_reader :current_user, :zip_path

    def initialize(current_user, zip_path)
      @current_user = current_user
      @zip_path = zip_path
    end

    def call
      xml_files = Bills::UnzipXmlService.call(zip_path)
      xml_files.map { |xml_file| save_bill(xml_file[:data]) }
    rescue StandardError => e
      Rails.logger.error(e)
      raise "#{self.class} Error: Process XML error - #{e.message}"
    end

    private

    def save_bill(xml_data)
      ActiveRecord::Base.transaction do
        bill = CreateService.call(current_user, xml_data)
        bill.save!

        xml_bill_items(bill, xml_data).each { |item| bill.bill_items.build(BillItems::CreateService.call(item).attributes) }

        bill.save!
        bill
      end
    end

    def xml_bill_items(bill, xml_data)
      xml_doc = Nokogiri::XML(xml_data).remove_namespaces!

      inner_xml = xml_doc.at_xpath('//Description')&.text
      return [] if inner_xml.blank?

      invoice_doc = Nokogiri::XML(inner_xml).remove_namespaces!

      return invoice_doc.xpath('//CreditNoteLine') if bill.credit_note?
      return invoice_doc.xpath('//DebitNoteLine') if bill.debit_note?

      invoice_doc.xpath('//InvoiceLine')
    end
  end
end

# test_file = Rails.root.join('', 'ad086051923500625000312DF.zip')
# Bills::ProcessXmlService.call(User.first, test_file)
