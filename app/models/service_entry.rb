class ServiceEntry < ApplicationRecord
  has_one_attached :image


  validates :name, presence: true
  validates :url,
  presence: true,
  format: {
    with: URI::DEFAULT_PARSER.make_regexp(%w[http https])
  }
  validates :description, presence: true
end
