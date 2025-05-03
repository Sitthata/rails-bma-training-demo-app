class CreateFieldOfStudies < ActiveRecord::Migration[8.0]
  def change
    create_table :field_of_studies do |t|
      t.string :name_th
      t.string :name_en

      t.timestamps
    end
  end
end
