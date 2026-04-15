class TipoChamado < ApplicationRecord
  has_many :chamados
 
  validates :titulo,    presence: true, uniqueness: true
  validates :sla_horas, presence: true, numericality: { greater_than: 0 }
 
  scope :ativos, -> { where(ativo: true) }
 
  def sla_formatado
    dias  = sla_horas / 24
    horas = sla_horas % 24
    partes = []
    partes << "#{dias} dia(s)"   if dias > 0
    partes << "#{horas} hora(s)" if horas > 0
    partes.join(" e ")
  end
end