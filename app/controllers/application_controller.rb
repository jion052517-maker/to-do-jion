class ApplicationController < ActionController::Base
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes

  before_action :authenticate_user!, unless: :devise_controller?          # ← 追加：全ページをログイン必須に
  before_action :configure_permitted_parameters, if: :devise_controller?

  protected

  def configure_permitted_parameters
    # 新規登録時にnameを許可する
    devise_parameter_sanitizer.permit(:sign_up, keys: [:name])

    # アカウント編集時にnameとprofileを許可する
    devise_parameter_sanitizer.permit(:account_update, keys: [:name, :profile])
  end
end