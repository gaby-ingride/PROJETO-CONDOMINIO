class CreateChamados < ActiveRecord::Migration[8.1]
  def change
    create_table :chamados do |t|
      t.references :unidade,        null: false, foreign_key: true
      t.references :user,           null: false, foreign_key: true  
      t.references :tipo_chamado,   null: false, foreign_key: true
      t.references :status_chamado, null: false, foreign_key: true   
 
      t.text     :descricao,            null: false
      t.datetime :aberto_em,            null: false 
      t.datetime :finalizado_em                      
      t.datetime :prazo_confirmacao_em   
 
      t.timestamps
    end
  end
end
