class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_many :tweets,  dependent: :destroy
  has_one  :goal,    dependent: :destroy
  has_many :memos,   dependent: :destroy   # メモ（1日1つ）
  has_many :diaries, dependent: :destroy   # ← 追加：日記（1日1つ）
  has_many :habits, dependent: :destroy
  has_many :diary_templates, dependent: :destroy
end