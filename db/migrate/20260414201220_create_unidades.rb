class CreateUnidades < ActiveRecord::Migration[8.1]
  def change
    create_table :unidades do |t|
      t.references :andar, null: false, foreign_key: true

      t.string :identificacao, null: false
      t.integer :numero, null: false

      t.timestamps
    end

    add_index :unidades, [:andar_id, :identificacao], unique: true
  end
end
