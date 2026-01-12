class UploadsController < ApplicationController
     def create
    upload = Upload.create!(status: "pending")

    render json: {
      id: upload.id,
      status: upload.status
    }, status: :created
  end
end
