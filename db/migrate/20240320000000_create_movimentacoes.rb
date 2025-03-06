class CreateMovimentacoes < ActiveRecord::Migration[7.0]
  def change
    create_table :movimentacoes do |t|
      t.string :armeiro, null: false
      t.string :matricula_armeiro, null: false
      t.date :data, null: false
      t.time :hora, null: false
      t.integer :tipo, null: false, default: 0
      t.references :arma, null: false, foreign_key: true
      t.integer :quantidade_balas, null: false, default: 0
      t.string :calibre_municao, null: false
      t.integer :quantidade_carregadores, null: false, default: 0
      t.references :guarda, null: false, foreign_key: true
      t.string :porte_guarda, null: false
      t.string :matricula_guarda, null: false
      t.text :justificativa, null: false

      t.timestamps
    end
  end
end 