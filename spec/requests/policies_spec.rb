require 'rails_helper'

RSpec.describe "Policies", type: :request do

  let(:user) do 
    User.create(
      first_name: "jon", 
      last_name: "doe", 
      email: "john.doe@example.com")
  end

  describe "GET /policies" do
    it "returns a success response" do
      get "/policies"
      expect(response).to have_http_status(200)
    end
  end

  describe "POST /policies" do
    let(:valid_attributes) do
      {
        name: "Policy One",
        description: "Policy description",
        author_id: user.id
      }
    end

    let(:invalid_attributes) do
      {
        name: nil,
        description: nil,
        email: nil,
       author_id: user.id
      }
    end

    context "with valid parameters" do
      it "creates a new Policy" do
        expect {
          post "/policies", params: { policy: valid_attributes }
        }.to change(Policy, :count).by(1)

      end
    end

    context "with invalid parameters" do
      it "does not create a new Policy" do
        expect {
          post "/policies", params: { policy: invalid_attributes }
        }.to_not change(Policy, :count)

      end
    end
  end
end