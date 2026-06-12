class Admin::NotificationsController < Admin::BaseController
  before_action :set_notification, only: [:mark_as_read]

  def mark_as_read
    @notification.update(read: true)
    redirect_back fallback_location: admin_dashboard_path, notice: "Notification marquée comme lue"
  end

  private

  def set_notification
    @notification = Notification.find(params[:id])
    authorize_notification!
  end

  def authorize_notification!
    redirect_to admin_dashboard_path unless @notification.user == current_user
  end
end