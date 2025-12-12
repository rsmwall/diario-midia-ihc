class CreateMediaItems < ActiveRecord::Migration[8.0]
  def change
    create_table :media_items do |t|
      t.string :title
      t.string :media_type
      t.string :status
      t.integer :rating
      t.text :notes
      t.integer :user_id
      t.string :poster_url

      t.timestamps
    end
  end
end
