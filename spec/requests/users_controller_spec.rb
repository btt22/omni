require 'rails_helper'

RSpec.describe UsersController, type: :controller do
  let(:valid_attrs) do
    {
      email: "test@example.com",
      password: "password123",
      password_confirmation: "password123"
    }
  end

  let(:invalid_attrs) do
    {
      email: "",
      password: "",
      password_confirmation: ""
    }
  end

  let!(:user) do
    User.create!(
      email: "existing@example.com",
      password: "password123",
      password_confirmation: "password123"
    )
  end

  before do
    allow(controller).to receive(:authenticate_user!).and_return(true)  # Simula l'utente loggato per update, edit e destroy
    allow(controller).to receive(:current_user).and_return(user)
  end

  describe "POST #create" do
    before { ActionMailer::Base.deliveries.clear }

    it "creates a new user with valid attributes" do
      expect {
        post :create, params: { user: valid_attrs }
      }.to change(User, :count).by(1)
      expect(response).to redirect_to(root_path)
    end

    it "sends confirmation email on successful creation" do
      post :create, params: { user: valid_attrs }
      expect(ActionMailer::Base.deliveries.count).to eq(1)
    end

    it "does not create user with invalid attributes" do
      expect {
        post :create, params: { user: invalid_attrs }
      }.not_to change(User, :count)

    end

    it "sets role to student if admin password missing or incorrect" do
      post :create, params: { user: valid_attrs }
      expect(User.last.role).to eq("student")
    end
  end


  describe "PUT #update" do
    before { ActionMailer::Base.deliveries.clear }

    it "updates account successfully with valid attributes" do
      put :update, params: { user: { password: "newpass123", password_confirmation: "newpass123" } }
      user.reload
      puts user.errors.full_messages # per debug
      expect(user.reload.authenticate("newpass123")).to be_truthy
      expect(response).to redirect_to(root_path)
      
    end
  end

  describe "DELETE #destroy" do
    it "deletes the current user and redirects to root" do
      
      expect {
        delete :destroy
      }.to change(User, :count).by(-1)
      expect(response).to redirect_to(root_path)
      
    end
  end
end
