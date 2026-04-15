class Andar < ApplicationRecord
  belongs_to :bloco
  has_many   :unidades, dependent: :destroy
 
  validates :numero, presence: true,
                     numericality: { greater_than: 0 },
                     uniqueness: { scope: :bloco_id }  
end
