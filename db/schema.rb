# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[7.1].define(version: 2025_10_30_221142) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "plpgsql"

  create_table "bill_items", force: :cascade do |t|
    t.bigint "bill_id", null: false
    t.string "name", comment: "Nombre del producto o servicio"
    t.string "sku", comment: "Código o referencia interna del producto"
    t.string "reference", comment: "Referencia del proveedor o código DIAN"
    t.text "description", comment: "Descripción detallada del item"
    t.string "unit_measure", comment: "Unidad de medida (NIU, H87, EA, etc)"
    t.decimal "quantity", precision: 12, scale: 4, default: "0.0", comment: "Cantidad"
    t.decimal "unit_price", precision: 12, scale: 2, default: "0.0", comment: "Precio unitario sin impuestos"
    t.decimal "discount", precision: 12, scale: 2, default: "0.0", comment: "Valor total de descuentos"
    t.decimal "tax_rate", precision: 5, scale: 4, default: "0.0", comment: "Porcentaje de IVA (ej: 0.19)"
    t.decimal "tax_amount", precision: 12, scale: 2, default: "0.0", comment: "Valor del IVA del item"
    t.decimal "total_amount", precision: 12, scale: 2, default: "0.0", comment: "Total del item después de impuestos"
    t.text "xml_raw", comment: "XML original del item para auditoría y trazabilidad"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["bill_id"], name: "index_bill_items_on_bill_id"
    t.index ["name"], name: "index_bill_items_on_name"
    t.index ["reference"], name: "index_bill_items_on_reference"
    t.index ["sku"], name: "index_bill_items_on_sku"
  end

  create_table "bills", force: :cascade do |t|
    t.bigint "user_id", null: false
    t.string "document_type", null: false, comment: "Tipo de documento: factura, nota débito, nota crédito, etc."
    t.string "prefix", comment: "Prefijo autorizado por DIAN para la numeración"
    t.string "bill_number", null: false, comment: "Número consecutivo de la factura"
    t.string "cufe", null: false, comment: "Código Único de Factura Electrónica (validación DIAN)"
    t.string "resolution_number", comment: "Número de resolución de facturación DIAN"
    t.date "resolution_date", comment: "Fecha de la resolución DIAN"
    t.date "resolution_valid_from", comment: "Inicio del rango de validez de la resolución DIAN"
    t.date "resolution_valid_to", comment: "Fin del rango de validez de la resolución DIAN"
    t.datetime "issue_date", null: false, comment: "Fecha y hora de emisión"
    t.datetime "due_date", comment: "Fecha límite de pago"
    t.string "emitter_name", null: false, comment: "Razón social del emisor"
    t.string "emitter_nit", null: false, comment: "NIT del emisor sin dígito de verificación"
    t.string "emitter_dv", comment: "Dígito de verificación del NIT"
    t.string "emitter_legal_responsibility", comment: "Responsabilidad fiscal (ej. Responsable de IVA, Simplificado, etc.)"
    t.string "emitter_address", comment: "Dirección del emisor"
    t.string "emitter_city", comment: "Ciudad del emisor"
    t.string "emitter_department", comment: "Departamento del emisor"
    t.string "buyer_name", null: false, comment: "Nombre o razón social del comprador"
    t.string "buyer_nit", null: false, comment: "NIT o identificación del comprador"
    t.string "buyer_dv", comment: "Dígito de verificación del comprador"
    t.string "buyer_email", comment: "Correo del comprador para envío de factura"
    t.string "buyer_address", comment: "Dirección del comprador"
    t.string "buyer_city", comment: "Ciudad del comprador"
    t.string "buyer_department", comment: "Departamento del comprador"
    t.decimal "subtotal", precision: 15, scale: 2, comment: "Valor antes de impuestos y descuentos"
    t.decimal "discount_amount", precision: 15, scale: 2, comment: "Valor total descontado"
    t.decimal "tax_base_amount", precision: 15, scale: 2, comment: "Base gravable para impuestos"
    t.decimal "tax_amount", precision: 15, scale: 2, comment: "Valor total de impuestos"
    t.decimal "total_amount", precision: 15, scale: 2, null: false, comment: "Valor total de la factura"
    t.boolean "tax_included", default: false, comment: "Indica si los impuestos están incluidos en los valores"
    t.decimal "iva_rate", precision: 5, scale: 2, comment: "Tarifa de IVA aplicada"
    t.decimal "consumption_tax_rate", precision: 5, scale: 2, comment: "Tarifa de Impuesto Nacional al Consumo si aplica"
    t.string "currency", default: "COP", comment: "Moneda de la transacción"
    t.decimal "exchange_rate", precision: 15, scale: 6, comment: "Tasa de cambio usada si moneda ≠ COP"
    t.string "payment_method", default: "0", comment: "Método de pago: contado, crédito, transferencia, etc."
    t.string "payment_terms", comment: "Condiciones de pago acordadas"
    t.integer "status", default: 0, comment: "Estado interno: pending, processed, error, cancelled"
    t.integer "dian_status", default: 0, comment: "Estado DIAN: accepted, rejected, pending, error"
    t.text "xml_raw", comment: "Contenido XML original de la factura para auditoría"
    t.jsonb "metadata", default: {}, comment: "Campos adicionales no estandarizados provenientes del XML DIAN"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["buyer_nit"], name: "index_bills_on_buyer_nit"
    t.index ["cufe"], name: "index_bills_on_cufe", unique: true
    t.index ["dian_status"], name: "index_bills_on_dian_status"
    t.index ["emitter_nit"], name: "index_bills_on_emitter_nit"
    t.index ["issue_date"], name: "index_bills_on_issue_date"
    t.index ["status"], name: "index_bills_on_status"
    t.index ["user_id"], name: "index_bills_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "name"
    t.string "last_name"
    t.string "username"
    t.string "image"
    t.string "email", default: "", null: false
    t.string "encrypted_password", default: "", null: false
    t.json "tokens"
    t.string "provider", default: "email", null: false
    t.string "uid", default: "", null: false
    t.string "reset_password_token"
    t.datetime "reset_password_sent_at"
    t.boolean "allow_password_change", default: false
    t.datetime "remember_created_at"
    t.string "confirmation_token"
    t.datetime "confirmed_at"
    t.datetime "confirmation_sent_at"
    t.string "unconfirmed_email"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["confirmation_token"], name: "index_users_on_confirmation_token", unique: true
    t.index ["email"], name: "index_users_on_email", unique: true
    t.index ["reset_password_token"], name: "index_users_on_reset_password_token", unique: true
    t.index ["uid", "provider"], name: "index_users_on_uid_and_provider", unique: true
  end

  add_foreign_key "bill_items", "bills"
  add_foreign_key "bills", "users"
end
