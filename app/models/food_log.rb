class FoodLog < ApplicationRecord
  belongs_to :user

  MEAL_TYPES = %w[breakfast lunch dinner snack].freeze

  validates :logged_date, presence: true
  validates :description, presence: true
  validates :meal_type, inclusion: { in: MEAL_TYPES }, allow_blank: true

  scope :recent, -> { order(logged_date: :desc, created_at: :desc) }
  scope :for_date, ->(date) { where(logged_date: date) }
  scope :this_week, -> { where(logged_date: Date.current.beginning_of_week..Date.current.end_of_week) }

  def self.daily_calories(date)
    for_date(date).sum(:calories)
  end
end
