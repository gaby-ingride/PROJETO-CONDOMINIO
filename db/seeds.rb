puts "Criando status iniciais..."

StatusChamado.find_or_create_by!(nome: "ABERTO") do |s|
  s.cor        = "#3b82f6"  
  s.is_padrao  = true
  s.is_final   = false
end

StatusChamado.find_or_create_by!(nome: "EM_ANDAMENTO")             { |s| s.cor = "#f59e0b"; s.is_final = false }
StatusChamado.find_or_create_by!(nome: "SERVICO_EXECUTADO")        { |s| s.cor = "#8b5cf6"; s.is_final = false }
StatusChamado.find_or_create_by!(nome: "AGUARDANDO_APROV_MORAD")   { |s| s.cor = "#ec4899"; s.is_final = false }
StatusChamado.find_or_create_by!(nome: "FINALIZADO")               { |s| s.cor = "#22c55e"; s.is_final = true }
StatusChamado.find_or_create_by!(nome: "FINALIZADO_AUTO")          { |s| s.cor = "#64748b"; s.is_final = true }

puts "Criando administrador padrão..."

Administrador.find_or_create_by!(email: "admin@condominio.com") do |u|
  u.nome     = "Administrador"
  u.password = "admin123"
end

puts "Seeds concluídos!"
