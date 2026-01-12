class Upload < ApplicationRecord
    has_many :records, dependent: :destroy
    has_one_attached :csv_file
end
