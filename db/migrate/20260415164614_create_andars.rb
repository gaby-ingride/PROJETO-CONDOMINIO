class CreateAndars < ActiveRecord::Migration[8.1]
  def change
    create_table :andars do |t|
      t.integer :numero, null: false
      t.references :bloco, null: false, foreign_key: true

      t.timestamps
    end

    add_index :andars, [:bloco_id, :numero], unique: true
  end
end
