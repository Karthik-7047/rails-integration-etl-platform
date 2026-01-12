module Transformers
  class RowTransformer
    def initialize(row)
      @row = row
    end

    def call
      {
        customer_id: @row["customer_id"].to_i,
        customer_name: @row["customer_name"].strip,
        amount: @row["amount"].to_f,
        currency: normalize_currency(@row["currency"])
      }
    end

    private

    def normalize_currency(value)
      value.to_s.strip.upcase
    end
  end
end
