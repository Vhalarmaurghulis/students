class CreateCheckIns < ActiveRecord::Migration[8.1]
  def change
    create_table :check_ins do |t|
      t.belongs_to :student, null: false, foreign_key: true
      t.string :action, null: false

      t.timestamps
    end
  end
end
