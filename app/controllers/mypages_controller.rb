
class MypagesController < ApplicationController
  before_action :authenticate_user!   # ログインしていない人は入れない

  def show
    @today = Date.current
    # ↓ すべて current_user から取る ＝ 自分のものしか出ない
    @todos = current_user.tweets.where(start_time: @today.all_day).order(:start_time)
    @tasks = current_user.tweets
                         .where(start_time: @today.tomorrow.beginning_of_day..(@today + 1.month).end_of_day)
                         .order(:start_time)
    @memo  = current_user.memos.find_or_initialize_by(date: @today)
    @goal  = current_user.goal || current_user.build_goal
    @plans = current_user.plans.where(starts_at: @today.all_day).order(:starts_at)
  end
end