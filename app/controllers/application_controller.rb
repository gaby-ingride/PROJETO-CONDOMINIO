class ApplicationController < ActionController::Base

  before_action :autenticar_usuario!
 
  private
 
  def autenticar_usuario!
    unless session[:user_id]
      redirect_to login_path, alert: "Faça login para continuar."
    end
  end
 
  def current_user
    @current_user ||= User.find_by(id: session[:user_id])
  end

  helper_method :current_user
 
  def exigir_admin!
    redirect_to root_path, alert: "Acesso negado." unless current_user.administrador?
  end
 
  def exigir_admin_ou_colaborador!
    unless current_user.administrador? || current_user.colaborador?
      redirect_to root_path, alert: "Acesso negado."
    end
  end
end
