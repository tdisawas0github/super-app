class CreateNotes < ActiveRecord::Migration[7.2]
  def change
    create_table :notes do |t|
      t.references :user, null: false, foreign_key: true
      t.string :title
      t.text :content
      t.string :color
      t.boolean :pinned
      t.boolean :archived

      t.timestamps
    end
  end
end
