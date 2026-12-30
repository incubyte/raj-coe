# frozen_string_literal: true

class EmailClient
  def deliver(to:, task:)
    Rails.logger.info(
      "Task ##{task.id} assigned to #{to}"
    )
  end
end
