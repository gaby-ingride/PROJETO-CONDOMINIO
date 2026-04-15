class CreateTipoChamados < ActiveRecord::Migration[8.1]
  def change
    create_table :tipo_chamados do |t|
      t.string :titulo, null: false
      t.integer :sla_horas, null: false
      t.boolean :ativo, null: false, default: true
      
      t.timestamps
    end
  end
end
