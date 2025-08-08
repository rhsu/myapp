# app/controllers/uploads_controller.rb
require "csv"

class UploadsController < ApplicationController

  skip_before_action :verify_authenticity_token

  def create
    if params[:file].blank?
      render json: { error: "No file uploaded" }, status: :unprocessable_entity
      return
    end

    csv_file = params[:file]

    begin
      binding.break
      CSV.foreach(csv_file.path, headers: true) do |row|
        # Example: print each row to logs
        Rails.logger.info(row.to_h)
      end

      render json: { message: "CSV uploaded and processed successfully" }, status: :ok
    rescue CSV::MalformedCSVError => e
      render json: { error: "Invalid CSV format: #{e.message}" }, status: :unprocessable_entity
    end
  end
end
