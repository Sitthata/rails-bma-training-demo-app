class CreateSubjects < ActiveRecord::Migration[8.0]
  def change
    create_table :subjects do |t|
      t.string :name
      t.string :code
      t.integer :hours
      t.decimal :credits
      t.references :course, null: false, foreign_key: true

      t.timestamps
    end
  end
end
