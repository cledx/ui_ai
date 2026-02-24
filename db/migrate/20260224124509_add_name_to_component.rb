class AddNameToComponent < ActiveRecord::Migration[8.1]
  def change
    add_column :ui_components, :name, :string
  end
end
