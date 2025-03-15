class UpdateMovimentacoesStructure < ActiveRecord::Migration[7.1]
  def change
    change_table :movimentacoes do |t|
      t.rename :data_retirada, :data_movimentacao unless column_exists?(:movimentacoes, :data_movimentacao)
      t.rename :tipo, :tipo_movimentacao unless column_exists?(:movimentacoes, :tipo_movimentacao)
      t.text :observacao unless column_exists?(:movimentacoes, :observacao)
    end
  end
end
