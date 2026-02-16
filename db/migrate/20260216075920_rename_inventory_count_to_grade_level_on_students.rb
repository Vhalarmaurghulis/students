class RenameInventoryCountToGradeLevelOnStudents < ActiveRecord::Migration[8.1]
  def change
    rename_column :students, :inventory_count, :grade_level
    change_column_default :students, :grade_level, from: 0, to: nil
  end
end
