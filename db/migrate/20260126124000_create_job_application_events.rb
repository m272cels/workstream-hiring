class CreateJobApplicationEvents < ActiveRecord::Migration[8.1]
  def change
    create_table :job_application_events do |t|
      t.references :organization, null: false, foreign_key: true
      t.references :job_application, null: false, foreign_key: true
      t.references :hiring_stage, foreign_key: true
      t.string :event_type, null: false
      t.text :notes
      t.jsonb :metadata, null: false, default: {}

      t.timestamps
    end
  end
end
