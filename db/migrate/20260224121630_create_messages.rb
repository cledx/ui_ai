class CreateMessages < ActiveRecord::Migration[8.1]
  def change
    create_table :messages do |t|
      t.text :content
      t.string :role
      t.references :user, null: false, foreign_key: true
      t.references :ui_component, null: false, foreign_key: true

      t.timestamps
    end
  end
end
