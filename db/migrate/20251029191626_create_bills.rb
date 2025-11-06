class CreateBills < ActiveRecord::Migration[7.1]
  def self.up
    create_table :bills do |t|
      t.references :user, null: false, foreign_key: true, index: true

      # Identificación del documento
      t.integer :document_type, default: 0, comment: "Tipo de documento: factura, nota débito, nota crédito, etc."
      t.string :reference_document_number, comment: "Número de factura referenciada para notas crédito o débito"
      t.string :operation_type, comment: "Tipo de operación DIAN (ej: 01=venta, 02=exportación, 03=mandatos, 04=facturación por terceros)"
      t.string :prefix, comment: "Prefijo autorizado por DIAN para la numeración"
      t.string :bill_number, null: false, comment: "Número consecutivo de la factura"
      t.string :cufe, index: { unique: true }, comment: "Código Único de Factura Electrónica (validación DIAN)"
      t.string :cude, index: { unique: true }, comment: "CUDE para notas crédito o débito"

      # Resolución DIAN
      t.string :resolution_number, comment: "Número de resolución de facturación DIAN"
      t.date :resolution_date, comment: "Fecha de la resolución DIAN"
      t.date :resolution_valid_from, comment: "Inicio del rango de validez de la resolución DIAN"
      t.date :resolution_valid_to, comment: "Fin del rango de validez de la resolución DIAN"
      t.string :commercial_status, comment: "Estatus comercial: issued, sent, accepted_by_customer, rejected_by_customer"

      t.datetime :issue_date, null: false, comment: "Fecha y hora de emisión"
      t.datetime :due_date, comment: "Fecha límite de pago"

      t.string :emitter_name, null: false, comment: "Razón social del emisor"
      t.string :emitter_nit, null: false, comment: "NIT del emisor sin dígito de verificación"
      t.string :emitter_dv, comment: "Dígito de verificación del NIT"
      t.string :emitter_legal_responsibility, comment: "Responsabilidad fiscal (ej. Responsable de IVA, Simplificado, etc.)"
      t.string :emitter_phone, comment: "Teléfono emisor"
      t.string :emitter_address, comment: "Dirección del emisor"
      t.string :emitter_city, comment: "Ciudad del emisor"
      t.string :emitter_department, comment: "Departamento del emisor"

      t.string :buyer_name, null: false, comment: "Nombre o razón social del comprador"
      t.string :buyer_nit, null: false, comment: "NIT o identificación del comprador"
      t.string :buyer_dv, comment: "Dígito de verificación del comprador"
      t.string :buyer_email, comment: "Correo del comprador para envío de factura"
      t.string :buyer_phone, comment: "Teléfono comprador, si viene en XML"
      t.string :buyer_address, comment: "Dirección del comprador"
      t.string :buyer_city, comment: "Ciudad del comprador"
      t.string :buyer_department, comment: "Departamento del comprador"

      t.decimal :subtotal, precision: 15, scale: 2, comment: "Valor antes de impuestos y descuentos"
      t.decimal :discount_amount, precision: 15, scale: 2, comment: "Valor total descontado"
      t.decimal :tax_base_amount, precision: 15, scale: 2, comment: "Base gravable para impuestos"
      t.decimal :tax_amount, precision: 15, scale: 2, comment: "Valor total de impuestos"
      t.decimal :total_amount, precision: 15, scale: 2, null: false, comment: "Valor total de la factura"

      # Información tributaria
      t.boolean :tax_included, default: false, comment: "Indica si los impuestos están incluidos en los valores"
      t.decimal :iva_rate, precision: 5, scale: 2, comment: "Tarifa de IVA aplicada"
      t.decimal :consumption_tax_rate, precision: 5, scale: 2, comment: "Tarifa de Impuesto Nacional al Consumo si aplica"

      t.decimal :withholding_tax, precision: 15, scale: 2, comment: "Retefuente aplicada si aplica"
      t.decimal :withholding_ica, precision: 15, scale: 2, comment: "Retención ICA si aplica"
      t.decimal :stamp_tax, precision: 15, scale: 2, comment: "Impuesto de timbre si aplica"

      t.string :currency, default: "COP", comment: "Moneda de la transacción"
      t.decimal :exchange_rate, precision: 15, scale: 6, comment: "Tasa de cambio usada si moneda ≠ COP"

      t.string :payment_method, comment: "Método de pago: contado, crédito, transferencia, etc."
      t.string :payment_terms, comment: "Condiciones de pago acordadas"
      t.string :delivery_method, comment: "Medio de entrega del documento (electrónico, físico, mixto)"

      t.integer :status, default: 0, comment: "Estado interno: pending, processed, error, cancelled"
      t.integer :dian_status, default: 0, comment: "Estado DIAN: accepted, rejected, pending, error"

      t.string :software_id, comment: "Identificador de software DIAN del proveedor"
      t.string :software_security_code, comment: "Código de seguridad del software DIAN"

      t.text :xml_raw, comment: "Contenido XML original de la factura para auditoría"      
      t.jsonb :metadata, default: {}, comment: "Campos adicionales no estandarizados provenientes del XML DIAN"
      t.string :zip_uri

      t.timestamps
    end

    add_index :bills, :emitter_nit
    add_index :bills, :buyer_nit
    add_index :bills, :issue_date
    add_index :bills, :status
    add_index :bills, :dian_status
  end

  def self.down
    drop_table :bills
  end
end


