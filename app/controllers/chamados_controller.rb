class ChamadosController < ApplicationController
  before_action :exigir_admin_ou_colaborador!, only: [:alterar_status]

  def index
    @chamados = case current_user
                when Administrador then Chamado.all
                when Colaborador   then current_user.chamados_visiveis
                when Morador       then Chamado.where(unidade: current_user.unidades_ativas)
                end
 
    @chamados = @chamados.where(status_chamado_id: params[:status_id])     if params[:status_id].present?
    @chamados = @chamados.where(tipo_chamado_id:   params[:tipo_chamado_id]) if params[:tipo_chamado_id].present?
 
    @chamados = @chamados.includes(:status_chamado, :tipo_chamado, :unidade, :user)
  end
 
  def show
    @chamado    = Chamado.find(params[:id])
    @comentarios = @chamado.comentarios.cronologicos.includes(:user)
  end
 
  def new
    @chamado = Chamado.new
  end
 
  def create
    @chamado      = Chamado.new(chamado_params)
    @chamado.user = current_user  
 
    if @chamado.save
      redirect_to @chamado, notice: "Chamado aberto com sucesso!"
    else
      render :new, status: :unprocessable_entity
    end
  end
 
  def alterar_status
  @chamado    = Chamado.find(params[:id])
  novo_status = StatusChamado.find(params[:status_chamado_id])
 
  if current_user.colaborador? && !current_user.acessa_chamado?(@chamado)
    redirect_to chamados_path, alert: "Você não tem acesso a este chamado."
    return
  end
 
  @chamado.alterar_status!(novo_status, current_user, observacao: params[:observacao])
  redirect_to @chamado, notice: "Status atualizado com sucesso!"
rescue => e
  redirect_to @chamado, alert: e.message
end
 
  private

  def chamado_params
    params.require(:chamado).permit(:unidade_id, :tipo_chamado_id, :descricao)
  end
end
