class UsersController < ApplicationController
  require 'csv'
  include Pagy::Backend

  before_action :set_user, only: %i[ show edit update destroy ]
  before_action :get_content_type, only: :import
  # GET /users or /users.json
  def index
    @query = User.ransack(params[:q])
    @users = @query.result(distinct: true).order(created_at: :desc).includes(:group)
    @pagy, @users = pagy(@query.result.includes(:group), items: 10)
    #@users = User.all.order(:created_at).includes(:group)
  end


  # GET /users/1 or /users/1.json
  def show
  end

  # GET /users/new
  def new
    @user = User.new
  end

  def create
    @user = User.invite!(user_params)
    respond_to do |format|
      if @user.persisted?
        format.html { redirect_to users_path, notice: "User was successfully created." }
        format.json { render :show, status: :created, location: @user }
      else
        format.turbo_stream do
          render(turbo_stream: turbo_stream.replace("user_form", partial: "users/form", locals: {user: @user}))
        end
        format.html { render :new, status: :unprocessable_entity, notice: "Unable to add user. Please try again." }
        format.json { render json: @user.errors, status: :unprocessable_entity }
      end
    end
  end

  # GET /users/1/edit
  def edit
  end


  # PATCH/PUT /users/1 or /users/1.json
  def update

    respond_to do |format|
      if @user.update(user_params)
          format.html { redirect_to users_path, notice: "User was successfully updated." }
          format.json { render :show, status: :ok, location: @user }
      else
        format.turbo_stream do
          render(turbo_stream: turbo_stream.update("user_form", partial: "users/form", locals: {user: @user}))
        end
      end
    end
  end

  # DELETE /users/1 or /users/1.json
  def destroy
    @user.destroy

    respond_to do |format|
      format.html { redirect_to users_url, notice: "User was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  def upload
  end


  def import
      
    if params[:file].present?
      uploaded_file = params[:file]
      temp_file_path = Rails.root.join('tmp', uploaded_file.original_filename).to_s

      if @content_type    
        File.open(temp_file_path, 'wb') do |file|
          file.write(uploaded_file.read)
        end
        ImportUsersJob.perform_now(temp_file_path, @content_type)
        redirect_to users_path, notice: "Importing employees, please wait a moment."
      else
        redirect_to users_path, notice: "Only CSV or Excel files are allowed."
      end

    else
      flash[:fail] = "Please select a file to upload."
      respond_to do |format|
        format.turbo_stream do
          render(turbo_stream: turbo_stream.update("upload_form", partial: "users/upload_form", locals: {user: @user}))
        end
        format.html do
          redirect_to users_path
        end
      end
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_user
      @user = User.find(params[:id])
    end

    # Only allow a list of trusted parameters through.
    def user_params
      params.require(:user).permit(:first_name, :last_name, :email, :role, :employment_type, :status, :group_id, :onboarding_date, :offboarding_date)
    end

    def get_content_type
      file = params[:file]
      if file.present?
        if ['application/vnd.ms-excel', 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet'].include?(file.content_type)
          @content_type = 'excel'
        elsif file.content_type = 'text/csv'
          @content_type = 'csv'
        end
      end
     

    end



end
