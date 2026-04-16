class MakeAnexosPolymorphic < ActiveRecord::Migration[8.1]
  def change
    remove_reference :anexos, :chamado, foreign_key: true
 
    add_reference :anexos, :anexavel, polymorphic: true, null: false
 
    add_column :anexos, :tipo_midia, :string, null: false, default: "document"
  end
end
