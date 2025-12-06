class CreateTravels < ActiveRecord::Migration[7.2]
  def change
    create_table :travels do |t|
      t.string :place
      t.string :image
      t.integer :user_id
      t.text :content

      t.timestamps
    end
  end
end
