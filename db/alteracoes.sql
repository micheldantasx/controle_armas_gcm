-- Adicionar coluna status na tabela guardas
ALTER TABLE guardas ADD COLUMN status INTEGER DEFAULT 0 NOT NULL;
CREATE INDEX index_guardas_on_status ON guardas(status);

-- Atualizar coluna role na tabela users
ALTER TABLE users ADD COLUMN role_integer INTEGER DEFAULT 0 NOT NULL;
UPDATE users SET role_integer = CASE role 
    WHEN 'admin' THEN 1 
    WHEN 'supervisor' THEN 2 
    ELSE 0 
END;
ALTER TABLE users DROP COLUMN role;
ALTER TABLE users RENAME COLUMN role_integer TO role;
CREATE INDEX index_users_on_role ON users(role);

-- Adicionar coluna status na tabela unidades
ALTER TABLE unidades ADD COLUMN status INTEGER DEFAULT 0 NOT NULL;
CREATE INDEX index_unidades_on_status ON unidades(status);

-- Adicionar coluna data_devolucao na tabela movimentacoes
ALTER TABLE movimentacoes ADD COLUMN data_devolucao DATETIME;
CREATE INDEX index_movimentacoes_on_data_devolucao ON movimentacoes(data_devolucao);

-- Criar tabela equipes se não existir
CREATE TABLE IF NOT EXISTS equipes (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nome VARCHAR NOT NULL,
    status INTEGER DEFAULT 0 NOT NULL,
    unidade_id INTEGER NOT NULL,
    created_at DATETIME NOT NULL,
    updated_at DATETIME NOT NULL,
    FOREIGN KEY (unidade_id) REFERENCES unidades(id)
);

CREATE UNIQUE INDEX index_equipes_on_nome_and_unidade_id ON equipes(nome, unidade_id);
CREATE INDEX index_equipes_on_status ON equipes(status);
CREATE INDEX index_equipes_on_unidade_id ON equipes(unidade_id);
