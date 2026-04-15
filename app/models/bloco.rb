class Bloco < ApplicationRecord

has_many :andares,  dependent: :destroy
  has_many :unidades, through: :andares
 
  validates :identificacao,  presence: true, uniqueness: true
  validates :qtd_andares,    presence: true, numericality: { greater_than: 0 }
  validates :apts_por_andar, presence: true, numericality: { greater_than: 0 }
 
  after_create :gerar_unidades
 
  private
 
  def gerar_unidades
    (1..qtd_andares).each do |num_andar|
      andar = andares.create!(numero: num_andar)
 
      (1..apts_por_andar).each do |num_apto|
        numero_formatado = num_apto.to_s.rjust(2, "0")
 
        id_unidade = "#{identificacao}-#{num_andar}#{numero_formatado}"
 
        andar.unidades.create!(numero: num_apto, identificacao: id_unidade)
      end
    end
  end
end
 
