class AddKindAndThanksToDiaries < ActiveRecord::Migration[8.1]
  def change
    # 日記の形式（basic=基本の日記 / thanks=感謝日記 / review=ふりかえり）
    # 今までの日記は「基本の日記」になる
    add_column :diaries, :kind, :string, null: false, default: "basic"

    # 感謝日記の「ありがとう」3つ
    add_column :diaries, :thanks1, :string
    add_column :diaries, :thanks2, :string
    add_column :diaries, :thanks3, :string
  end
end
