class Article < ApplicationRecord
  belongs_to :user
  has_many :notifications, as: :notifiable, dependent: :destroy

  validates :title, presence: true, length: { minimum: 5, maximum: 200 }
  validates :content, presence: true, length: { minimum: 10 }
  validates :user_id, presence: true

  after_create :notify_admins_new_article

  private

  def notify_admins_new_article
    admins = User.where(admin: true)
    admins.each do |admin|
      admin.notifications.create(
        notifiable: self,
        message: "Nouvel article: \"#{title}\" par @#{user.username}"
      )
      NotificationMailer.new_article(admin, self).deliver_later
    end
  end
end
