class AddBodyToTravels < ActiveRecord::Migration[7.2]
  def change
    add_column :travels, :body, :string
  end
end
