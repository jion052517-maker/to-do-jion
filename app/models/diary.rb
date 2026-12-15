class Diary < ApplicationRecord
  # 最初から用意している形式
  KINDS = { "basic" => "基本の日記", "thanks" => "感謝日記", "review" => "ふりかえり" }.freeze
  # 自分で作った形式
  CUSTOM = "custom".freeze

  belongs_to :user
  belongs_to :diary_template, optional: true

  validates :date, presence: true
  validates :kind, inclusion: { in: KINDS.keys + [CUSTOM] }
  # 同じ日・同じ形式の日記は1つまで（自分の形式は、形式ごとに1つ）
  validates :kind, uniqueness: { scope: [:user_id, :date, :diary_template_id],
                                 message: "の日記は、この日にもう書いてあります" }
  validate :template_is_mine

  def custom?
    kind == CUSTOM
  end

  def kind_name
    custom? ? (diary_template&.name || "自分の形式") : KINDS[kind]
  end

  # 自分の形式の項目（形式を消したあとは、書いた項目名をそのまま使う）
  def custom_items
    diary_template&.items.presence || (answers || {}).keys
  end

  def answer_for(item)
    (answers || {})[item]
  end

  private

  def template_is_mine
    if diary_template && diary_template.user_id != user_id
      errors.add(:base, "この形式は使えません")
    end
  end
end
