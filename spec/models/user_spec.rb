require 'rails_helper'
RSpec.describe User, type: :model do
    subject(:user) do
        described_class.new(
          last_name: "Doe",
          first_name: "John",
          email: "john.doe@example.com"
        )
      end
    
      it "is valid with a last name, first name, and email" do
        expect(user).to be_valid
      end
    
      it "is not valid without a last name" do
        user.last_name = nil
        expect(user).to_not be_valid
      end
    
      it "is not valid without a first name" do
        user.first_name = nil
        expect(user).to_not be_valid
      end
    
      it "is not valid without an email" do
        user.email = nil
        expect(user).to_not be_valid
      end
    
      it "is not valid with an invalid email format" do
        user.email = "invalid_email"
        expect(user).to_not be_valid
      end
    
      # Add more tests as needed, such as uniqueness validation for email, etc.
end
