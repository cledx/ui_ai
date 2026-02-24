class CreateUiComponents < ActiveRecord::Migration[8.1]
  def change
    create_table :ui_components do |t|
      t.text :html
      t.text :css
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
