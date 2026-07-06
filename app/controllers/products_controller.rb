class ProductsController < ApplicationController
  before_action :fetch_products, only: [:index]
  before_action :fetch_product, except: [:index]

  def index
  end

  def show
    render json: @product
  end

  def new
  end

  def create
    return false if !params[:product][:brand_id].present?
    begin
      @product = Product.new()
      @product.name = params[:product][:name]
      @product.sku = params[:product][:sku]
      @product.price_cents = params[:product][:price_cents]
      @product.alcohol_by_volume = params[:product][:alcohol_by_volume]
      @product.stock_quantity = params[:product][:stock_quantity]
      @product.brand_id =params[:product][:brand_id]
      unless @product.save!
        render json: StandardError {|e| e.messages}
      end
    rescue
      render json: :unprocessable_entity, status: 400
    end
  end

  def edit
  end

  def update
  end

  def destroy
  end

  private

  def fetch_products
    @products = Product.all
  end

  def fetch_roduct
    @product = Product.find_by(id: params[:id])
  end
end
