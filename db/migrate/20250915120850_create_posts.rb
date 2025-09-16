class CreatePosts < ActiveRecord::Migration[8.0]
  def change
    create_table :posts do |t|
      t.string :title
      t.string :excerpt
      t.text :content
      t.string :author
      t.datetime :published_at
      t.boolean :is_published

      t.timestamps
    end
  end
end
