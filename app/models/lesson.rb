class Lesson < ApplicationRecord
  belongs_to :course
  validates :title, presence: true
  has_one_attached :content
  validate :validate_content_type

  private

  def validate_content_type
    if content.attached? && !content.content_type.in?(%w(application/vnd.openxmlformats-officedocument.wordprocessingml.document text/plain application/pdf application/rtf))
      errors.add(:content, 'Il tipo di file non è consentito')
    end
  end
end
