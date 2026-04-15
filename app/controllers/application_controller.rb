class ApplicationController < ActionController::Base

  before_action :authenticate_user!

  protected

  def after_sign_in_path_for(resource)
    chamados_path
  end

  def after_sign_out_path_for(resource_or_scope)
    new_user_session_path
  end

  def exigir_admin!
    redirect_to root_path, alert: "Acesso negado." unless current_user.administrador?
  end

  def exigir_admin_ou_colaborador!
    unless current_user.administrador? || current_user.colaborador?
      redirect_to root_path, alert: "Acesso negado."
    end
  end
end
