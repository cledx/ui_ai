class AddFrameworkToMessage < ActiveRecord::Migration[8.1]
  def change
    add_column :messages, :framework, :string
    add_column :messages, :styling, :string
  end
end
