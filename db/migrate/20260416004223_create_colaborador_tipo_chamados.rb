class CreateColaboradorTipoChamados < ActiveRecord::Migration[8.1]
  def change
    create_table :colaborador_tipo_chamados do |t|
      t.references :user,         null: false, foreign_key: true
      t.references :tipo_chamado, null: false, foreign_key: true
 
      t.timestamps
    end
 
    add_index :colaborador_tipo_chamados, [:user_id, :tipo_chamado_id], unique: true
  end
end