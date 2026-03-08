class TrackingController < ApplicationController
  def index
    if params[:tracking_number].present?
      redirect_to "/track/#{params[:tracking_number]}"
    end
  end

  def show
    @order = Order.find_by(tracking_number: params[:tracking_number])
  end
end
