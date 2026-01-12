class UploadsController < ApplicationController
     def create
    upload = Upload.create!(status: "pending")
    if params[:csv_file].present?
      upload.csv_file.attach(params[:csv_file])
    end

    render json: {
      id: upload.id,
      status: upload.status,
      file_attached: upload.csv_file.attached?
    }, status: :created
  end
end
