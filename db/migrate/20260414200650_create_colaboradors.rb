class CreateColaboradors < ActiveRecord::Migration[8.1]
  def change
    create_table :colaboradors do |t|
      t.timestamps
    end
  end
end
