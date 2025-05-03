class CreateCourses < ActiveRecord::Migration[8.0]
  def change
    create_table :courses do |t|
      t.string :code
      t.string :name_th
      t.string :name_en
      t.integer :total_hours
      t.decimal :total_credits
      t.references :course_category, null: false, foreign_key: true
      t.references :field_of_study, null: false, foreign_key: true

      t.timestamps
    end
  end
end
