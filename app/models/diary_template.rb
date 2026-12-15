class DiaryTemplate < ApplicationRecord
  MAX_ITEMS = 6

  belongs_to :user
  has_many :diaries, dependent: :nullify   # 形式を消しても、書いた日記は残す

  validates :name, presence: true, length: { maximum: 20 }
  validate :items_are_valid

  # 書く項目を配列で返す（空行は無視）
  def items
    item_names.to_s.lines.map(&:strip).reject(&:blank?)
  end

  private

  def items_are_valid
    if items.empty?
      errors.add(:base, "書く項目を1つ以上入れてください")
    elsif items.size > MAX_ITEMS
      errors.add(:base, "書く項目は#{MAX_ITEMS}個までです")
    elsif items.uniq.size != items.size
      errors.add(:base, "同じ名前の項目があります")
    end
  end
end
