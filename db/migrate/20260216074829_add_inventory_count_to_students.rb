class AddInventoryCountToStudents < ActiveRecord::Migration[8.1]
  def change
    add_column :students, :inventory_count, :integer, default: 0
  end
end
