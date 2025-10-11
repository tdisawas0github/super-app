class CreateDocuments < ActiveRecord::Migration[7.2]
  def change
    create_table :documents do |t|
      t.references :user, null: false, foreign_key: true
      t.string :title
      t.boolean :shared
      t.string :share_token

      t.timestamps
    end
  end
end
