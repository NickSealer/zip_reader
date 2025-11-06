# frozen_string_literal: true

module Api
  module V1
    class UsersController < Api::V1::ApplicationController
      before_action :authenticate_api_v1_user!

      def profile
        render json: UserSerializer.new(current_api_v1_user).serializable_hash.as_json, status: :ok
      end
    end
  end
end
