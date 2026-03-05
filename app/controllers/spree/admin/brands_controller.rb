module Spree
  module Admin
    class BrandsController < Spree::Admin::ResourceController
      before_action :load_brand, only: [ :show, :edit, :update, :destroy ]

      def index
        @brands = Spree::Brand.order(:name)
      end

      def show
        @products = @brand.products.active(current_currency).includes(storefront_products_includes)
      end

      def new
        @brand = Spree::Brand.new
      end

      def create
        @brand = Spree::Brand.new(brand_params)
        if @brand.save
          flash[:success] = Spree.t(:brand_created)
          redirect_to edit_admin_brand_url(@brand)
        else
          flash[:error] = @brand.errors.full_messages.join(", ")
          render :new, status: :unprocessable_entity
        end
      end

      def edit
      end

      def update
        if @brand.update(brand_params)
          flash[:success] = Spree.t(:brand_updated)
          redirect_to edit_admin_brand_url(@brand)
        else
          flash[:error] = @brand.errors.full_messages.join(", ")
          render :edit, status: :unprocessable_entity
        end
      end

      def destroy
        if @brand.destroy
          flash[:success] = Spree.t(:brand_deleted)
        else
          flash[:error] = @brand.errors.full_messages.join(", ")
        end
        redirect_to admin_brands_url
      end

      private

      def load_brand
        @brand = Spree::Brand.find(params[:id])
      end

      def brand_params
        params.require(:brand).permit(:name, :description)
      end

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
