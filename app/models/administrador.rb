class Administrador < User

  def vincular_morador(morador, unidade)
    unidade_users = UnidadeUser.find_or_create_by(
      unidade: unidade,
      user: morador
    )
    unidade_users.update(ativo: true)
  end

  def desvincular_morador(morador, unidade)
    vínculo = UnidadeUser.find_by(unidade: unidade, user: morador)
    vínculo&.update(ativo: false)
  end
end
