class Expense < ApplicationRecord
  MAX_PER_USER = 500

  belongs_to :user

  validates :title, presence: true, length: { maximum: 100 }
  validates :date, presence: true
  validates :amount, numericality: { greater_than: 0, less_than: 1_000_000 }
  validate :user_has_room, on: :create

  # Rails writes decimals as text, but the charts need a number
  def as_json(options = nil)
    super.merge('amount' => amount.to_f)
  end

  private

  def user_has_room
    return unless user && user.expenses.where.not(id: nil).count >= MAX_PER_USER

    errors.add(:base, "This demo keeps up to #{MAX_PER_USER} expenses for each user.")
  end
end
