class CreateHabits < ActiveRecord::Migration[8.1]
  def change
    # 毎日やること（1か月ごとに最大5個）
    create_table :habits do |t|
      t.references :user, null: false, foreign_key: true
      t.string :name, null: false
      t.date :month, null: false   # その月の1日（例：2026-12-01）
      t.timestamps
    end
    add_index :habits, [:user_id, :month]

    # できた日のチェック（1つの習慣につき1日1回）
    create_table :habit_checks do |t|
      t.references :habit, null: false, foreign_key: true
      t.date :date, null: false
      t.timestamps
    end
    add_index :habit_checks, [:habit_id, :date], unique: true
  end
end
