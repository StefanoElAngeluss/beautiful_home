class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  has_many :articles, dependent: :destroy
  has_many :notifications, dependent: :destroy

  validates :username, presence: true, uniqueness: true, length: { minimum: 3, maximum: 30 }
  validates :email, presence: true, uniqueness: true

  after_create :notify_admins_new_user

  def self.find_for_database_authentication(warden_conditions)
    conditions = warden_conditions.dup
    if (login = conditions.delete(:email)).present?
      where(conditions.to_h).where(["lower(email) = :value OR lower(username) = :value", { value: login.downcase }]).first
    elsif conditions.has_key?(:username)
      where(conditions.to_h).first
    end
  end

  private

  def notify_admins_new_user
    return if admin?

    admins = User.where(admin: true)
    admins.each do |admin|
      admin.notifications.create(
        notifiable: self,
        message: "Nouvel utilisateur: @#{username}"
      )
      NotificationMailer.new_user(admin, self).deliver_later
    end
  end
end
