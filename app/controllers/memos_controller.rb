class MemosController < ApplicationController
  def create
    current_user.memos.create(memo_params)
    redirect_to user_root_path, notice: "メモを保存しました"
  end

  def update
    current_user.memos.find(params[:id]).update(memo_params)
    redirect_to user_root_path, notice: "メモを保存しました"
  end

  private

  def memo_params
    params.require(:memo).permit(:date, :body)
  end
end