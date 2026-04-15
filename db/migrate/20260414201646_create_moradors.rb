class CreateMoradors < ActiveRecord::Migration[8.1]
  def change
    create_table :moradors do |t|
      t.string :nome
      t.timestamps
    end
  end
end
