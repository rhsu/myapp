# app/controllers/uploads_controller.rb
require "csv"

class DocumentsController < ApplicationController

  skip_before_action :verify_authenticity_token

  def index
    column_name = params[:column_name]
    column_value = params[:column_value]

    filenames = [ 
      Document.where("file_content -> 'content' @> ?", [ { column_name => column_value } ].to_json ).pluck(:original_filename)
    ]

    render json: { files: filenames}
  end

  def create
    if params[:file].blank?
      render json: { error: "No file uploaded" }, status: :unprocessable_entity
      return
    end

    csv_file = params[:file]

    d = Document.new
    d.original_filename = csv_file.original_filename
    d.s3_file_link = csv_file.original_filename

    d.file_content = { content: [] }

    begin
      CSV.foreach(csv_file.path, headers: true).with_index do |row, index|
        # Rails.logger.info(row.to_h)
        binding.break
        d.file_content["content"] << row.to_h.transform_keys {|k| k.strip }. transform_values { |v| v.strip }
      end

      d.save!

      render json: { message: "CSV uploaded and processed successfully" }, status: :ok
    rescue CSV::MalformedCSVError => e
      render json: { error: "Invalid CSV format: #{e.message}" }, status: :unprocessable_entity
    end
  end
end