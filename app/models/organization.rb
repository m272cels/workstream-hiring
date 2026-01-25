class Organization < ApplicationRecord
  has_many :locations, dependent: :destroy
end
