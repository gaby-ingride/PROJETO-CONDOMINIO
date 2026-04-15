class HistoricoStatus < ApplicationRecord
  belongs_to :chamado
  belongs_to :status_chamado
  belongs_to :user
 
  validates :alterado_em, presence: true
 
  before_create { self.alterado_em ||= Time.current }
 
  scope :cronologico, -> { order(:alterado_em) }
end