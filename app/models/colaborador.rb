class Colaborador < User
  def chamados_visiveis
    Chamado.all
  end
end
