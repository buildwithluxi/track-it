json.extract! order, :id, :order_number, :tracking_number, :customer_name, :created_at, :updated_at
json.url order_url(order, format: :json)
