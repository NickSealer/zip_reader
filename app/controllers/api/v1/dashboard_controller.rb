# frozen_string_literal: true

module Api
  module V1
    class DashboardController < Api::V1::ApplicationController
      before_action :authenticate_api_v1_user!

      def dashboard
        render json: { bills: 100, total: 352.258, saved_taxes: 52.400, withholding_tax: 32.500 }, status: :ok
      end
    end
  end
end
