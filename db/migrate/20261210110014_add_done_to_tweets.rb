class AddDoneToTweets < ActiveRecord::Migration[8.1]
  def change
    add_column :tweets, :done, :boolean, default: false, null: false
  end
end