class ApplicationController < ActionController::API
  rescue_from ActiveRecord::RecordNotFound, with: :record_not_found
  rescue_from ActionController::ParameterMissing, with: :parameter_missing

  private

  def record_not_found(error)
    render json: { errors: [ "#{error.model || 'Record'} not found" ] }, status: :not_found
  end

  def parameter_missing(error)
    render json: { errors: [ "Missing parameter: #{error.param}" ] }, status: :bad_request
  end
end
