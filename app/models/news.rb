class News < ApplicationRecord
  belongs_to :user
  belongs_to :category, optional: true
  has_one_attached :image
  has_many :likes, dependent: :destroy
  has_many :liked_users, through: :likes, source: :user
  has_many :comments, dependent: :destroy
  has_many :bookmarks, dependent: :destroy
  has_many :saved_by, through: :bookmarks, source: :user

  enum status: {
    draft: 0,
    submitted: 1,
    approved: 2,
    rejected: 3
  }

  validates :title, :body, presence: true
end
