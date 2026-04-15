class Morador < User
  def unidades_ativas
    unidades.merge(UnidadeUser.where(ativo: true))
  end
 
  def acessa_unidade?(unidade)
    unidades_ativas.include?(unidade)
  end
 
  def pode_comentar?(chamado)
    acessa_unidade?(chamado.unidade)
  end
end
