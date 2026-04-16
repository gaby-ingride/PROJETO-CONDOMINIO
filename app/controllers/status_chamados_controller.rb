class StatusChamadosController < ApplicationController
  before_action :exigir_admin!
  before_action :set_status_chamado, only: [:edit, :update, :destroy]
 
  def index
    @status_chamados = StatusChamado.all.order(:nome)
  end
 
  def new
    @status_chamado = StatusChamado.new
  end
 
  def create
    @status_chamado = StatusChamado.new(status_chamado_params)
 
    if @status_chamado.save
      redirect_to status_chamados_path, notice: "Status criado com sucesso!"
    else
      render :new, status: :unprocessable_entity
    end
  end
 
  def edit; end
 
  def update
    if @status_chamado.update(status_chamado_params)
      redirect_to status_chamados_path, notice: "Status atualizado."
    else
      render :edit, status: :unprocessable_entity
    end
  end
 
  def destroy
    if @status_chamado.chamados.exists?
      redirect_to status_chamados_path,
                  alert: "Não é possível excluir: existem chamados com este status."
    elsif @status_chamado.is_padrao?
      redirect_to status_chamados_path,
                  alert: "Não é possível excluir o status padrão."
    else
      @status_chamado.destroy
      redirect_to status_chamados_path, notice: "Status removido."
    end
  end
 
  private
 
  def set_status_chamado
    @status_chamado = StatusChamado.find(params[:id])
  end
 
  def status_chamado_params
    params.require(:status_chamado).permit(:nome, :cor, :is_padrao, :is_final)
  end
end
