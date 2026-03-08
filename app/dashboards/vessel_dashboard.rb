require "administrate/base_dashboard"

class VesselDashboard < Administrate::BaseDashboard
  ATTRIBUTE_TYPES = {
    id: Field::Number,
    name: Field::String,
    vessel_number: Field::String,
    origin_port: Field::String,
    destination_port: Field::String,
    eta: Field::DateTime,
    actual_arrival: Field::DateTime,
    status: Field::Select.with_options(
      searchable: false,
      collection: ->(field) { Vessel::STATUSES }
    ),
    orders: Field::HasMany,
    created_at: Field::DateTime,
    updated_at: Field::DateTime,
  }.freeze

  COLLECTION_ATTRIBUTES = %i[
    name
    vessel_number
    origin_port
    destination_port
    status
    eta
  ].freeze

  SHOW_PAGE_ATTRIBUTES = %i[
    id
    name
    vessel_number
    origin_port
    destination_port
    eta
    actual_arrival
    status
    orders
    created_at
    updated_at
  ].freeze

  FORM_ATTRIBUTES = %i[
    name
    vessel_number
    origin_port
    destination_port
    eta
    actual_arrival
    status
  ].freeze

  COLLECTION_FILTERS = {}.freeze
end
