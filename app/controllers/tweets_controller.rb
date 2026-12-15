class TweetsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_tweet, only: [:show, :edit, :update, :destroy, :toggle]

  # ホーム（自分だけのマイページ）
  def index
    @today = Date.current

    # 今日のToDo：日付なし ＋ 今日の日付のもの（終わっていない → ★が多い → 古い順）
    @todos = current_user.tweets
                         .where(start_time: nil)
                         .or(current_user.tweets.where(start_time: @today.all_day))
                         .order(done: :asc, overall: :desc, created_at: :asc)

    # タスク：明日〜1か月先までの日付のもの
    @tasks = current_user.tweets
                         .where(start_time: @today.tomorrow.beginning_of_day..(@today + 1.month).end_of_day)
                         .order(:start_time)

    @goal = current_user.goal || current_user.build_goal
    @memo = current_user.memos.find_or_initialize_by(date: @today)

    # 毎日やること（今月の分）と、今日チェックしたもの
    @habits = current_user.habits.where(month: @today.beginning_of_month).order(:created_at)
    @done_habit_ids = HabitCheck.where(habit_id: @habits.ids, date: @today).pluck(:habit_id)

    # カレンダーをカレンダーページに引っ越すまでは残しておく
    @calendar_tweets = current_user.tweets.where.not(start_time: nil)
  end

  def new
    @tweet = Tweet.new(start_time: params[:start_time])
  end

  def create
    @tweet = current_user.tweets.build(tweet_params)

    # カレンダーの「予定」：日付と時刻を組み合わせて予定日時にする
    if params[:plan_date].present? && params[:plan_time].present?
      @tweet.start_time = Time.zone.parse("#{params[:plan_date]} #{params[:plan_time]}")
    end

    if @tweet.save
      redirect_back fallback_location: user_root_path, notice: "追加しました！"   # 追加したページに戻る
    else
      render :new, status: :unprocessable_entity
    end
  end

  def show
  end

  def edit
  end

  def update
    if @tweet.update(tweet_params)
      redirect_to user_root_path, notice: "更新しました！"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @tweet.destroy
    redirect_to user_root_path, notice: "削除しました！"
  end

  # ToDoのチェック（終わった⇔まだ）
  def toggle
    @tweet.update(done: !@tweet.done)
    redirect_back fallback_location: user_root_path   # チェックしたページ（ホーム／カレンダー）に戻る
  end

  private

  def set_tweet
    @tweet = current_user.tweets.find(params[:id])
  end

  def tweet_params
    params.require(:tweet).permit(:goal, :date, :time, :memo, :start_time, :overall)
  end
end
