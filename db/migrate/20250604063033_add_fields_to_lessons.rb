class AddFieldsToLessons < ActiveRecord::Migration[8.0]
  def change
    add_column :lessons, :description, :text
    add_column :lessons, :duration, :integer
    add_column :lessons, :thumbnail_url, :string
  end
end
