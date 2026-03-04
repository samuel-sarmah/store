module Spree
  class BrandsController < Spree::StoreController
    before_action :load_brand, only: :show

    def index
      @brands = Spree::Brand.order(:name)
      render "spree/brands/index"
    end

    def show
      return redirect_to spree.brands_path if @brand.nil?

      @products = @brand.products.active(current_currency).includes([ :images, :master ])
      render "spree/brands/show"
    end

    private

    def set_theme_view_paths
      prepend_view_path "app/views/themes/spree_store"
      super
    end

    def load_brand
      @brand = Spree::Brand.find_by(id: params[:id])
    end
  end
end
