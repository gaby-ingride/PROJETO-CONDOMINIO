class Anexo < ApplicationRecord
  belongs_to :chamado
 
  validates :nome_arquivo, presence: true
  validates :url,          presence: true
 
  EXTENSOES_PERMITIDAS = %w[jpg jpeg png pdf doc docx].freeze
 
  validate :extensao_valida
 
  private
 
  def extensao_valida
    ext = File.extname(nome_arquivo).delete(".").downcase
    unless EXTENSOES_PERMITIDAS.include?(ext)
      errors.add(:nome_arquivo, "extensão '#{ext}' não é permitida")
    end
  end
end