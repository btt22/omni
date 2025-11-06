class Course < ApplicationRecord
    has_many :lesson, dependent: :destroy
    has_many :reviews, dependent: :destroy
    validates :name, presence: true, uniqueness: true
    validates :description, presence: true
end
