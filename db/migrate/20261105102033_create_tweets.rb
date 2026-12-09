class CreateTweets < ActiveRecord::Migration[8.1]
  def change
    create_table :tweets do |t|
      t.string :goal
      t.datetime :date
      t.integer :time
      t.text :memo

      t.timestamps
    end
  end
end
