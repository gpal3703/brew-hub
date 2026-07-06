class BrandsController < ApplicationController
  before_action :fetch_brands, only: [:index]
  before_action :fetch_brand, except: [:index]

  def index
    render json: @brands
  end

  def show
    render json: @brand
  end

  def new
    @brand = Brand.new()
    @brand.name = params[:brands][:name]

  end

  def create
    begin
      @brand = Brand.new()
      @brand.name = params[:brands][:name]
      @brand.country_of_origin = params[:brands][:country_of_origin]
      @brand.category = params[:brands][:category]
      unless @brand.save!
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

  def fetch_brands
    @brands = Brand.all
  end

  def fetch_brand
    @brand = Brand.find_by(id: params[:id])
  end
end
