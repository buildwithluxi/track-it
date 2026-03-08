require "administrate/base_dashboard"

class OrderDashboard < Administrate::BaseDashboard
  ATTRIBUTE_TYPES = {
    id: Field::Number,
    customer_name: Field::String,
    order_number: Field::String,
    tracking_number: Field::String,
    vessel: Field::BelongsTo,
    tracking_events: Field::HasMany,
    created_at: Field::DateTime,
    updated_at: Field::DateTime,
  }.freeze

  COLLECTION_ATTRIBUTES = %i[
    id
    customer_name
    order_number
    tracking_number
    vessel
  ].freeze

  SHOW_PAGE_ATTRIBUTES = %i[
    id
    customer_name
    order_number
    tracking_number
    vessel
    tracking_events
    created_at
    updated_at
  ].freeze

  FORM_ATTRIBUTES = %i[
    customer_name
    order_number
    tracking_number
    vessel
  ].freeze

  COLLECTION_FILTERS = {}.freeze
end
