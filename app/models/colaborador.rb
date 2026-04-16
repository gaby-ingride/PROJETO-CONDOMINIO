class Colaborador < User
 
  has_many :colaborador_tipo_chamados, foreign_key: :user_id, dependent: :destroy
  has_many :tipos_chamado, through: :colaborador_tipo_chamados, source: :tipo_chamado
 
  def chamados_visiveis
    Chamado.where(tipo_chamado: tipos_chamado)
  end
 
  def acessa_chamado?(chamado)
    tipos_chamado.include?(chamado.tipo_chamado)
  end
end
