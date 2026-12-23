# frozen_string_literal: true

class TaskUpdater
  def initialize(task, email_client:)
    @task = task
    @email_client = email_client
  end

  def call(attributes)
    return false unless @task.update(attributes)

    notify_assignee if newly_assigned?

    true
  end

  private

  def newly_assigned?
    @task.saved_change_to_assigned_to? && @task.assigned_to.present?
  end

  def notify_assignee
    @email_client.deliver(to: @task.assigned_to, task: @task)
  rescue StandardError => e
    Rails.logger.error("Failed to notify #{@task.assigned_to} for task ##{@task.id}: #{e.message}")
  end
end
