# frozen_string_literal: true

class FakeEmailClient
  attr_reader :deliveries

  def initialize
    @deliveries = []
  end

  def deliver(to:, task:)
    deliveries << { to: to, task: task }
  end
end
