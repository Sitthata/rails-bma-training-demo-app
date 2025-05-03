class CourseController < ApplicationController
  def index
    @courses = Course.all
  end

  def new
  end

  def create
  end

  private
  def course_params
    params.require(:course).permit(:code, :name_th, :name_en, :total_hours, :total_credits, :course_category_id, :field_of_study_id)
  end

  def set_course
    @course = Course.find(params[:id])
  end
end
