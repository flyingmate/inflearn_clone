class CreateCourses < ActiveRecord::Migration[8.0]
  def change
    create_table :courses do |t|
      t.string :title
      t.text :description
      t.integer :instructor_id
      t.decimal :price
      t.string :thumbnail
      t.string :level
      t.string :category
      t.integer :duration

      t.timestamps
    end
  end
end
