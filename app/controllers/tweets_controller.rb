class TweetsController < ApplicationController
  before_action :authenticate_user!                                  # 全ページでログイン必須に
  before_action :set_tweet, only: [:show, :edit, :update, :destroy]  # 自分の投稿だけ取得

   # 投稿一覧（自分の投稿だけ）
  def index
    @tweets = current_user.tweets.order(created_at: :desc)
    @calendar_tweets = current_user.tweets.where.not(start_time: nil)
    @goal = current_user.goal || current_user.build_goal
  end

  # 新規投稿フォーム
  def new
    @tweet = Tweet.new(start_time: params[:start_time])
  end

  # 投稿の保存
  def create
    @tweet = current_user.tweets.build(tweet_params)

    if @tweet.save
      redirect_to @tweet, notice: "投稿しました！"
    else
      render :new, status: :unprocessable_entity
    end
  end

  # 投稿詳細
  def show
  end

  # 編集フォーム
  def edit
  end

  # 投稿の更新
  def update
    if @tweet.update(tweet_params)
      redirect_to @tweet, notice: "投稿を更新しました！"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  # 投稿の削除
  def destroy
    @tweet.destroy
    redirect_to tweets_path, notice: "投稿を削除しました！"
  end

  private

  # 他人の投稿IDを指定されても見つからない（エラーになる）
  def set_tweet
    @tweet = current_user.tweets.find(params[:id])
  end

  def tweet_params
    params.require(:tweet).permit(:goal, :date, :time, :memo, :start_time, :overall)
  end
end