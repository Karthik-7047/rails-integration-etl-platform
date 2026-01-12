module Uploads
  class Processor
    def initialize(upload)
      @upload = upload
    end

    def call
      ensure_processable!

      @upload.update!(status: "processing")

      parsed_rows = Csv::Parser.new(@upload).call

      transformed_rows = parsed_rows.map do |row|
        Transformers::RowTransformer.new(row).call
      end

      Records::Persister.new(@upload, transformed_rows).call

      @upload.update!(status: "completed")

      transformed_rows
    rescue StandardError => e
      # Only mark failed if we had already started processing
      if @upload.status == "processing"
        @upload.update!(status: "failed")
      end

      raise e
    end

    private

    def ensure_processable!
      return if @upload.status == "pending"

      raise "Upload cannot be processed from status: #{@upload.status}"
    end
  end
end
