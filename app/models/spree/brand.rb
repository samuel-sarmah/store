module Spree
  class Brand < Spree::Base
    has_one_attached :logo
    validates :name, presence: true
    has_rich_text :description
  end
end
