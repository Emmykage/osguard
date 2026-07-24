class PoliciesController < ApplicationController
    before_action :set_policy, only: %i[show setup edit update destroy]
    before_action :fetch_policy_document, only: %i[publish submit]

    # GET /policies or /policies.json
    def index
      @policies = Policy.all.includes(:documents).order(:status)
    end
  
    # GET /policies/1 or /policies/1.json
    def show
    end
  
    # GET /policies/new
    def new
      @policy = Policy.new
      @policy.documents.build 
    end

    def setup
      @policy.documents.build
    end

    def create
      @policy = Policy.new(policy_params)
      @policy.status = 'active'
      assign_approver
      respond_to do |format|
        if @policy.save
          format.html { redirect_to after_save_path(@policy), notice: "Policy was successfully created." }
        else
          format.turbo_stream do
            render(turbo_stream: turbo_stream.replace("policy_form", partial: "policies/form", locals: {policy: @policy}))
          end
          #format.html { render :new, status: :unprocessable_entity, notice: "Policy creation failed. Please try again." }
        end
      end
    end
  
    # GET /policies/1/edit
    def edit
      @policy.documents.build unless @policy.documents.exists?
    end

  
    # PATCH/PUT /policies/1 or /policies/1.json
    def update
      
      @policy.assign_attributes(policy_params)
      (assign_approver; set_to_active) if !@policy.documents.exists?

      respond_to do |format|  
        if @policy.save
          format.html { redirect_to @policy, notice: "Policy was successfully updated." }
          format.json { render :show, status: :ok, location: @policy }
        else
          format.html do
            flash[:error] = "Failed to update policy"
            redirect_to policy_url(@policy)
         end
         format.turbo_stream do
          render(turbo_stream: turbo_stream.replace("policy_form", partial: "policies/form", locals: {policy: @policy}))
         end
        end
      end
    end

    def approve
      document = Document.find(params[:document_id]) if params[:document_id].present?
      respond_to do |format|
        begin
          if document.submit
            format.html { redirect_to policy_url(@policy), notice: "Policy was successfully submitted for approval." }
            format.json { render :show, status: :ok, location: @policy }
          else
            format.html { render :edit, status: :unprocessable_entity }
            format.json { render json: @policy.errors, status: :unprocessable_entity }
          end
       
        rescue ActiveRecord::RecordNotSaved => error_message
          format.html do
            flash[:error] = error_message
            redirect_to policy_url(@policy)
          end
          format.json { render json: @policy.errors, status: :unprocessable_entity }
        end
        
      end

    end
    
    def publish
      policy = @document.policy
      respond_to do |format|
          if @document.publish
            format.html { redirect_to policy_url(policy), notice: "Policy published successfully." }
            format.json { render :show, status: :ok, location: @policy }
          else
            format.html { render :edit, status: :unprocessable_entity }
            format.json { render json: @document.errors, status: :unprocessable_entity }
          end 
      end
    end
    

  
    # DELETE /policies/1 or /policies/1.json
    def destroy
      @policy.destroy
  
      respond_to do |format|
        format.html { redirect_to policies_url, notice: "Policy was successfully destroyed." }
        format.json { head :no_content }
      end
    end
  
    private
      # Use callbacks to share common setup or constraints between actions.
      def set_policy
        @policy = Policy.find(params[:id])
      end

      def fetch_policy_document
        @document = Document.find(params[:id])
      end
  
      # Only allow a list of trusted parameters through.
      def policy_params
        params.require(:policy).permit(:name, :description, :owner_id, :review_period, :next_review_date, :acceptance_required, documents_attributes: [:id, :version, :publisher_id, :status, :date_published, :content, :document_type, :approver_id, :file])
      end

      def after_save_path(policy)
        if policy.documents.first.document_type == 'document'
          policy_path(policy)
        else
          edit_policy_path(policy)
        end
      end


      def assign_approver
        @policy.documents.each do |document|
          document.approver_id = current_user.id
          document.publisher_id = current_user.id
        end
      end

      def set_to_active
        @policy.status = 'active'
        @policy.activated_at = Time.now
      end
end

