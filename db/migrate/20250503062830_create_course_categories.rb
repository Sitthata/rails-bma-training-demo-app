class CreateCourseCategories < ActiveRecord::Migration[8.0]
  def change
    create_table :course_categories do |t|
      t.string :name_th
      t.string :name_en

      t.timestamps
    end
  end
end
