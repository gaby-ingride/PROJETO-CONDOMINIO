class CreateHistoricoStatuses < ActiveRecord::Migration[8.1]
  def change
    create_table :historico_status do |t|
      t.references :chamado,        null: false, foreign_key: true
      t.references :status_chamado, null: false, foreign_key: true  
      t.references :user,           null: false, foreign_key: true 
 
      t.datetime :alterado_em, null: false
      t.text     :observacao             
 
      t.timestamps
    end
  end
end
