module Uploads
  class Processor
    def initialize(upload)
      @upload = upload
    end

    def call
      # STEP 1: Parse CSV (raw data)
      parsed_rows = Csv::Parser.new(@upload).call

      # STEP 2: Transform each row (clean & typed data)
      transformed_rows = parsed_rows.map do |row|
        Transformers::RowTransformer.new(row).call
      end

      # STEP 3: Persist transformed data
      Records::Persister.new(@upload, transformed_rows).call

      # STEP 4: Return transformed rows
      transformed_rows
    end
  end
end
