class Bookmark < ApplicationRecord
  belongs_to :user
  belongs_to :news
  validates :user_id, uniqueness: { scope: :news_id }
end
