class OmniauthCallbacksController < ApplicationController

    def github
        @user = User.find_or_create_by(provider: auth.provider, uid: auth.uid) do |user|
          user.email = auth.info.email
          user.password = SecureRandom.hex(10)
        end
      
        if @user.persisted?
          after_login_path = session[:user_return_to] || root_path
          active_session = login @user
          redirect_to after_login_path, notice: "Signed in."
        else
          redirect_to root_path, alert: 'Github Response Error!'
        end
      end
      
    

    def google
        @user = User.find_or_create_by(provider: auth.provider, uid: auth.uid) do |user|
            user.email = auth.info.email
            user.password = SecureRandom.hex(10)
          end
        
          if @user.persisted?
            after_login_path = session[:user_return_to] || root_path
            active_session = login @user
            redirect_to after_login_path, notice: "Signed in."
          else
            redirect_to root_path, alert: 'Google Response Error!'
          end
    end

    private

    def auth
        request.env['omniauth.auth']
    end
end