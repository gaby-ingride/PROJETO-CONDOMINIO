class FinalizarChamadoAutomaticoJob < ApplicationJob
  queue_as :chamados
 
  retry_on StandardError, attempts: 3, wait: :exponentially_longer
 
  def perform(chamado_id)
    chamado = Chamado.find_by(id: chamado_id)
 
    if chamado.nil?
      Rails.logger.info "[Job] Chamado ##{chamado_id} não encontrado. Encerrado."
      return
    end
 
    status_aguardando = StatusChamado.find_by(nome: "AGUARDANDO_APROV_MORAD")
 
    if status_aguardando.nil?
      Rails.logger.error "[Job] Status AGUARDANDO_APROV_MORAD não encontrado no banco!"
      return
    end
 
    if chamado.status_chamado == status_aguardando && Time.current > chamado.prazo_confirmacao_em
 
      status_finalizado_auto = StatusChamado.find_by!(nome: "FINALIZADO_AUTO")
 
      usuario_sistema = Administrador.find_by!(email: "sistema@condominio.com")
 
      chamado.alterar_status!(
        status_finalizado_auto,
        usuario_sistema,
        observacao: "Finalizado automaticamente — morador não respondeu dentro do prazo."
      )
 
      Rails.logger.info "[Job] Chamado ##{chamado_id} finalizado automaticamente."
    else
      Rails.logger.info "[Job] Chamado ##{chamado_id} não requer ação. Status: #{chamado.status_chamado.nome}"
    end
  end
end
