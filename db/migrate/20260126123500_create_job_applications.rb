class CreateJobApplications < ActiveRecord::Migration[8.1]
  def change
    create_table :job_applications do |t|
      t.references :organization, null: false, foreign_key: true
      t.references :job, null: false, foreign_key: true
      t.references :candidate, null: false, foreign_key: true
      t.references :current_stage, null: false, foreign_key: { to_table: :hiring_stages }
      t.jsonb :screening_answers, null: false, default: {}
      t.integer :match_score
      t.datetime :reviewed_at
      t.datetime :interviewed_at
      t.datetime :offered_at
      t.datetime :hired_at
      t.datetime :rejected_at
      t.text :notes

      t.timestamps
    end

    add_index :job_applications, [ :candidate_id, :job_id ], unique: true
  end
end
