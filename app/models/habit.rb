class Habit < ApplicationRecord
  MAX_PER_MONTH = 5

  belongs_to :user
  has_many :habit_checks, dependent: :destroy

  validates :name, presence: true, length: { maximum: 30 }
  validates :month, presence: true
  validate :within_monthly_limit, on: :create

  private

  # 1か月に5個まで
  def within_monthly_limit
    return unless user && month
    if user.habits.where(month: month).count >= MAX_PER_MONTH
      errors.add(:base, "毎日やることは1か月に#{MAX_PER_MONTH}個までです")
    end
  end
end
