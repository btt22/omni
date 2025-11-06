require 'rails_helper'

RSpec.describe User, type: :model do
  describe "validations" do
    it "is valid with a valid email and password" do
      user = User.new(email: "test@example.com", password: "password123")
      expect(user).to be_valid
    end

    it "is invalid without an email" do
      user = User.new(password: "password123")
      expect(user).to_not be_valid
      expect(user.errors[:email]).to include("can't be blank")
    end

    it "rejects invalid email formats" do
      user = User.new(email: "invalid_email", password: "password123")
      expect(user).to_not be_valid
    end
  end

  describe "email normalization" do
    it "downcases email before saving" do
      user = User.new(email: "Test@Email.COM", password: "password123")
      user.save
      expect(user.email).to eq("test@email.com")
    end

    it "downcases unconfirmed_email before saving" do
      user = User.new(email: "test@email.com", password: "password123")
      user.unconfirmed_email = "NewEmail@Mail.COM"
      user.save
      expect(user.unconfirmed_email).to eq("newemail@mail.com")
    end
  end

  describe "roles" do
    it "defaults to :student role" do
      user = User.create(email: "role@test.com", password: "password123")
      expect(user.role).to eq("student")
    end

    it "allows educator role" do
      user = User.create(email: "prof@test.com", password: "password123", role: :educator)
      expect(user.educator?).to be true
    end
  end

  describe "#confirmed?" do
    it "returns false when confirmed_at is nil" do
      user = User.create(email: "user@test.com", password: "password123")
      expect(user.confirmed?).to be false
    end

    it "returns true when confirmed_at is present" do
      user = User.create(email: "user@test.com", password: "password123", confirmed_at: Time.current)
      expect(user.confirmed?).to be true
    end
  end
end
