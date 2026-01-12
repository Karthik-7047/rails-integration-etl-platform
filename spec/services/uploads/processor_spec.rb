require "rails_helper"

RSpec.describe Uploads::Processor do
  let(:upload) { Upload.create!(status: "pending") }

  before do
    upload.csv_file.attach(
      io: File.open(Rails.root.join("spec/fixtures/files/sample.csv")),
      filename: "sample.csv",
      content_type: "text/csv"
    )
  end

  it "processes an upload and persists records" do
    expect(Record.count).to eq(0)
    expect(upload.status).to eq("pending")

    Uploads::Processor.new(upload).call

    upload.reload

    expect(upload.status).to eq("completed")
    expect(Record.count).to eq(3)
    expect(upload.records.count).to eq(3)
  end

  it "does not allow re-processing of completed uploads" do
    Uploads::Processor.new(upload).call
    upload.reload

    expect {
      Uploads::Processor.new(upload).call
    }.to raise_error(RuntimeError, /cannot be processed/)
  end
end
