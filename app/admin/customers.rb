ActiveAdmin.register Customer do

  # See permitted parameters documentation:
  # https://github.com/activeadmin/activeadmin/blob/master/docs/2-resource-customization.md#setting-up-strong-parameters
  #
  # Uncomment all parameters which should be permitted for assignment
  #
  permit_params :full_name, :phone_number, :email_address, :notes, :image
  #
  # or
  #
  # permit_params do
  #   permitted = [:full_name, :phone_number, :email_address, :notes]
  #   permitted << :other if params[:action] == 'create' && current_user.admin?
  #   permitted
  # end
  index do
    selectable_column
    id_column
    column :full_name
    column :email_address
    column :phone_number
    column :notes
    column :image do |customer|
      if customer.image.attached?
        image_tag url_for(customer.image), height: 60
      end
    end
    actions
  end

  form do |f|
    f.inputs do
      f.input :full_name
      f.input :email_address
      f.input :phone_number
      f.input :notes
      f.input :image, as: :file
    end
    f.actions
  end

  filter :full_name
  filter :email_address
  filter :phone_number
  filter :created_at

end
