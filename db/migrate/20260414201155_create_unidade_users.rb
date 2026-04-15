class CreateUnidadeUsers < ActiveRecord::Migration[8.1]
  def change
    create_table :unidade_users do |t|
      t.references :unidade, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true

      t.boolean :ativo, null: false, default: true

      t.timestamps
    end

    add_index :unidade_users, [:unidade_id, :user_id], unique: true
  end
end
