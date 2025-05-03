# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

# db/seeds.rb

# Use a transaction to ensure all data is created or none is.
ActiveRecord::Base.transaction do
  puts "Seeding Database..."

  # === 1. Create Course Categories ===
  puts "Creating Course Categories..."
  categories_data = [
    { name_th: "ช่างอุตสาหกรรม", name_en: "Industrial Technician" },
    { name_th: "พาณิชยกรรม/บริหารธุรกิจ", name_en: "Commerce/Business Administration" },
    { name_th: "คหกรรม", name_en: "Home Economics" },
    { name_th: "เกษตรกรรม", name_en: "Agriculture" },
    { name_th: "ประมง", name_en: "Fisheries" },
    { name_th: "อุตสาหกรรมการท่องเที่ยว", name_en: "Tourism Industry" },
    { name_th: "อุตสาหกรรมสิ่งทอ", name_en: "Textile Industry" },
    { name_th: "เทคโนโลยีสารสนเทศและการสื่อสาร", name_en: "Information and Communication Technology" }
  ]

  categories_data.each do |cat_data|
    CourseCategory.find_or_create_by!(name_th: cat_data[:name_th]) do |category|
      category.name_en = cat_data[:name_en]
      puts "Created Category: #{category.name_th}"
    end
  end
  puts "Course Categories created/found: #{CourseCategory.count}"
  categories = CourseCategory.all # Fetch for later use

  # === 2. Create Fields of Study ===
  puts "\nCreating Fields of Study..."
  fields_data = [
    { name_th: "ช่างยนต์", name_en: "Automotive Mechanics" },
    { name_th: "ช่างไฟฟ้ากำลัง", name_en: "Electrical Power" },
    { name_th: "ช่างอิเล็กทรอนิกส์", name_en: "Electronics" },
    { name_th: "การบัญชี", name_en: "Accounting" },
    { name_th: "การตลาด", name_en: "Marketing" },
    { name_th: "คอมพิวเตอร์ธุรกิจ", name_en: "Business Computing" },
    { name_th: "อาหารและโภชนาการ", name_en: "Food and Nutrition" },
    { name_th: "ผ้าและเครื่องแต่งกาย", name_en: "Fabric and Apparel" },
    { name_th: "การโรงแรมและบริการ", name_en: "Hotel and Services" },
    { name_th: "พืชศาสตร์", name_en: "Plant Science" }
    # { name_th: "เสริมสวย", name_en: "Beautician" }, # Example if more needed
    # { name_th: "ออกแบบเว็บไซต์", name_en: "Web Design" } # Example if more needed
  ]

  fields_data.each do |field_data|
    FieldOfStudy.find_or_create_by!(name_th: field_data[:name_th]) do |field|
      field.name_en = field_data[:name_en]
      puts "Created Field of Study: #{field.name_th}"
    end
  end
  puts "Fields of Study created/found: #{FieldOfStudy.count}"
  fields_of_study = FieldOfStudy.all # Fetch for later use

  # Check if categories or fields are empty before proceeding
  if categories.empty? || fields_of_study.empty?
    puts "\nERROR: Cannot create courses without Categories and Fields of Study. Please check previous steps."
    # Reraise the error to stop the transaction if critical data is missing
    raise "Cannot seed courses: Missing Categories or Fields of Study."
  end

  puts "\nDatabase Seeding Completed Successfully!"

   # === 3. Create Courses and Subjects ===
   puts "\nCreating Courses and Subjects..."
   20.times do |i|
     course_code = "BMA-C-#{format('%03d', i + 1)}" # e.g., BMA-C-001
     selected_category = categories.sample
     selected_field = fields_of_study.sample

     # Use find_or_initialize_by + update! to make it idempotent
     course = Course.find_or_initialize_by(code: course_code)
     course_name_th = "หลักสูตร#{selected_field.name_th}เบื้องต้น รุ่นที่ #{i + 1}"
     course_name_en = "#{selected_field.name_en} Fundamentals Batch #{i + 1}" if selected_field.name_en

     # Update attributes whether it's new or found
     course.update!(
       name_th: course_name_th,
       name_en: course_name_en,
       total_hours: rand(120..300),           # Random total hours
       total_credits: rand(9.0..18.0).round(1), # Random total credits
       course_category: selected_category,
       field_of_study: selected_field
       # Add other fields like assessment_criteria here later if needed
     )
     puts "Created/Updated Course: #{course.code} - #{course.name_th}"

      # Create 2 subject for each
      2.times do |j|
        subject_code = "SUBJ-#{course.code}-#{format('%02d', j + 1)}" # e.g., SUBJ-BMA-C-001-01
        subject_name = "วิชา#{selected_field.name_th} #{j == 0 ? 'ภาคทฤษฎี' : 'ภาคปฏิบัติ'}"

        subject = course.subjects.find_or_initialize_by(code: subject_code)
        subject.update!(
          name: subject_name,
          hours: rand(30...80),
          credits: rand(1.5..4.0).round(1)
        )
        puts "  - Created/Updated Subject: #{subject.code} - #{subject.name}"
      end
      puts "Total Courses created/updated: #{Course.count}"
      puts "Total Subjects created/updated: #{Subject.count}"
    end

rescue StandardError => e
  # If any error occurs, the transaction will roll back.
  puts "\nERROR seeding database: #{e.message}"
  puts e.backtrace.join("\n")
end
