class Admin::UsersController < ApplicationController
  before_action :authenticate_user!
  before_action :require_admin!
  before_action :set_user, only: [:edit, :update, :destroy]

  def index
    @users = User.where(provider: 'lam').order(:id)
  end

  def edit
  end

  def update
    if @user.update(admin_user_params)
      redirect_to admin_users_path, notice: "User updated successfully."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @user.destroy
    redirect_to admin_users_path, notice: "User deleted."
  end

  private

  def set_user
    @user = User.find(params[:id])
  end

  def admin_user_params
    params.require(:user).permit(:email, :password, :password_confirmation, :role)
  end

  def require_admin!
    unless current_user&.superuser?
      redirect_to root_path, alert: "Access denied."
    end
  end
end
