class CreateInternetUsages < ActiveRecord::Migration[8.0]
  def change
    create_table :internet_usages do |t|
      # region, year, percentage, source
      t.string :region
      t.integer :year
      t.decimal :percentage
      t.string :source
      t.timestamps
    end
  end
end
