class Comentario < ApplicationRecord
  belongs_to :chamado
  belongs_to :user
 
  has_many :anexos, as: :anexavel, dependent: :destroy
  
  validates :conteudo, presence: true
  validate  :usuario_pode_comentar
 
  scope :manuais,      -> { where(automatico: false) }
  scope :automaticos,  -> { where(automatico: true) }
  scope :cronologicos, -> { order(:created_at) }
 
  private
 
  def usuario_pode_comentar
    return if automatico?
 
    case user
    when Morador
      unless user.pode_comentar?(chamado)
        errors.add(:base, "Morador não tem acesso a este chamado")
      end
    when Administrador, Colaborador
      true  
    else
      errors.add(:base, "Tipo de usuário inválido")
    end
  end
end