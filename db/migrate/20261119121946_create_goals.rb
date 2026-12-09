class CreateGoals < ActiveRecord::Migration[8.1]
  def change
    create_table :goals do |t|
      t.references :user, null: false, foreign_key: true
      t.text :week
      t.text :month
      t.text :year

      t.timestamps
    end
  end
end
