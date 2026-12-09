class GoalsController < ApplicationController
  before_action :authenticate_user!

  def update
    goal = current_user.goal || current_user.build_goal
    if goal.update(goal_params)
      redirect_back fallback_location: tweets_path, notice: "目標を保存しました"
    else
      redirect_back fallback_location: tweets_path, alert: "保存できませんでした"
    end
  end

  private

  def goal_params
    params.require(:goal).permit(:week, :month, :year)
  end
end