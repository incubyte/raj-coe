# frozen_string_literal: true

class TasksController < ApplicationController
  def index
    tasks = params[:overdue] == "true" ? Task.overdue : Task.all

    render json: tasks, status: :ok
  end

  def create
    task = Task.new(task_params)

    if task.save
      render json: task, status: :created
    else
      render json: { errors: task.errors.full_messages }, status: :unprocessable_content
    end
  end

  def update
    task = Task.find(params[:id])

    updater = TaskUpdater.new(task, email_client: EmailClient.new)

    if updater.call(task_params)
      render json: task, status: :ok
    else
      render json: { errors: task.errors.full_messages }, status: :unprocessable_content
    end
  end

  private

  def task_params
    params.expect(task: [ :title, :description, :status, :priority, :assigned_to, :due_date ])
  end
end
