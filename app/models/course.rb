class Course < ApplicationRecord
  belongs_to :course_category
  belongs_to :field_of_study

  has_many :subjects
end
