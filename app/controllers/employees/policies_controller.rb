class Employees::PoliciesController < ApplicationController
    def index
        @user_policies = current_user.list_signed_policies
    end

    def show
        @policy = Document.find(params[:id]).policy
    end

    def accept
        @policy_acceptance = current_user.accepted_policies.create(document_id: params[:id])
        
        if @policy_acceptance.persisted?
            redirect_to employees_policies_path, notice: "Policy accepted"  
        else
        
            if @policy_acceptance.errors[:user_id].include?("Policy already signed")
                flash[:error] = "Policy already signed"
                redirect_to employees_policies_path
            else
                flash[:error] = "Something went wrong. Please try again."
                redirect_to employees_policies_path

            end
        end
    end
end