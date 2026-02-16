# Preview all emails at http://localhost:3000/rails/mailers/student_mailer
class StudentMailerPreview < ActionMailer::Preview
  # Preview this email at http://localhost:3000/rails/mailers/student_mailer/arrived
  def arrived
    StudentMailer.arrived
  end

  # Preview this email at http://localhost:3000/rails/mailers/student_mailer/left
  def left
    StudentMailer.left
  end
end
