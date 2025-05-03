class CourseController < ApplicationController
  def index
    @courses = @courses = Course.includes(:course_category, :field_of_study)

    if params[:category_id].present?
      @selected_category = CourseCategory.find(params[:category_id])
      @courses = @courses.by_category(params[:category_id])
    end

    if params[:field_id].present?
      @selected_field_of_study = FieldOfStudy.find(params[:field_id])
      @courses = @courses.by_field_of_study(params[:field_id])
    end

    @fields_of_study = FieldOfStudy.all
    @course_category = CourseCategory.all
  end

  def new
  end

  def create
  end

  private
  def course_params
    params.require(:course).permit(:code, :name_th, :name_en, :total_hours, :total_credits, :course_category_id, :field_of_study_id, :category_id, :field_id)
  end

  def set_course
    @course = Course.find(params[:id])
  end
end
