class CreateStatusChamados < ActiveRecord::Migration[8.1]
  def change
    create_table :status_chamados do |t|
      t.string :nome, null: false
      t.string :cor, null: false, default: "#64748b"
      
      t.boolean :is_padrao, null: false, default: false

      t.boolean :is_final, null: false, default: false
      
      t.timestamps
    end
  end
end
