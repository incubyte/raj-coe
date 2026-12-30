class ApplicationController < ActionController::API
  rescue_from ActiveRecord::RecordNotFound, with: :record_not_found
  rescue_from ActionController::ParameterMissing, with: :parameter_missing

  private

  def record_not_found(error)
    render_errors([ "#{error.model || 'Record'} not found" ], status: :not_found)
  end

  def parameter_missing(error)
    render_errors([ "Missing parameter: #{error.param}" ], status: :bad_request)
  end

  def render_errors(messages, status:)
    render json: { errors: messages }, status: status
  end
end
