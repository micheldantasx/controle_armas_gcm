class CreateInitialSchema < ActiveRecord::Migration[7.1]
  def change
    # Tabela de Unidades
    create_table :unidades do |t|
      t.string :nome, null: false
      t.string :endereco
      t.string :telefone
      t.text :observacoes
      t.boolean :ativo, default: true

      t.timestamps
    end

    # Tabela de Equipes
    create_table :equipes do |t|
      t.string :nome, null: false
      t.references :unidade, null: false, foreign_key: true
      t.text :observacoes
      t.boolean :ativo, default: true

      t.timestamps
    end

    # Tabela de Usuários
    create_table :users do |t|
      t.string :email, null: false
      t.string :encrypted_password, null: false
      t.string :reset_password_token
      t.datetime :reset_password_sent_at
      t.datetime :remember_created_at
      t.string :name
      t.integer :role, default: 0
      t.boolean :ativo, default: true
      t.references :unidade, foreign_key: true
      t.references :guarda, foreign_key: true

      t.timestamps
    end

    add_index :users, :email, unique: true
    add_index :users, :reset_password_token, unique: true

    # Tabela de Guardas
    create_table :guardas do |t|
      t.string :nome, null: false
      t.string :matricula, null: false
      t.references :unidade, null: false, foreign_key: true
      t.references :equipe, foreign_key: true
      t.integer :status, default: 0
      t.text :observacoes
      t.boolean :ativo, default: true

      t.timestamps
    end

    add_index :guardas, :matricula, unique: true

    # Tabela de Armas
    create_table :armas do |t|
      t.string :numero_serie, null: false
      t.string :marca, null: false
      t.string :modelo, null: false
      t.string :calibre, null: false
      t.integer :capacidade, null: false
      t.integer :status, default: 0
      t.references :unidade, null: false, foreign_key: true
      t.references :user, foreign_key: true
      t.text :observacoes
      t.boolean :ativo, default: true

      t.timestamps
    end

    add_index :armas, :numero_serie, unique: true

    # Tabela de Movimentações
    create_table :movimentacoes do |t|
      t.references :arma, null: false, foreign_key: true
      t.references :guarda, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true
      t.integer :tipo, null: false
      t.integer :status, default: 0
      t.datetime :data_movimentacao, null: false
      t.datetime :data_devolucao
      t.text :observacoes
      t.boolean :ativo, default: true

      t.timestamps
    end
  end
end 