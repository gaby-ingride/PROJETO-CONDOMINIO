class ColaboradorTipoChamado < ApplicationRecord
  belongs_to :user        
  belongs_to :tipo_chamado
 
  validates :user_id, uniqueness: { scope: :tipo_chamado_id,
                                    message: "já é responsável por este tipo de chamado" }
end
