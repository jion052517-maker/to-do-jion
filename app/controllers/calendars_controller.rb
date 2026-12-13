class CalendarsController < ApplicationController
  def show
    @date = params[:date].present? ? Date.parse(params[:date]) : Date.current
    @calendar_tweets = current_user.tweets.where.not(start_time: nil)
    @day_tweets = current_user.tweets.where(start_time: @date.all_day).order(:start_time)
  end
end