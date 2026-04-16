class BlocosController < ApplicationController
  before_action :exigir_admin!  
 
  def index
    @blocos = Bloco.all.includes(:andares)
  end
 
  def new
    @bloco = Bloco.new
  end
 
  def create
    @bloco = Bloco.new(bloco_params)
 
    if @bloco.save
      redirect_to blocos_path, notice: "Bloco criado! Unidades geradas automaticamente."
    else
      render :new, status: :unprocessable_entity
    end
  end
 
  private
 
  def bloco_params
    params.require(:bloco).permit(:identificacao, :qtd_andares, :apts_por_andar)
  end
end
