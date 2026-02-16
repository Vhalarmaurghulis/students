class Student < ApplicationRecord
  has_many :check_ins, dependent: :destroy
  has_many :subscribers, dependent: :destroy
  has_one_attached :featured_image
 validates :first_name, presence: true
 validates :age, presence: true
 validates :grade_level, numericality: { only_integer: true, greater_than_or_equal_to: 1, less_than_or_equal_to: 12 }, allow_nil: true
 has_rich_text :description
end
