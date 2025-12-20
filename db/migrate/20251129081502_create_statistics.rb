class CreateStatistics < ActiveRecord::Migration[8.0]
  def change
    create_table :statistics do |t|
      t.string :key, null: false
      t.integer :value, limit: 8, default: 0, null: false

      t.timestamps
    end
    add_index :statistics, :key, unique: true
  end
end
