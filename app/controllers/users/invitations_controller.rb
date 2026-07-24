class Users::InvitationsController < Devise::InvitationsController
    before_action :configure_permitted_parameters
    layout "sign_in"

    
    def create
      
      super
  
      if resource_invited
        if is_flashing_format? && self.resource.invitation_sent_at
          set_flash_message :notice, :send_instructions, email: self.resource.email
        end
        if self.method(:after_invite_path_for).arity == 1
          respond_with resource, location: after_invite_path_for(current_inviter)
        else
          respond_with resource, location: after_invite_path_for(current_inviter, resource)
        end
      else
        respond_with(resource)
      end
    end


    protected

    def after_invite_path_for(resource)
      users_path 
    end

    # Permit the new params here.
    def configure_permitted_parameters
      devise_parameter_sanitizer.permit(:invite, keys: [:first_name, :last_name, :role, :email, :role, :employment_type, :status, :group_id, :onboarding_date, :offboarding_date])
    end
  end
