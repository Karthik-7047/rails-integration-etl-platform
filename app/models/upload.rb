class Upload < ApplicationRecord
    has_many :records, dependent: :destroy
end
