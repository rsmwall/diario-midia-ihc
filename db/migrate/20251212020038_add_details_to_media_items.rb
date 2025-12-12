class AddDetailsToMediaItems < ActiveRecord::Migration[8.0]
  def change
    add_column :media_items, :overview, :text
    add_column :media_items, :release_date, :string
    add_column :media_items, :backdrop_url, :string
  end
end
