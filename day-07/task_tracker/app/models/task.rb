# frozen_string_literal: true

class Task < ApplicationRecord
  enum :status, { pending: "pending", in_progress: "in_progress", done: "done" }, validate: true

  normalizes :assigned_to, with: ->(value) { value.to_s.strip.downcase.presence }

  validates :title, presence: true
  validates :assigned_to, format: { with: URI::MailTo::EMAIL_REGEXP }, allow_nil: true
end
