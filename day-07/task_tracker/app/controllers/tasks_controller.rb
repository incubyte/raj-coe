# frozen_string_literal: true

class TasksController < ApplicationController
  rescue_from ActiveRecord::RecordNotFound, with: :record_not_found

  def index
    render json: Task.all, status: :ok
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

    if task.update(task_params.except(:assigned_to))
      if task_params[:assigned_to].present?
        TaskAssignment.new(task, email_client: EmailClient.new).call(
          assigned_to: task_params[:assigned_to]
        )
      end

      render json: task, status: :ok
    else
      render json: { errors: task.errors.full_messages }, status: :unprocessable_content
    end
  end

  private

  def task_params
    params.require(:task).permit(:title, :description, :assigned_to)
  end

  def record_not_found
    render json: { errors: [ "Task not found" ] }, status: :not_found
  end
end
