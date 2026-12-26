class SessionsController < ApplicationController
  def create
    user = User.authenticate_by(params.expect(user: %i[email password]))

    if user
      sign_in(user)
      render json: { logged_in: true, user: user }, status: :created
    else
      render json: { errors: ['The email or password is not correct.'] }, status: :unauthorized
    end
  end

  def logged_in
    render json: @current_user ? { logged_in: true, user: @current_user } : { logged_in: false }
  end

  def logout
    reset_session
    render json: { logged_out: true }
  end
end
