class StudentsController < ApplicationController
  before_action :set_student, only: %i[ show edit update destroy time_in time_out ]
  allow_unauthenticated_access only: %i[ index show ]
  def index
    @students = Student.all
  end
  def show
  end
  def new
    @student = Student.new
  end
  def create
    @student = Student.new(student_params)
    if @student.save
      redirect_to @student
    else
      render :new, status: :unprocessable_entity
    end
  end
  def edit
  end
  def update
    if @student.update(student_params)
      redirect_to @student
    else
      render :edit, status: :unprocessable_entity
    end
  end
  def destroy
    @student.destroy
    redirect_to students_path
  end

  def time_in
    if @student.subscribers.empty?
      redirect_to @student, alert: t("students.show.no_guardians")
      return
    end

    check_in = @student.check_ins.create!(action: "arrived")
    @student.subscribers.each do |subscriber|
      StudentMailer.with(student: @student, subscriber: subscriber, time: check_in.created_at).arrived.deliver_later
    end
    redirect_to @student, notice: t("students.show.time_in_notice", name: @student.first_name)
  end

  def time_out
    if @student.subscribers.empty?
      redirect_to @student, alert: t("students.show.no_guardians")
      return
    end

    check_in = @student.check_ins.create!(action: "left")
    @student.subscribers.each do |subscriber|
      StudentMailer.with(student: @student, subscriber: subscriber, time: check_in.created_at).left.deliver_later
    end
    redirect_to @student, notice: t("students.show.time_out_notice", name: @student.first_name)
  end

  private
  def set_student
    @student = Student.find(params[:id])
  end
  def student_params
    params.expect(student: [ :first_name, :middle_name, :last_name, :age, :grade_level, :description, :featured_image ])
  end
end
