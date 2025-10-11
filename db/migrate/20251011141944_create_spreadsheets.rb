class CreateSpreadsheets < ActiveRecord::Migration[7.2]
  def change
    create_table :spreadsheets do |t|
      t.references :user, null: false, foreign_key: true
      t.string :title
      t.json :data
      t.integer :rows
      t.integer :columns

      t.timestamps
    end
  end
end
