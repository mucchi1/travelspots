class AddDetailsToTravels < ActiveRecord::Migration[7.2]
  def change
    add_column :travels, :lat, :float
    add_column :travels, :lng, :float
  end
end
