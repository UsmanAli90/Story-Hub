class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable, :confirmable

  enum :role, { reader: 0, journalist: 1, admin: 2 }

  validates :name, :role, presence: true

  has_many :news, dependent: :destroy
  has_many :comments, dependent: :destroy
  has_many :likes, dependent: :destroy
  has_many :liked_news, through: :likes, source: :news
  has_many :bookmarks, dependent: :destroy
  has_many :saved_news, through: :bookmarks, source: :news
  has_many :following_relationships, foreign_key: :follower_id, class_name: 'Follow', dependent: :destroy
  has_many :following, through: :following_relationships, source: :followed
  has_many :follower_relationships, foreign_key: :followed_id, class_name: 'Follow', dependent: :destroy
  has_many :followers, through: :follower_relationships, source: :follower

  def email_notifications_enabled?
    email_notifications
  end

  def role=(value)
    super
  rescue ArgumentError
    self[:role] = nil
    errors.add(:role, 'is not a valid role')
  end
end
