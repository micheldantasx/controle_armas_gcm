class CreateArmas < ActiveRecord::Migration[7.1]
  def change
    create_table :armas do |t|
      t.string :numero_serie
      t.string :modelo
      t.string :calibre
      t.references :unidade, null: false, foreign_key: true

      t.timestamps
    end
  end
end
