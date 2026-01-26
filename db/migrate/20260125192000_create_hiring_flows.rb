class CreateHiringFlows < ActiveRecord::Migration[8.1]
  def change
    create_table :hiring_flows do |t|
      t.references :organization, null: false, foreign_key: true
      t.string :name, null: false
      t.text :description
      t.boolean :default, null: false, default: false

      t.timestamps
    end
  end
end
