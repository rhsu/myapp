class InternetUsagesController < ApplicationController

  skip_before_action :verify_authenticity_token

  def index
    binding.break
    internet_usages = InternetUsage.all

    # filter by year
    if params[:year].present?
        internet_usages = internet_usages.where(year: params[:year])
    end

    # filter by region
    if params[:region].present?
        internet_usages = internet_usages.where(region: params[:region])
    end

    render json: internet_usages
  end

  def create
    internet_usage = InternetUsage.create!(
      year: params[:year],
      region: params[:region],
      percentage: params[:percentage],
      source: params[:source],
    )

    render json: internet_usage
  end

  def update
    internet_usage = InternetUsage.find(params[:id])

    # internet_usage.update!(params)

    internet_usage.year = params[:year] if params[:year].present?
    internet_usage.region = params[:region] if params[:region].present?
    internet_usage.percentage = params[:percentage] if params[:percentage].present?
    internet_usage.source = params[:source] if params[:source].present?

    internet_usage.save!

    render json: internet_usage
  end

  private

  def internet_usage_params
    
  end

end