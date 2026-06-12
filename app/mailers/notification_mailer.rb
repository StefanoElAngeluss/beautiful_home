class NotificationMailer < ApplicationMailer
  def new_user(admin, user)
    @admin = admin
    @user = user
    mail(to: @admin.email, subject: "Nouvel utilisateur inscrit: @#{user.username}")
  end

  def new_article(admin, article)
    @admin = admin
    @article = article
    mail(to: @admin.email, subject: "Nouvel article: #{article.title}")
  end
end
