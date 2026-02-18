class AddDescToFlats < ActiveRecord::Migration[8.1]
  def change
    add_column :flats, :desc, :text
    add_column :flats, :img, :string
  end
end
