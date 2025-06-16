class CreatePayments < ActiveRecord::Migration[8.0]
  def change
    create_table :payments do |t|
      t.string :order_id, null: false
      t.integer :amount, null: false
      t.string :status, default: 'pending'
      t.string :payment_key
      t.string :payment_method
      t.string :card_type
      t.string :customer_name
      t.string :customer_email
      t.text :course_items, null: false # JSON 형태로 저장
      t.text :failure_reason
      t.references :user, null: false, foreign_key: true
      t.datetime :approved_at

      t.timestamps
    end
    
    add_index :payments, :order_id, unique: true
    add_index :payments, :payment_key
    add_index :payments, :status
    add_index :payments, [:user_id, :status]
  end
end
