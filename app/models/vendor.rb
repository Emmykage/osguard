class Vendor < ApplicationRecord
  store_accessor :data_classification, :employee_data, :corporate_data, :customer_data, :personal_data, :healthcare_data, :payments_data
 
  enum :auth_type, { Unknown: 0, SSO: 1, Password: 2 }
  enum :risk, { Low: 0, Medium: 1, High: 2 }

  belongs_to :account_owner, class_name: 'User'
  has_many :documents, as: :documentable


  def owner_name
    self.account_owner.full_name

  end

  def active 
    if self.is_active
      "Active"
    else
      "--"
  end
end

  def last_review
    self.last_review_date unless nil
      
    "--"
  end

end
