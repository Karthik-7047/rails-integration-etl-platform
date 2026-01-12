module Uploads
  class Processor
    def initialize(upload)
      @upload = upload
    end

    def call
      rows = Csv::Parser.new(@upload).call

      rows.map do |row|
        Transformers::RowTransformer.new(row).call
      end
    end
  end
end
