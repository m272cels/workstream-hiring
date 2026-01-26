class CreateCandidates < ActiveRecord::Migration[8.1]
  def change
    create_table :candidates do |t|
      t.string :first_name, null: false
      t.string :last_name, null: false
      t.string :email, null: false
      t.string :phone, null: false
      t.string :source
      t.jsonb :metadata, null: false, default: {}

      t.timestamps
    end

    add_index :candidates, :email
    add_index :candidates, :phone
    add_index :candidates, [ :first_name, :last_name ]
  end
end
