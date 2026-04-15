class User < ApplicationRecord
  has_secure_password
 
  has_many :unidade_users, dependent: :destroy
  has_many :unidades,      through: :unidade_users
  has_many :chamados,      dependent: :nullify
  has_many :comentarios,   dependent: :destroy
  has_many :historico_status, dependent: :nullify
 
  validates :nome,  presence: true
  validates :email, presence: true,
                    uniqueness: { case_sensitive: false },
                    format: { with: URI::MailTo::EMAIL_REGEXP }
 
  scope :administradores, -> { where(type: "Administrador") }
  scope :colaboradores,   -> { where(type: "Colaborador") }
  scope :moradores,       -> { where(type: "Morador") }
 
  def perfil = self.class.name  
 
  def administrador? = is_a?(Administrador)
  def colaborador?   = is_a?(Colaborador)
  def morador?       = is_a?(Morador)
end