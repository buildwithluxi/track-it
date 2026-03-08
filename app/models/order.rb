class Order < ApplicationRecord
  belongs_to :vessel, optional: true
  has_many :tracking_events, dependent: :destroy
end
