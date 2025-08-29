class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable, :confirmable

  enum role: { reader: 0, journalist: 1, admin: 2 }
  validates :name, presence: true
  validates :role, presence: true

  has_many :news, dependent: :destroy
end
