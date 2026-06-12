class Admin::BaseController < ApplicationController
  before_action :authenticate_user!
  before_action :admin_only

  private

  def admin_only
    redirect_to articles_path, alert: "Accès refusé" unless current_user.admin?
  end
end