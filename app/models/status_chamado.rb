class StatusChamado < ApplicationRecord
  has_many :chamados
  has_many :historico_status
 
  validates :nome, presence: true, uniqueness: true
  validates :cor,  presence: true
 
  validate :apenas_um_padrao, if: :is_padrao?
 
  scope :padrao, -> { find_by(is_padrao: true) }
  scope :finais, -> { where(is_final: true) }
 
  private
 
  def apenas_um_padrao
    if StatusChamado.where(is_padrao: true).where.not(id: id).exists?
      errors.add(:is_padrao, "já existe um status padrão definido")
    end
  end
end