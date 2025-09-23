module Users
  class RegistrationsController < Devise::RegistrationsController
    def after_inactive_sign_up_path_for(resource)
      flash[:email] = resource.email
      confirmation_sent_path
    end
  end
end
