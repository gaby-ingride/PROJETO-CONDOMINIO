class CreateComentarios < ActiveRecord::Migration[8.1]
  def change
    create_table :comentarios do |t|
      t.references :chamado, null: false, foreign_key: true
      t.references :user,    null: false, foreign_key: true  
 
      t.text    :conteudo,   null: false
 
      t.boolean :automatico, null: false, default: false
 
      t.timestamps  
    end
  end
end
