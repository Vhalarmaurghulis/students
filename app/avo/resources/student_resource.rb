# frozen_string_literal: true

module Avo
  module Resources
    class StudentResource < Avo::BaseResource
      self.title = :first_name
      self.model_class = ::Student

      def fields
        field :id, as: :id
        field :first_name, as: :text
        field :middle_name, as: :text
        field :last_name, as: :text
        field :age, as: :number
      end
    end
  end
end
