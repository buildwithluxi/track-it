class Vessel < ApplicationRecord
  has_many :orders, dependent: :nullify

  STATUSES = [
    "Scheduled",
    "Departed",
    "In Transit",
    "Arrived at Port",
    "Customs Clearance",
    "Cleared",
    "Delivered"
  ].freeze

  def display_name
    "#{name} (#{vessel_number})"
  end
end
