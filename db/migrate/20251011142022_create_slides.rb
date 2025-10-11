class CreateSlides < ActiveRecord::Migration[7.2]
  def change
    create_table :slides do |t|
      t.references :presentation, null: false, foreign_key: true
      t.integer :position
      t.string :title
      t.text :content
      t.string :background_color
      t.string :layout

      t.timestamps
    end
  end
end
