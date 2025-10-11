class CreateTransactions < ActiveRecord::Migration[7.2]
  def change
    create_table :transactions do |t|
      t.references :user, null: false, foreign_key: true
      t.string :title
      t.text :description
      t.decimal :amount
      t.string :category
      t.string :transaction_type
      t.date :transaction_date

      t.timestamps
    end
  end
end
