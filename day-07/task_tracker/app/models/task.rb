# frozen_string_literal: true

class Task < ApplicationRecord
  normalizes :assigned_to, with: ->(value) { value.presence }

  validates :title, presence: true
end
