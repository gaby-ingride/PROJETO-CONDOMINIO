class TipoChamadosController < ApplicationController
  before_action :exigir_admin!           
  before_action :set_tipo_chamado, only: [:show, :edit, :update, :destroy,
                                          :designar_colaboradores]
 
  def index
    @tipo_chamados = TipoChamado.all.includes(:colaboradores).order(:titulo)
  end
 
  def new
    @tipo_chamado = TipoChamado.new
  end
 
  def create
    @tipo_chamado = TipoChamado.new(tipo_chamado_params)
 
    if @tipo_chamado.save
      redirect_to tipo_chamados_path, notice: "Tipo de chamado criado com sucesso!"
    else
      render :new, status: :unprocessable_entity
    end
  end
 
  def edit; end
 
  def update
    if @tipo_chamado.update(tipo_chamado_params)
      redirect_to tipo_chamados_path, notice: "Tipo atualizado."
    else
      render :edit, status: :unprocessable_entity
    end
  end
 
  def destroy
    @tipo_chamado.update(ativo: false)
    redirect_to tipo_chamados_path, notice: "Tipo desativado."
  end
 
  def designar_colaboradores
    if request.post?
      colaborador_ids = params[:colaborador_ids] || []
 
      ActiveRecord::Base.transaction do
        @tipo_chamado.colaborador_tipo_chamados.destroy_all
        colaborador_ids.each do |colaborador_id|
          ColaboradorTipoChamado.create!(
            user_id:         colaborador_id,
            tipo_chamado_id: @tipo_chamado.id
          )
        end
      end
 
      redirect_to tipo_chamados_path, notice: "Colaboradores designados com sucesso!"
    else
      @colaboradores = Colaborador.all.order(:nome)
    end
  end
 
  private
 
  def set_tipo_chamado
    @tipo_chamado = TipoChamado.find(params[:id])
  end
 
  def tipo_chamado_params
    params.require(:tipo_chamado).permit(:titulo, :sla_horas, :ativo)
  end
end
