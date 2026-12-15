# 「毎日やること」の表に必要なデータを読み込む（日記ページと習慣ページで共通）
module HabitTracker
  extend ActiveSupport::Concern

  private

  def load_habit_tracker
    @month = begin
      params[:month].present? ? Date.strptime(params[:month], "%Y-%m") : Date.current.beginning_of_month
    rescue Date::Error
      Date.current.beginning_of_month
    end

    @habits = current_user.habits.where(month: @month).order(:created_at)
    @days = (@month..@month.end_of_month).to_a
    @checks = HabitCheck.where(habit_id: @habits.ids, date: @days).pluck(:habit_id, :date).to_set
    @last_month_habits = current_user.habits.where(month: @month.prev_month).order(:created_at)
  end
end
