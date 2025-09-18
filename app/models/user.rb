class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable, :confirmable

  enum role: { reader: 0, journalist: 1, admin: 2 }
  validates :name, :role, presence: true

  has_many :news, dependent: :destroy
  def role=(value)
    super
  rescue ArgumentError
    self[:role] = nil
    errors.add(:role, 'is not a valid role')
  end
end
