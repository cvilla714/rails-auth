class StoreExactAmountsAndDates < ActiveRecord::Migration[8.1]
  def up
    change_column :expenses, :amount, :decimal, precision: 10, scale: 2
    change_column :expenses, :date, :date, using: "to_date(date, 'MM/DD/YYYY')"
    add_index :users, :email, unique: true
  end

  def down
    remove_index :users, :email
    change_column :expenses, :date, :string, using: "to_char(date, 'FMMM/FMDD/YYYY')"
    change_column :expenses, :amount, :integer
  end
end
