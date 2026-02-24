module Spree
  class Brand < Spree::Base
    # Validations
    validates :name, presence: true
    has_rich_text :description
  end
end
