class CreateDiaries < ActiveRecord::Migration[8.1]
  def change
    create_table :diaries do |t|
      t.references :user, null: false, foreign_key: true
      t.date :date
      t.string :title
      t.text :body
      t.text :good
      t.text :bad
      t.text :improve
      t.text :learned
      t.text :tomorrow

      t.timestamps
    end
  end
end
