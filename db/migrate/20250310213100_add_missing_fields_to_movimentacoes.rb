class AddMissingFieldsToMovimentacoes < ActiveRecord::Migration[7.1]
  def change
    unless column_exists?(:movimentacoes, :data_movimentacao)
      add_column :movimentacoes, :data_movimentacao, :datetime
    end

    unless column_exists?(:movimentacoes, :tipo_movimentacao)
      add_column :movimentacoes, :tipo_movimentacao, :string
    end

    unless column_exists?(:movimentacoes, :observacao)
      add_column :movimentacoes, :observacao, :text
    end

    unless column_exists?(:movimentacoes, :status)
      add_column :movimentacoes, :status, :string
    end

    unless column_exists?(:movimentacoes, :arma_id)
      add_reference :movimentacoes, :arma, foreign_key: true
    end

    unless column_exists?(:movimentacoes, :guarda_id)
      add_reference :movimentacoes, :guarda, foreign_key: true
    end
  end
end 