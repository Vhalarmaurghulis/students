class Subscriber < ApplicationRecord
  belongs_to :student, touch: true
  validates :email, presence: true, format: { with: URI::MailTo::EMAIL_REGEXP }, uniqueness: { scope: :student_id }
end
