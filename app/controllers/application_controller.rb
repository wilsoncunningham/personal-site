class ApplicationController < ActionController::Base
  protect_from_forgery with: :exception

  helper_method :admin_signed_in?

  def admin_signed_in?
    current_user&.admin? == true
  end
end
