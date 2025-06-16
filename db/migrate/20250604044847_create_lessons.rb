class CreateLessons < ActiveRecord::Migration[8.0]
  def change
    create_table :lessons do |t|
      t.integer :course_id
      t.string :title
      t.text :content
      t.string :video_url
      t.integer :order

      t.timestamps
    end
  end
end
