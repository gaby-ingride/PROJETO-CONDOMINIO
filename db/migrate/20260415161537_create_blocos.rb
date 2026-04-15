class CreateBlocos < ActiveRecord::Migration[8.1]
  def change
    create_table :blocos do |t|
      t.string :identificacao,  null: false
      t.integer :qts_andares, null: false
      t.integer :apts_por_andar, null: false

      t.timestamps
    end

    add_index :blocos, :identificacao, unique: true
  end
end
