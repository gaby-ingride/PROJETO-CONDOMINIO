class UsuariosController < ApplicationController
  before_action :exigir_admin!
 
  def index
    @usuarios = User.all.order(:nome)
  end
 
  def new
    @usuario = User.new
  end
 
  def create
    tipo     = params[:usuario][:type]
    @usuario = tipo.constantize.new(usuario_params)
 
    if @usuario.save
      redirect_to usuarios_path, notice: "Usuário cadastrado com sucesso!"
    else
      render :new, status: :unprocessable_entity
    end
  end
 
  def vincular
    @usuario  = User.find(params[:id])
    @unidades = Unidade.all.order(:identificacao)
  end
 
  def vincular_unidade
    @usuario = User.find(params[:id])
    unidade  = Unidade.find(params[:unidade_id])
 
    current_user.vincular_morador(@usuario, unidade)
    redirect_to usuarios_path, notice: "Morador vinculado à unidade #{unidade.identificacao}."
  end
 
  private
 
  def usuario_params
    params.require(:usuario).permit(:nome, :email, :password, :type)
  end
end
