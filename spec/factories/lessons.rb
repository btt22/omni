FactoryBot.define do
    factory :lesson do
      sequence(:title) { |n| "Lezione #{n}" }
      association :course
  
      after(:build) do |lesson|
        # Allegato di esempio
        lesson.content.attach(
          io: File.open(Rails.root.join("spec/fixtures/files/sample.pdf")),
          filename: "sample.pdf",
          content_type: "application/pdf"
        )
      end
    end
  end

  