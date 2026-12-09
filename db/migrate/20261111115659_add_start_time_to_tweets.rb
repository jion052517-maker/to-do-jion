class AddStartTimeToTweets < ActiveRecord::Migration[8.1]
  def change
    add_column :tweets, :start_time, :datetime
  end
end
