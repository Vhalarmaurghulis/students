class SubscribersController < ApplicationController
  before_action :set_student, only: %i[ index new create ]
  before_action :set_subscriber, only: %i[ show edit update destroy ]
  allow_unauthenticated_access only: %i[ index show ]

  def index
    @subscribers = @student.subscribers
  end

  def show
  end

  def new
    @subscriber = @student.subscribers.build
  end

  def create
    @subscriber = @student.subscribers.build(subscriber_params)
    if @subscriber.save
      redirect_to student_subscribers_path(@student), notice: t("subscribers.create.success")
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @subscriber.update(subscriber_params)
      redirect_to @subscriber.student, notice: t("subscribers.update.success")
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    student = @subscriber.student
    @subscriber.destroy
    redirect_to student_subscribers_path(student), notice: t("subscribers.destroy.success")
  end

  private

  def set_student
    @student = Student.find(params[:student_id])
  end

  def set_subscriber
    @subscriber = Subscriber.find(params[:id])
  end

  def subscriber_params
    params.expect(subscriber: [ :name, :email ])
  end
end
