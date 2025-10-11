class CreatePresentations < ActiveRecord::Migration[7.2]
  def change
    create_table :presentations do |t|
      t.references :user, null: false, foreign_key: true
      t.string :title
      t.text :description
      t.string :theme

      t.timestamps
    end
  end
end
