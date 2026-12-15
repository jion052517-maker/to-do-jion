Rails.application.routes.draw do
  devise_for :users

  # ログインしている人が「/」を開いたら → ホーム（マイページ）
  authenticated :user do
    root "tweets#index", as: :user_root
  end

  # ログインしていない人が「/」を開いたら → ログイン画面
  devise_scope :user do
    root "devise/sessions#new"
  end

  resources :tweets do
    patch :toggle, on: :member   # ToDoのチェック
  end
  resource  :goal,  only: [:update]
  resources :memos, only: [:create, :update]
  resource  :calendar, only: [:show]                                         # /calendar
  resources :diaries,  only: [:index, :new, :create, :show, :edit, :update]  # /diaries
    resources :habits, only: [:index, :create, :destroy] do
    member     { patch :toggle }
    collection { post :copy_last_month }
  end
  resources :diary_templates, only: [:new, :create, :edit, :update, :destroy]
  resources :users, only: [:show]

  get "up" => "rails/health#show", as: :rails_health_check
end