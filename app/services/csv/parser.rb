require "csv"

module Csv
  class Parser
    def initialize(upload)
      @upload = upload
    end

    def call
      raise "No CSV file attached" unless @upload.csv_file.attached?

      csv_text = @upload.csv_file.download
      CSV.parse(csv_text, headers: true).map(&:to_h)
    end
  end
end
