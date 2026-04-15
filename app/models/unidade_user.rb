class UnidadeUser < ApplicationRecord
  belongs_to :unidade
  belongs_to :user
 
  validates :user_id, uniqueness: { scope: :unidade_id,
                                    message: "já está vinculado a esta unidade" }
 
  scope :ativos,   -> { where(ativo: true) }
  scope :inativos, -> { where(ativo: false) }
end
