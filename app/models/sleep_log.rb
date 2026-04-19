class SleepLog < ApplicationRecord
  belongs_to :user

  validates :logged_date, presence: true
  validates :quality, numericality: { only_integer: true, greater_than_or_equal_to: 1, less_than_or_equal_to: 5 }, allow_blank: true

  scope :recent, -> { order(logged_date: :desc) }
  scope :for_date, ->(date) { where(logged_date: date) }
  scope :this_week, -> { where(logged_date: Date.current.beginning_of_week..Date.current.end_of_week) }

  def quality_label
    { 1 => 'Poor', 2 => 'Fair', 3 => 'Good', 4 => 'Very Good', 5 => 'Excellent' }[quality]
  end
end
