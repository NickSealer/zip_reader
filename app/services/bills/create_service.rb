# frozen_string_literal: true

module Bills
  class CreateService < ApplicationService
    attr_reader :current_user, :xml_file, :xml_doc, :xml_bill

    def initialize(current_user, xml_file)
      @current_user = current_user
      @xml_file = xml_file
      @xml_doc = Nokogiri::XML(xml_file)
    end

    def call
      inner_xml = xml_doc.at_xpath('//cbc:Description', xml_doc.namespaces)&.text
      raise 'Inner XML not found.' if inner_xml.nil?

      @xml_bill = Nokogiri::XML(inner_xml).remove_namespaces!

      Bill.new(
        user: current_user,
        document_type: extract_document_type,
        reference_document_number: text('//BillingReference//ID'),
        operation_type: text('//InvoiceTypeCode').to_i.presence || 1,

        prefix: text('//Prefix'),
        bill_number: text('//ID'),
        cufe: text('//UUID'),
        cude: text('//CUDE'),

        resolution_number: text('//AuthorizationNumber'),
        resolution_date: date('//StartDate'),
        resolution_valid_from: date('//StartDate'),
        resolution_valid_to: date('//EndDate'),

        issue_date: date('//IssueDate'),
        due_date: date('//DueDate'),

        emitter_name: text('//AccountingSupplierParty//PartyName//Name'),
        emitter_nit: text('//AccountingSupplierParty//CompanyID'),
        emitter_dv: extract_dv('//AccountingSupplierParty//CompanyID'),
        emitter_legal_responsibility: text('//AccountingSupplierParty//TaxLevelCode'),
        emitter_phone: text('//AccountingSupplierParty//Telephone'),
        emitter_address: text('//AccountingSupplierParty//Line'),
        emitter_city: text('//AccountingSupplierParty//CityName'),
        emitter_department: text('//AccountingSupplierParty//CountrySubentity'),

        buyer_name: text('//AccountingCustomerParty//PartyName//Name'),
        buyer_nit: text('//AccountingCustomerParty//CompanyID'),
        buyer_dv: extract_dv('//AccountingCustomerParty//CompanyID'),
        buyer_email: text('//AccountingCustomerParty//ElectronicMail'),
        buyer_phone: text('//AccountingCustomerParty//Telephone'),
        buyer_address: text('//AccountingCustomerParty//Line'),
        buyer_city: text('//AccountingCustomerParty//CityName'),
        buyer_department: text('//AccountingCustomerParty//CountrySubentity'),

        subtotal: decimal('//LegalMonetaryTotal//LineExtensionAmount'),
        discount_amount: decimal('//LegalMonetaryTotal//AllowanceTotalAmount'),
        tax_base_amount: decimal('//TaxTotal//TaxableAmount'),
        tax_amount: decimal('//TaxTotal//TaxAmount'),
        total_amount: decimal('//LegalMonetaryTotal//PayableAmount'),

        iva_rate: decimal('//TaxSubtotal//Percent'),
        currency: text('//DocumentCurrencyCode') || 'COP',
        exchange_rate: decimal('//PaymentExchangeRate//CalculationRate'),

        payment_method: text('//PaymentMeansCode').to_i.presence || 0,
        payment_terms: text('//PaymentTerms//Note'),

        xml_raw: xml_file,
        metadata: { ubl_version: text('//UBLVersionID'), profile: text('//ProfileID') }
      )
    rescue StandardError => e
      Rails.logger.error(e)
      raise "#{self.class} Error: Bill error - #{e.message}"
    end

    private

    def extract_document_type
      root = xml_bill.root.name.downcase
      return :invoice if root.include?('invoice')
      return :credit_note if root.include?('credit')
      return :debit_note if root.include?('debit')

      :invoice
    end

    def text(xpath)
      xml_bill.at_xpath(xpath)&.text&.strip
    end

    def decimal(xpath)
      text(xpath)&.to_d
    end

    def date(xpath)
      value = text(xpath)
      return if value.blank?

      begin
        Time.parse(value)
      rescue StandardError
        nil
      end
    end

    def extract_dv(xpath)
      text(xpath)&.match(/-(\d)$/)&.captures&.first
    end
  end
end
