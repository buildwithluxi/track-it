class CreateVessels < ActiveRecord::Migration[8.0]
  def change
    create_table :vessels do |t|
      t.string :name
      t.string :vessel_number
      t.string :origin_port
      t.string :destination_port
      t.datetime :eta
      t.datetime :actual_arrival
      t.string :status

      t.timestamps
    end
  end
end
