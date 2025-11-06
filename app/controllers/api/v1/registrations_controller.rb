# frozen_string_literal: true

module Api
  module V1
    class RegistrationsController < DeviseTokenAuth::RegistrationsController
      private

      def account_update_params
        params.require(:user).permit(:email, :password, :password_confirmation, :current_password, :name, :last_name, :username)
      end
    end
  end
end
