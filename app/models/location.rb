class Location < ApplicationRecord
  belongs_to :organization
  has_many :jobs, dependent: :destroy

  validates :name, presence: true
end
