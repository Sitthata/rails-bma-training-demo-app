class Course < ApplicationRecord
  belongs_to :course_category
  belongs_to :field_of_study

  has_many :subjects

  scope :by_category, ->(category_id) { where(course_category_id: category_id) }
  scope :by_field_of_study, ->(field_of_study_id) { where(field_of_study_id: field_of_study_id) }
end
