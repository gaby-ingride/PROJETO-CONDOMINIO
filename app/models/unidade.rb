class Unidade < ApplicationRecord
  belongs_to :andar
  has_one    :bloco, through: :andar
 
  has_many :unidade_users, dependent: :destroy
  has_many :moradores,     through: :unidade_users, source: :user
  has_many :chamados,      dependent: :nullify
 
  validates :identificacao, presence: true, uniqueness: true
  validates :numero,        presence: true
 
  def moradores_ativos
    moradores.merge(UnidadeUser.where(ativo: true))
  end
end