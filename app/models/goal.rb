class Goal < ApplicationRecord
  belongs_to :user

  CATEGORIES = %w[fitness food sleep].freeze
  PERIODS    = %w[daily weekly monthly].freeze

  validates :category, inclusion: { in: CATEGORIES }
  validates :title, presence: true
  validates :period, inclusion: { in: PERIODS }

  scope :active, -> { where(active: true) }
  scope :by_category, ->(cat) { where(category: cat) }
end
