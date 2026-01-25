class CreateLocations < ActiveRecord::Migration[8.1]
  def change
    create_table :locations do |t|
      t.references :organization, null: false, foreign_key: true
      t.string :name, null: false
      t.string :address
      t.string :city
      t.string :state
      t.string :zip_code
      t.string :phone
      t.boolean :active, null: false, default: true

      t.timestamps
    end

    add_index :locations, :active
  end
end
