class CreateTrackingEvents < ActiveRecord::Migration[8.0]
  def change
    create_table :tracking_events do |t|
      t.references :order, null: false, foreign_key: true
      t.string :status
      t.string :location
      t.string :remarks

      t.timestamps
    end
  end
end
