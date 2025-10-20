class ActiveStorage::Attachment < ApplicationRecord
  self.table_name = "active_storage_attachments"

  belongs_to :blob, class_name: "ActiveStorage::Blob"
  belongs_to :record, polymorphic: true, inverse_of: :image_attachment, optional: true

  def self.ransackable_attributes(auth_object = nil)
    ["id", "name", "record_type", "record_id", "blob_id", "created_at"]
  end

  def self.ransackable_associations(auth_object = nil)
    ["blob", "record"]
  end
end