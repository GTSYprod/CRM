class Customer < ApplicationRecord
  def self.ransackable_attributes(auth_object = nil)
    ["full_name", "email_address", "phone_number", "notes"]
  end
end
