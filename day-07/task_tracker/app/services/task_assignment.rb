# frozen_string_literal: true

class TaskAssignment
  def initialize(task, email_client:)
    @task = task
    @email_client = email_client
  end

  def call(assigned_to:)
    @task.update!(assigned_to: assigned_to)

    @email_client.deliver(
      to: assigned_to,
      task: @task
    )
  end
end
