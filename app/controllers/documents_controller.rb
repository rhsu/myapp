# app/controllers/uploads_controller.rb
require "csv"

class DocumentsController < ApplicationController

  skip_before_action :verify_authenticity_token

  def index
    column_name = params[:column_name]
    column_value = params[:column_value]

    # filenames = [ 
    #   Document.where("file_content -> 'content' @> ?", [ { column_name => column_value } ].to_json ).pluck(:original_filename)
    # ]

    filenames = 
      if column_name && column_value
        Document.search_by_column_name_and_value(column_name, column_value)
      elsif column_value
        Document.search_by_column_value(column_value)
      else
        []
      end

    render json: { files: filenames}
  end

  def show
    @document = Document.find(params[:id])

    file_content = @document.file_content["content"]

    csv_string = CSV.generate(headers: true) do |csv|

      # header
      csv << file_content.first.keys

      # rows
      file_content.each do |h|
        csv << h.values
      end
    end

    # write to a file (output.csv)
    # File.write(Rails.root.join('output.csv'), csv_string)

    send_data csv_string,
      filename: @document.original_filename,
      type: 'text/csv'
  end

  def create
    if params[:file].blank?
      render json: { error: "No file provided" }, status: :unprocessable_entity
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
        d.file_content["content"] << row.to_h.transform_keys {|k| k.strip }. transform_values { |v| v.strip }
      end

      d.save!

      render json: { message: "CSV file #{d.original_filename} uploaded and processed successfully" }, status: :ok
    rescue CSV::MalformedCSVError => e
      render json: { error: "Invalid CSV format: #{e.message}" }, status: :unprocessable_entity
    end
  end
end