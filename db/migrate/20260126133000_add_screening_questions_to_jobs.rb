class AddScreeningQuestionsToJobs < ActiveRecord::Migration[8.1]
  def change
    add_column :jobs, :screening_questions, :jsonb, null: false, default: []
  end
end
