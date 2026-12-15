class CreateDiaryTemplates < ActiveRecord::Migration[8.1]
  def change
    # 自分で作る日記の形式（名前＋書く項目）
    create_table :diary_templates do |t|
      t.references :user, null: false, foreign_key: true
      t.string :name, null: false
      t.text :item_names          # 書く項目（1行に1つ）
      t.timestamps
    end

    # どの形式で書いた日記か ／ 自分の項目に書いた内容
    add_reference :diaries, :diary_template, foreign_key: true
    add_column :diaries, :answers, :json
  end
end
