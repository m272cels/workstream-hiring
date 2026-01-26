class Organization < ApplicationRecord
  has_many :locations, dependent: :destroy
  has_many :jobs, dependent: :destroy
  has_many :hiring_flows, dependent: :destroy
  has_many :hiring_stages, dependent: :destroy
end
