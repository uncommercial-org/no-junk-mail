class CreateStickerRequests < ActiveRecord::Migration[8.0]
  def change
    create_table :sticker_requests do |t|
      t.string :request_type, null: false
      t.string :email
      t.string :name
      t.string :address_line1
      t.string :address_line2
      t.string :city
      t.string :postal_code
      t.string :province
      t.integer :quantity, default: 1, null: false
      t.string :status, default: "pending", null: false
      t.string :ip_address
      t.float :recaptcha_score
      t.boolean :pii_deleted, default: false, null: false

      t.timestamps
    end

    add_index :sticker_requests, :request_type
    add_index :sticker_requests, :status
    add_index :sticker_requests, :ip_address
    add_index :sticker_requests, :created_at
  end
end
