class RegistrationsController < ApplicationController
  def create
    user = User.new(user_params)

    if user.save
      sign_in(user)
      render json: { user: user }, status: :created
    else
      render_errors(user)
    end
  end

  private

  def user_params
    params.expect(user: %i[name email password password_confirmation])
  end
end
