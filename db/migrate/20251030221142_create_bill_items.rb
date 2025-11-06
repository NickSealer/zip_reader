class CreateBillItems < ActiveRecord::Migration[7.1]
  def self.up
    create_table :bill_items do |t|
      t.references :bill, null: false, foreign_key: true
      t.string :name, comment: "Nombre del producto o servicio"
      t.string :sku, comment: "Código o referencia interna del producto"
      t.string :reference, comment: "Referencia del proveedor o código DIAN"
      t.text :description, comment: "Descripción detallada del item"
      t.string :unit_measure, comment: "Unidad de medida (NIU, H87, EA, etc)"
      t.decimal :quantity, precision: 12, scale: 4, default: 0, comment: "Cantidad"
      t.decimal :unit_price, precision: 12, scale: 2, default: 0, comment: "Precio unitario sin impuestos"
      t.decimal :discount, precision: 12, scale: 2, default: 0, comment: "Valor total de descuentos"
      t.decimal :tax_rate, precision: 5, scale: 4, default: 0, comment: "Porcentaje de IVA (ej: 0.19)"
      t.decimal :tax_amount, precision: 12, scale: 2, default: 0, comment: "Valor del IVA del item"
      t.decimal :total_amount, precision: 12, scale: 2, default: 0, comment: "Total del item después de impuestos"
      t.text :xml_raw, comment: "XML original del item para auditoría y trazabilidad"

      t.timestamps
    end

    add_index :bill_items, :sku
    add_index :bill_items, :name
    add_index :bill_items, :reference
  end

  def self.down
    drop_table :bill_items
  end
end
