module Spree
  module Admin
    # Inherit from the Spree::StoreController
    class BrandsController < StoreController
      before_action :load_brand, only: [ :show ]

      def index
        @brands = Spree::Brand.order(:name)
      end

      def show
        @products = @brand.products.active(current_currency).includes(storefront_products_includes)
      end

      private

      def load_brand
        @brand = Spree::Brand.find(params[:id])
      end

      # Override to set page title for SEO
      def accurate_title
        if @brand
          @brand.name
        else
          Spree.t(:brands)
        end
      end
    end
  end
end
