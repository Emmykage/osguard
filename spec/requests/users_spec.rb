require 'rails_helper'

RSpec.describe "Users", type: :request do

  describe "GET /users" do
    it "works! (now write some real specs)" do
      get "/users"
      expect(response).to have_http_status(200)
    end
  end
  describe "POST /users" do
    let(:valid_attributes) do
      {
        last_name: "Doe",
        first_name: "John",
        email: "john.doe@example.com"
      }
    end

    let(:invalid_attributes) do
      {
        last_name: nil,
        first_name: nil,
        email: nil
      }
    end

    context "with valid parameters" do
      it "creates a new User" do
        expect {
          post "/users", params: { user: valid_attributes }
        }.to change(User, :count).by(1)

        # expect(response).to have_http_status(201)
      end
    end

    context "with invalid parameters" do
      it "does not create a new User" do
        expect {
          post "/users", params: { user: invalid_attributes }
        }.to_not change(User, :count)

        expect(response).to have_http_status(406)
      end
    end
  end
end