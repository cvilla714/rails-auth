class ApplicationController < ActionController::API
  include ActionController::Cookies

  before_action :set_current_user

  private

  def set_current_user
    @current_user = User.find_by(id: session[:user_id]) if session[:user_id]
  end

  def require_user
    render json: { errors: ['Please log in first.'] }, status: :unauthorized unless @current_user
  end

  def sign_in(user)
    reset_session
    session[:user_id] = user.id
  end

  def render_errors(record)
    render json: { errors: record.errors.full_messages }, status: :unprocessable_content
  end
end
