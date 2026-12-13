class DiariesController < ApplicationController
  before_action :set_diary, only: [:show, :edit, :update]

  def index
    @diaries = current_user.diaries.order(date: :desc)
  end

  def new
    # 今日の日記がもうあれば編集へ、なければ新しく書く
    today = current_user.diaries.find_by(date: Date.current)
    return redirect_to edit_diary_path(today) if today
    @diary = current_user.diaries.new(date: Date.current)
  end

  def create
    @diary = current_user.diaries.new(diary_params)
    if @diary.save
      redirect_to diaries_path, notice: "日記を保存しました！"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def show
  end

  def edit
  end

  def update
    if @diary.update(diary_params)
      redirect_to diaries_path, notice: "日記を更新しました！"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  private

  def set_diary
    @diary = current_user.diaries.find(params[:id])   # 自分の日記だけ
  end

  def diary_params
    params.require(:diary).permit(:date, :title, :body, :good, :bad, :improve, :learned, :tomorrow)
  end
end