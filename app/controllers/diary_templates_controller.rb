class DiaryTemplatesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_template, only: [:edit, :update, :destroy]

  def new
    @template = current_user.diary_templates.new
  end

  def create
    @template = current_user.diary_templates.new(template_params)
    if @template.save
      redirect_to new_diary_path(template_id: @template.id),
                  notice: "「#{@template.name}」を作りました！さっそく書いてみましょう"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @template.update(template_params)
      redirect_to diaries_path, notice: "「#{@template.name}」を更新しました"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @template.destroy
    redirect_to diaries_path, notice: "形式を削除しました（書いた日記は残っています）"
  end

  private

  def set_template
    @template = current_user.diary_templates.find(params[:id])
  end

  def template_params
    params.require(:diary_template).permit(:name, :item_names)
  end
end
