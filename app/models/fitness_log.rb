class FitnessLog < ApplicationRecord
  belongs_to :user

  WORKOUT_TYPES = ['Running', 'Cycling', 'Swimming', 'Weights', 'HIIT', 'Yoga', 'Walking', 'Other'].freeze

  validates :logged_date, presence: true

  scope :recent, -> { order(logged_date: :desc) }
  scope :for_date, ->(date) { where(logged_date: date) }
  scope :this_week, -> { where(logged_date: Date.current.beginning_of_week..Date.current.end_of_week) }
end
