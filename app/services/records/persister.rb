module Records
  class Persister
    def initialize(upload, rows)
      @upload = upload
      @rows = rows
    end

    def call
      @rows.each do |row|
        @upload.records.create!(data: row)
      end
    end
  end
end
