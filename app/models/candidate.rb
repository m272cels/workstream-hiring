class Candidate < ApplicationRecord
  has_many :job_applications, dependent: :destroy

  validates :first_name, :last_name, :email, :phone, presence: true
end
