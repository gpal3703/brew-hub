class CreateOrders < ActiveRecord::Migration[8.1]
  def change
    create_table :orders do |t|
      t.integer :status
      t.integer :total_cents

      t.timestamps
    end
  end
end
