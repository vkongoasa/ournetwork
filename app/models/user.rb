class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :trackable, :validatable

  has_many :goals, dependent: :destroy
  has_many :fitness_logs, dependent: :destroy
  has_many :food_logs, dependent: :destroy
  has_many :sleep_logs, dependent: :destroy

  def full_name
    "#{first_name} #{last_name}".strip.presence || email
  end
end
