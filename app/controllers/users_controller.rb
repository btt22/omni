class UsersController < ApplicationController
  before_action :authenticate_user!, only: [:edit, :update, :destroy]
  before_action :redirect_if_authenticated, only: [:new, :create]

  SIGNUP_ADMIN_PASSWORD = ENV["SUPERUSER_SIGNUP_PASSWORD"]

  # GET /sign_up
  def new
    @user = User.new
    @show_role_field = true
  end

  # POST /sign_up
  def create
    @user = User.new(create_user_params)
    @user.uid = SecureRandom.hex

    assign_role_based_on_admin_password

    if @user.save
      @user.send_confirmation_email!
      redirect_to root_path, notice: "Controlla la tua email per confermare l'account."
    else
      flash.now[:alert] = email_taken_message || "Errore nella registrazione. Controlla i campi."
      render :new, status: :unprocessable_entity
    end
  end

  # GET /account/edit
  def edit
    @user = current_user
    @active_sessions = @user.active_sessions.order(created_at: :desc)
  end

  # PATCH /account
  def update
    @user = current_user
    @active_sessions = @user.active_sessions.order(created_at: :desc)

    if @user.update(update_user_params)
      if params[:user][:unconfirmed_email].present?
        @user.send_confirmation_email!
        redirect_to root_path, notice: "Controlla la tua email per confermare il nuovo indirizzo."
      else
        redirect_to root_path, notice: "Account aggiornato correttamente."
      end
    else
      render :edit, status: :unprocessable_entity
    end
  end

  # DELETE /account
  def destroy
    current_user.destroy
    reset_session
    redirect_to root_path, notice: "Il tuo account è stato eliminato."
  end

  private

  def create_user_params
    params.require(:user).permit(:email, :password, :password_confirmation, :role)
  end

  def update_user_params
    params.require(:user).permit(:current_password, :password, :password_confirmation, :unconfirmed_email, :role)
  end

  def assign_role_based_on_admin_password
    if params[:user][:admin_password].present? &&
       params[:user][:admin_password] == SIGNUP_ADMIN_PASSWORD
      @user.role = params[:user][:role] || :student
    else
      @user.role = :student
    end
  end

  def email_taken_message
    if @user.errors[:email].include?("has already been taken")
      "Questa email è già registrata. Prova a fare il login o usa un'altra email."
    end
  end
end
