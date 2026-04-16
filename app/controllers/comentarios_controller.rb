class ComentariosController < ApplicationController
  def create
    @chamado    = Chamado.find(params[:chamado_id])
    @comentario = @chamado.comentarios.new(comentario_params)
    @comentario.user = current_user
 
    if @comentario.save
      redirect_to @chamado, notice: "Comentário adicionado."
    else
      redirect_to @chamado, alert: @comentario.errors.full_messages.to_sentence
    end
  end
 
  private
 
  def comentario_params
    params.require(:comentario).permit(:conteudo)
  end
end
