class StudentMailer < ApplicationMailer
  def arrived
    @student = params[:student]
    @subscriber = params[:subscriber]
    @time = params[:time]

    mail to: @subscriber.email, subject: t("student_mailer.arrived.subject", name: @student.first_name)
  end

  def left
    @student = params[:student]
    @subscriber = params[:subscriber]
    @time = params[:time]

    mail to: @subscriber.email, subject: t("student_mailer.left.subject", name: @student.first_name)
  end
end
