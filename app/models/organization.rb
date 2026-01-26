class Organization < ApplicationRecord
  has_many :locations, dependent: :destroy
  has_many :jobs, dependent: :destroy
end
