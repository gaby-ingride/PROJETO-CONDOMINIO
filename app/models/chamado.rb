class Chamado < ApplicationRecord

  belongs_to :unidade
  belongs_to :user
  belongs_to :tipo_chamado
  belongs_to :status_chamado
 
  has_many :comentarios,      dependent: :destroy
  has_many :anexos, as: :anexavel, dependent: :destroy
  has_many :historico_status, dependent: :destroy
 
  validates :descricao, presence: true
  validate  :morador_vinculado_a_unidade
 
  before_create :definir_status_padrao
  before_create :definir_abertura
 
  after_update :verificar_finalizacao, if: :saved_change_to_status_chamado_id?
 
  scope :abertos,     -> { joins(:status_chamado).where(status_chamados: { is_final: false }) }
  scope :finalizados, -> { joins(:status_chamado).where(status_chamados: { is_final: true }) }
  scope :em_atraso,   -> { abertos.where("prazo_confirmacao_em < ?", Time.current) }

  def alterar_status!(novo_status, user_alterador, observacao: nil)
    raise "Sem permissão" unless user_alterador.administrador? || user_alterador.colaborador?
 
    status_anterior = status_chamado
 
    update!(status_chamado: novo_status)
 
    historico_status.create!(
      status_chamado: novo_status,
      user:           user_alterador,
      alterado_em:    Time.current,
      observacao:     observacao
    )
 
    comentarios.create!(
      user:       user_alterador,
      conteudo:   "Status alterado de '#{status_anterior.nome}' para '#{novo_status.nome}'",
      automatico: true
    )
 
    if novo_status.nome == "AGUARDANDO_APROV_MORAD"
      agendar_finalizacao_automatica
    end
  end
 
  def dentro_do_sla?
    return true if finalizado_em.nil?
    finalizado_em <= aberto_em + tipo_chamado.sla_horas.hours
  end
 
  private
 
  def definir_status_padrao
    self.status_chamado = StatusChamado.find_by!(is_padrao: true)
  end
 
  def definir_abertura
    self.aberto_em = Time.current
  end
 
  def verificar_finalizacao
    update_column(:finalizado_em, Time.current) if status_chamado.is_final?
  end
 
  def morador_vinculado_a_unidade
    if user.is_a?(Morador) && !user.acessa_unidade?(unidade)
      errors.add(:unidade, "não está vinculada a este morador")
    end
  end
 
  def agendar_finalizacao_automatica
    prazo = 48.hours.from_now
 
    update_column(:prazo_confirmacao_em, prazo)
 
    FinalizarChamadoAutomaticoJob.set(wait_until: prazo).perform_later(id)
 
    Rails.logger.info "[Chamado ##{id}] Finalização automática agendada para #{prazo}"
  end
end
