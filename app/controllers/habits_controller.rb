class HabitsController < ApplicationController
  include HabitTracker
  before_action :authenticate_user!
  before_action :set_month, only: [:create, :copy_last_month]

  # 単独で開いたときの「毎日やること」ページ（ふだんは日記ページの下に表示）
  def index
    load_habit_tracker
  end

  def create
    habit = current_user.habits.new(habit_params.merge(month: @month))
    if habit.save
      redirect_back fallback_location: diaries_path, notice: "毎日やることを追加しました！"
    else
      redirect_back fallback_location: diaries_path, alert: habit.errors.full_messages.first
    end
  end

  def destroy
    current_user.habits.find(params[:id]).destroy
    redirect_back fallback_location: diaries_path, notice: "削除しました"
  end

  # できた ⇔ まだ を切りかえる（日付の指定がなければ今日）
  def toggle
    habit = current_user.habits.find(params[:id])
    date = params[:date].present? ? Date.parse(params[:date]) : Date.current
    return redirect_back(fallback_location: user_root_path) if date > Date.current   # 未来はチェックしない

    check = habit.habit_checks.find_by(date: date)
    check ? check.destroy : habit.habit_checks.create(date: date)
    redirect_back fallback_location: user_root_path
  end

  # 先月と同じ「毎日やること」を今月にも入れる
  def copy_last_month
    current_user.habits.where(month: @month.prev_month).order(:created_at).each do |h|
      current_user.habits.find_or_create_by(name: h.name, month: @month)
    end
    redirect_back fallback_location: diaries_path, notice: "先月の毎日やることをコピーしました"
  end

  private

  def set_month
    @month = params[:month].present? ? Date.strptime(params[:month], "%Y-%m") : Date.current.beginning_of_month
  rescue Date::Error
    @month = Date.current.beginning_of_month
  end

  def habit_params
    params.require(:habit).permit(:name)
  end
end
