module Admin
  class VesselsController < Admin::ApplicationController
    def index
      @stats = {
        total: Vessel.count,
        in_transit: Vessel.where(status: "In Transit").count,
        arrived: Vessel.where(status: ["Arrived at Port", "Customs Clearance", "Cleared", "Delivered"]).count,
        total_orders: Order.count
      }
      super
      @resources = Vessel.order(created_at: :desc)
    end
  end
end
