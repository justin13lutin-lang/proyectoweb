# app/controllers/sessions_controller.rb
class SessionsController < ApplicationController
  def new
    redirect_to root_path, notice: "Ya estás autenticado." if logged_in?
  end

      def create
    email = params[:email].to_s.strip.downcase
    user  = Usuario.find_by(email: email)

    if user&.authenticate(params[:password])
      session[:usuario_id] = user.id
      redirect_to root_path
    else
      flash[:alert] = "Email o contraseña inválidos."
      render :new, status: :unprocessable_entity
    end
  end



  def destroy
    session.delete(:usuario_id)
    redirect_to login_path, notice: "Sesión cerrada."
  end
end
