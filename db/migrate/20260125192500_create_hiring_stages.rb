class CreateHiringStages < ActiveRecord::Migration[8.1]
  def change
    create_table :hiring_stages do |t|
      t.references :organization, null: false, foreign_key: true
      t.references :hiring_flow, null: false, foreign_key: true
      t.string :name, null: false
      t.integer :position, null: false
      t.string :stage_type
      t.text :description
      t.jsonb :automation_rules, null: false, default: {}

      t.timestamps
    end

    add_index :hiring_stages, :position
  end
end
