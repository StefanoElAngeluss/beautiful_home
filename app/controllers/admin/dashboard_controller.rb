class Admin::DashboardController < Admin::BaseController
  def index
    @users_count = User.count
    @articles_count = Article.count
    @notifications = current_user.notifications.recent.limit(10)
    @unread_count = current_user.notifications.unread.count
  end
end