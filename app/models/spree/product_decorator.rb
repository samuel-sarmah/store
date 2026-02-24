module Spree
  module ProductDecorator
    # This callback runs when the module is prepended to a class.
    # The base parameter is the class being decorated(Spree::Product)
    def self.prepended(base)
      base.belongs_to :brand, class_name: "Spree::Brand", optional: true
    end

    # add custom methods here
  end
end

Spree::Product.prepend Spree::ProductDecorator
