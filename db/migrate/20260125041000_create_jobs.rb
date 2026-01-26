class CreateJobs < ActiveRecord::Migration[8.1]
  def change
    create_table :jobs do |t|
      t.references :location, null: false, foreign_key: true
      t.references :organization, null: false, foreign_key: true
      t.string :title, null: false
      t.text :description
      t.string :status, null: false, default: "draft"
      t.string :employment_type, null: false, default: "full_time"
      t.decimal :pay_rate_min, precision: 8, scale: 2
      t.decimal :pay_rate_max, precision: 8, scale: 2
      t.integer :positions_available, null: false, default: 1

      t.timestamps
    end

    add_index :jobs, :status
  end
end
