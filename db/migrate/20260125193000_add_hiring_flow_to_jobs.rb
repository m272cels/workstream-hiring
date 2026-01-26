class AddHiringFlowToJobs < ActiveRecord::Migration[8.1]
  class Job < ApplicationRecord
  end

  class HiringFlow < ApplicationRecord
  end

  class Organization < ApplicationRecord
  end

  def up
    add_reference :jobs, :hiring_flow, foreign_key: true

    Job.reset_column_information
    HiringFlow.reset_column_information

    Organization.find_each do |organization|
      flow = HiringFlow.find_or_create_by!(organization_id: organization.id, name: "Hourly Staff") do |record|
        record.default = true
      end

      Job.where(organization_id: organization.id, hiring_flow_id: nil).update_all(hiring_flow_id: flow.id)
    end

    change_column_null :jobs, :hiring_flow_id, false
  end

  def down
    remove_reference :jobs, :hiring_flow, foreign_key: true
  end
end
