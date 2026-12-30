# frozen_string_literal: true

class Task < ApplicationRecord
  enum :status, { pending: "pending", in_progress: "in_progress", done: "done" }, validate: true
  enum :priority, { low: "low", medium: "medium", high: "high" }, validate: true

  scope :overdue, -> { where(due_date: ...Date.current).where.not(status: :done) }
  scope :by_priority, -> { in_order_of(:priority, %w[high medium low], filter: false).order(:id) }

  normalizes :assigned_to, with: ->(value) { value.to_s.strip.downcase.presence }

  validates :title, presence: true
  validates :assigned_to, format: { with: URI::MailTo::EMAIL_REGEXP }, allow_nil: true
  validate :due_date_is_a_real_date

  private

  def due_date_is_a_real_date
    return if due_date_before_type_cast.blank? || due_date.is_a?(Date)

    errors.add(:due_date, :invalid)
  end
end
