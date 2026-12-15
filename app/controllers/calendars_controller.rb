class CalendarsController < ApplicationController
  before_action :authenticate_user!

  def show
    @date  = parse_date(params[:date]) || Date.current                 # 選んだ日
    @month = parse_month(params[:month]) || @date.beginning_of_month   # 表示する月

    # カレンダーに並べる日（前後の月のはみ出しも含めて、日曜はじまり）
    first = @month.beginning_of_month.beginning_of_week(:sunday)
    last  = @month.end_of_month.end_of_week(:sunday)
    @weeks = (first..last).each_slice(7).to_a

    # 日ごとのToDo・予定と、日記を書いた日
    @tweets_by_day = current_user.tweets
                                 .where(start_time: first.beginning_of_day..last.end_of_day)
                                 .order(:start_time)
                                 .group_by { |t| t.start_time.to_date }
    @diary_days = current_user.diaries.where(date: first..last).pluck(:date).to_set

    # ----- 右のページ：選んだ日のこと -----
    day = current_user.tweets.where(start_time: @date.all_day).to_a
    # 予定：時刻があるもの（00:00 以外）
    @day_plans = day.reject { |t| t.start_time.seconds_since_midnight.zero? }.sort_by(&:start_time)
    # ToDo：時刻なし（00:00）のもの ＋ 今日なら日付なしのToDoも
    todos = day.select { |t| t.start_time.seconds_since_midnight.zero? }
    todos += current_user.tweets.where(start_time: nil).to_a if @date == Date.current
    @day_todos = todos.sort_by { |t| [t.done ? 1 : 0, -t.overall.to_i, t.created_at] }
    # 日記
    @day_diaries = current_user.diaries.includes(:diary_template).where(date: @date).order(:created_at)
  end

  private

  def parse_date(str)
    Date.parse(str) if str.present?
  rescue Date::Error
    nil
  end

  def parse_month(str)
    Date.strptime(str, "%Y-%m") if str.present?
  rescue Date::Error
    nil
  end
end
