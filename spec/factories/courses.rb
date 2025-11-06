FactoryBot.define do
    factory :course do
      sequence(:name) { |n| "Corso #{n}" }
      description { "Descrizione del corso" }
    end
  end
  