module Uploads
  class Processor
    def initialize(upload)
      @upload = upload
    end

    def call
      Csv::Parser.new(@upload).call
    end
  end
end
