module Spree
  class Brand < Spree::Base
    # We use dependent: :nullify instead of dependent: :destroy
    # When a brand is deleted, products will have their brand_id set to NULL rather than being deleted.
    has_many :products, class_name: "Spree::Product", dependent: :nullify
    has_one_attached :logo
    validates :name, presence: true
    has_rich_text :description
  end
end
