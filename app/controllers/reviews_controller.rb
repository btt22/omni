class ReviewsController < ApplicationController
  before_action :set_course
  before_action :set_review, only: [:edit, :update, :destroy]
  before_action :authorize_review_owner!, only: [:edit, :update, :destroy]

  def new
    @review = @course.reviews.new
  end

  def create
    @review = @course.reviews.new(review_params)
    @review.user = current_user

    if @review.save
      redirect_to course_path(@course), notice: "Recensione salvata!"
    else
      render :new, status: :unprocessable_entity
    end
  end

  def update
    if @review.update(review_params)
      redirect_to course_path(@course), notice: "Recensione aggiornata!"
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @review.destroy
    redirect_to course_path(@course), notice: "Recensione eliminata!"
  end

  private

  def set_course
    @course = Course.find(params[:course_id])
  end

  def set_review
    @review = @course.reviews.find(params[:id])
  end

  def review_params
    params.require(:review).permit(:rating, :comment)
  end

  def authorize_review_owner!
    unless @review.user == current_user || current_user.superuser?
      redirect_to course_path(@course), alert: "Non puoi modificare questa recensione."
    end
  end
end
