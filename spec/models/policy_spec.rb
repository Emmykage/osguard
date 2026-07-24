require 'rails_helper'

RSpec.describe Policy, type: :model do
    it "is valid with a name, description, review period, and user" do
        user = User.create(first_name: "John", last_name: "Doe", email: "jon@gmail.com")  # Assuming User model exists
    
        policy = Policy.new(
          name: "Policy One",
          description: "Policy description",
          review_period: 1,  # Assuming review_period is an integer representing months
          author: user
        )
    
        expect(policy).to be_valid
      end
    
      it "is not valid without a name" do
        policy = Policy.new(name: nil)
        expect(policy).to_not be_valid
      end
    
      it "is not valid without a description" do
        policy = Policy.new(description: nil)
        expect(policy).to_not be_valid
      end
    
      it "is not valid without a review period" do
        policy = Policy.new(review_period: nil)
        expect(policy).to_not be_valid
      end
    
      it "is not valid without a user" do
        policy = Policy.new(author: nil)
        expect(policy).to_not be_valid
      end
end