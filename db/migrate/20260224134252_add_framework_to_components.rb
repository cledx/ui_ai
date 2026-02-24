class AddFrameworkToComponents < ActiveRecord::Migration[8.1]
  def change
    add_column :ui_components, :framework, :string
    add_column :ui_components, :styling, :string
  end
end
