class CreateAnexos < ActiveRecord::Migration[8.1]
  def change
    create_table :anexos do |t|
      t.references :chamado,     null: false, foreign_key: true
      t.string     :nome_arquivo, null: false  
      t.string     :url,          null: false  
 
      t.timestamps
    end
  end
end