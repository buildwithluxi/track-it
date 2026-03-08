class TrackingController < ApplicationController
  def index
    if params[:tracking_number].present?
      redirect_to "/track/#{params[:tracking_number]}"
    end
  end

  def show
    @order = Order.find_by(tracking_number: params[:tracking_number])

    unless @order
      redirect_to "/track", alert: "No shipment found for tracking number \"#{params[:tracking_number]}\". Please check and try again."
    end
  end
end
