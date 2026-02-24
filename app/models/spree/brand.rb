module Spree
  class Brand < Spree::Base
    # Validations
    validates :name, presence: true
  end
end
