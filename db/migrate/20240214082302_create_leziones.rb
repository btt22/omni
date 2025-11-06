class CreateLeziones < ActiveRecord::Migration[6.1]
  def change
    create_table :leziones do |t|
      t.string :nome
      t.binary :contenuto
      t.text :descrizione
      t.references :corso, null: false, foreign_key: true

      t.timestamps
    end
  end
end
