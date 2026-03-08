class Order < ApplicationRecord
	has_many :tracking_events, dependent: :destroy
end
