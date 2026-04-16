class Anexo < ApplicationRecord
 
  belongs_to :anexavel, polymorphic: true
 
  validates :nome_arquivo, presence: true
  validates :url,          presence: true
  validates :tipo_midia,   inclusion: { in: %w[image video document] }
 
  EXTENSOES = {
    "image"    => %w[jpg jpeg png gif webp],
    "video"    => %w[mp4 mov avi webm],
    "document" => %w[pdf doc docx]
  }.freeze
 
  validate :extensao_valida
 
  scope :imagens,    -> { where(tipo_midia: "image") }
  scope :videos,     -> { where(tipo_midia: "video") }
  scope :documentos, -> { where(tipo_midia: "document") }
 
  private
 
  def extensao_valida
    ext        = File.extname(nome_arquivo).delete(".").downcase
    permitidas = EXTENSOES[tipo_midia] || []
 
    unless permitidas.include?(ext)
      errors.add(:nome_arquivo, "extensão '#{ext}' não é permitida para mídia do tipo '#{tipo_midia}'")
    end
  end
end