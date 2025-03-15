class CreateMovimentacoes < ActiveRecord::Migration[7.1]
  def change
    create_table :movimentacoes do |t|
      t.datetime :data_hora
      t.integer :tipo
      t.references :arma, null: false, foreign_key: true
      t.references :origem, null: false, foreign_key: { to_table: :unidades }
      t.references :destino, null: false, foreign_key: { to_table: :unidades }
      t.references :guarda, null: false, foreign_key: true

      t.timestamps
    end
  end
end 