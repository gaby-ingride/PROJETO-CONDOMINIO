class SessionsController < ApplicationController
  skip_before_action :autenticar_usuario!, only: [:new, :create]
 
  def new; end
 
  def create
    user = User.find_by(email: params[:email].downcase)
 
    if user&.authenticate(params[:password])
      session[:user_id] = user.id  
      redirect_to root_path, notice: "Bem-vindo, #{user.nome}!"
    else
      flash.now[:alert] = "E-mail ou senha inválidos."
      render :new, status: :unprocessable_entity
    end
  end
 
  def destroy
    session[:user_id] = nil
    redirect_to login_path, notice: "Sessão encerrada."
  end
end
