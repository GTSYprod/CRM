class Customer < ApplicationRecord

  has_one_attached :image
  validates :full_name, :phone_number, presence: true

  def self.ransackable_attributes(auth_object = nil)
    ["full_name", "email_address", "phone_number", "notes"]
  end

  def self.ransackable_associations(auth_object = nil)
    []
  end
end
