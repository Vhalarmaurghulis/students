class CreateSubscribers < ActiveRecord::Migration[8.1]
  def change
    create_table :subscribers do |t|
      t.belongs_to :student, null: false, foreign_key: true
      t.string :name
      t.string :email, null: false

      t.timestamps
    end
  end
end
