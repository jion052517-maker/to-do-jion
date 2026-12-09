class AddOverallToTweets < ActiveRecord::Migration[8.1]
  def change
    add_column :tweets, :overall, :integer
  end
end
