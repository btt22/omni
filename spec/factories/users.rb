FactoryBot.define do
    factory :user do
      sequence(:email) { |n| "user#{n}@example.com" }
      password { "password" }
      password_confirmation { "password" }
  
      # Default role
      role { :student }
  
      trait :educator do
        role { :educator }
      end
  
      trait :superuser do
        role { :superuser }
      end
    end
  end
  