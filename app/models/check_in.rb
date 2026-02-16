class CheckIn < ApplicationRecord
  belongs_to :student, touch: true

  validates :action, presence: true, inclusion: { in: %w[ arrived left ] }
end
