class Review < ApplicationRecord
  belongs_to :course
  belongs_to :user, optional: true

  validates :rating, presence: true, inclusion: { in: 1..5 }
  validates :comment, length: { minimum: 10 }, allow_blank: true

end
