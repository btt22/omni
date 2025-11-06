class CreateCorsos < ActiveRecord::Migration[6.1]
  def change
    create_table :corsos do |t|
      t.string :nome
      t.text :descrizione

      t.timestamps
    end
  end
end
