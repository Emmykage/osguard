class VendorsController < ApplicationController
  
  def index
    @vendors = Vendor.all
  end

  def show

  end

  def new
    @vendor = Vendor.new
  end

  def create
    @vendor = Vendor.new(vendor_params)
    set_default_data_classification
    respond_to do |format|
    if @vendor.save
      format.html { redirect_to vendors_url, notice: "Vendor was successfully created"}
      format.json {render :show, status: :created, location: @vendor }

    else
      format.html { render :edit, status: :unprocessable_entity }
      format.json { render json: @vendor.errors, status: :unprocessable_entity }
    end
  end
  end

  def edit

  end

  def destroy
    @vendor.destroy
    
    respond_to do |format|
      format.html { redirect_to vendors_url, notice: "Vendor was successfully destroyed." }
      format.json { head :no_content }
    end
  end

  private

  def set_vendor
    @vendor = Vendor.find(params[:id])
  end

  def vendor_params
    params.require(:vendor).permit(:name,  :account_owner_id, :engagement_date, :auth_type, :risk, :description, :website, data_classification: [:employee_data, :corporate_data, :customer_data, :personal_data, :healthcare_data, :payments_data])
  end

  def set_default_data_classification
    data_classification_defaults = { employee_data: false, corporate_data: false, customer_data: false, personal_data: false, healthcare_data: false, payments_data: false }
    @vendor.data_classification = data_classification_defaults.merge(@vendor.data_classification || {})
  end
  
end