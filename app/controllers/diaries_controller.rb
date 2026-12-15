class DiariesController < ApplicationController
  include HabitTracker
  before_action :set_diary, only: [:show, :edit, :update]
  before_action :load_past_diaries, only: [:index, :new, :edit, :create, :update]

  def index
    @templates = current_user.diary_templates.order(:created_at)
    load_habit_tracker   # ページの下に貼る「毎日やること」
  end

  def new
    if params[:template_id].present?
      # 自分で作った形式で書く
      template = current_user.diary_templates.find(params[:template_id])
      today = current_user.diaries.find_by(date: Date.current, kind: Diary::CUSTOM, diary_template: template)
      return redirect_to edit_diary_path(today) if today

      @diary = current_user.diaries.new(date: Date.current, kind: Diary::CUSTOM, diary_template: template)
    else
      # 最初からある形式で書く（指定がなければ基本の日記）
      kind = Diary::KINDS.key?(params[:kind]) ? params[:kind] : "basic"
      today = current_user.diaries.find_by(date: Date.current, kind: kind)
      return redirect_to edit_diary_path(today) if today

      @diary = current_user.diaries.new(date: Date.current, kind: kind)
    end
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

  # ページの一番下に出す「これまでの日記」
  def load_past_diaries
    @diaries = current_user.diaries.order(date: :desc, created_at: :desc).limit(30)
  end

  def set_diary
    @diary = current_user.diaries.find(params[:id])   # 自分の日記だけ
  end

  def diary_params
    params.require(:diary).permit(:date, :kind, :diary_template_id, :title, :body,
                                  :good, :bad, :improve, :learned, :tomorrow,
                                  :thanks1, :thanks2, :thanks3,
                                  answers: {})
  end
end
