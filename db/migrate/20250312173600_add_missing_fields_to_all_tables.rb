class AddMissingFieldsToAllTables < ActiveRecord::Migration[7.1]
  def change
    # Campos faltantes para Armas
    add_column :armas, :marca, :string
    add_column :armas, :capacidade, :integer
    add_column :armas, :observacoes, :text

    # Campos faltantes para Guardas
    add_column :guardas, :status, :integer
    add_column :guardas, :observacoes, :text
    add_column :guardas, :unidade_id, :integer
    add_index :guardas, :unidade_id
    add_foreign_key :guardas, :unidades

    # Correções para Movimentacoes
    remove_column :movimentacoes, :tipo_movimentacao
    change_column :movimentacoes, :status, :integer
    add_column :movimentacoes, :data_devolucao, :datetime

    # Campos faltantes para Unidades
    add_column :unidades, :endereco, :string
    add_column :unidades, :status, :integer
    add_column :unidades, :observacoes, :text
  end
end 