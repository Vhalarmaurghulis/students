class DropProducts < ActiveRecord::Migration[8.1]
  def change
    drop_table :products, if_exists: true
  end
end
