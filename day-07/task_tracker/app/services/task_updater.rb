# frozen_string_literal: true

class TaskUpdater
  def initialize(task, email_client:)
    @task = task
    @email_client = email_client
  end

  def call(attributes)
    attributes = attributes.to_h.symbolize_keys
    assigned_to = attributes.delete(:assigned_to)

    return false unless @task.update(attributes)

    if assigned_to.present?
      TaskAssignment.new(
        @task,
        email_client: @email_client
      ).call(assigned_to: assigned_to)
    end

    true
  end
end
