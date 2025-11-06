# frozen_string_literal: true

module Api
  module V1
    class BillsController < Api::V1::ApplicationController
      before_action :authenticate_api_v1_user!

      def index
        bills = current_api_v1_user.bills.includes(:bill_items)
        render json: BillSerializer.new(bills, include: [:bill_items]).serializable_hash.as_json, status: :ok
      end

      def show
        bill = current_api_v1_user.bills.find(params[:id])
        render json: BillSerializer.new(bill).serializable_hash.as_json, status: :ok
      end

      def create
        file = params[:file]

        return render json: { error: 'File is required' }, status: :bad_request if file.blank?
        return render json: { error: 'Invalid file format. Only .zip files accepted.' }, status: :unprocessable_entity unless valid_zip?(file)

        CreateBillFromZipJob.perform_async(current_api_v1_user.id, 'example/zip_path.zip')

        render json: { success: true, user: current_api_v1_user, file: file.original_filename, content_type: file.content_type }, status: :created
      end

      private

      def valid_zip?(file)
        allowed_content_types = ['application/zip', 'application/x-zip-compressed', 'multipart/x-zip']

        ext_allowed = File.extname(file.original_filename).downcase == '.zip'
        content_type_allowed = allowed_content_types.include?(file.content_type)

        ext_allowed && content_type_allowed
      end
    end
  end
end
