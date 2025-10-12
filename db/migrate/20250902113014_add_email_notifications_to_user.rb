class AddEmailNotificationsToUser < ActiveRecord::Migration[7.2]
  def change
    add_column :users, :email_notification, :boolean, default: false
  end
end
