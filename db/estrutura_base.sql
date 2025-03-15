-- Criar tabela unidades
CREATE TABLE IF NOT EXISTS unidades (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nome VARCHAR NOT NULL,
    endereco TEXT NOT NULL,
    created_at DATETIME NOT NULL,
    updated_at DATETIME NOT NULL
);

CREATE INDEX IF NOT EXISTS index_unidades_on_nome ON unidades(nome);

-- Criar tabela equipes
CREATE TABLE IF NOT EXISTS equipes (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nome VARCHAR NOT NULL,
    status INTEGER DEFAULT 0 NOT NULL,
    unidade_id INTEGER NOT NULL,
    created_at DATETIME NOT NULL,
    updated_at DATETIME NOT NULL,
    FOREIGN KEY (unidade_id) REFERENCES unidades(id)
);

CREATE UNIQUE INDEX IF NOT EXISTS index_equipes_on_nome_and_unidade_id ON equipes(nome, unidade_id);
CREATE INDEX IF NOT EXISTS index_equipes_on_status ON equipes(status);
CREATE INDEX IF NOT EXISTS index_equipes_on_unidade_id ON equipes(unidade_id);

-- Criar tabela guardas
CREATE TABLE IF NOT EXISTS guardas (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nome VARCHAR NOT NULL,
    matricula VARCHAR NOT NULL UNIQUE,
    equipe_id INTEGER NOT NULL,
    created_at DATETIME NOT NULL,
    updated_at DATETIME NOT NULL,
    FOREIGN KEY (equipe_id) REFERENCES equipes(id)
);

CREATE INDEX IF NOT EXISTS index_guardas_on_matricula ON guardas(matricula);
CREATE INDEX IF NOT EXISTS index_guardas_on_equipe_id ON guardas(equipe_id);

-- Criar tabela armas
CREATE TABLE IF NOT EXISTS armas (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    numero_serie VARCHAR NOT NULL UNIQUE,
    modelo VARCHAR NOT NULL,
    calibre VARCHAR NOT NULL,
    status INTEGER DEFAULT 0 NOT NULL,
    unidade_id INTEGER NOT NULL,
    created_at DATETIME NOT NULL,
    updated_at DATETIME NOT NULL,
    FOREIGN KEY (unidade_id) REFERENCES unidades(id)
);

CREATE INDEX IF NOT EXISTS index_armas_on_numero_serie ON armas(numero_serie);
CREATE INDEX IF NOT EXISTS index_armas_on_unidade_id ON armas(unidade_id);
CREATE INDEX IF NOT EXISTS index_armas_on_status ON armas(status);

-- Criar tabela movimentacoes
CREATE TABLE IF NOT EXISTS movimentacoes (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    data_hora DATETIME NOT NULL,
    tipo INTEGER NOT NULL,
    arma_id INTEGER NOT NULL,
    origem_id INTEGER NOT NULL,
    destino_id INTEGER NOT NULL,
    guarda_id INTEGER NOT NULL,
    data_devolucao DATETIME,
    created_at DATETIME NOT NULL,
    updated_at DATETIME NOT NULL,
    FOREIGN KEY (arma_id) REFERENCES armas(id),
    FOREIGN KEY (origem_id) REFERENCES unidades(id),
    FOREIGN KEY (destino_id) REFERENCES unidades(id),
    FOREIGN KEY (guarda_id) REFERENCES guardas(id)
);

CREATE INDEX IF NOT EXISTS index_movimentacoes_on_arma_id ON movimentacoes(arma_id);
CREATE INDEX IF NOT EXISTS index_movimentacoes_on_origem_id ON movimentacoes(origem_id);
CREATE INDEX IF NOT EXISTS index_movimentacoes_on_destino_id ON movimentacoes(destino_id);
CREATE INDEX IF NOT EXISTS index_movimentacoes_on_guarda_id ON movimentacoes(guarda_id);
CREATE INDEX IF NOT EXISTS index_movimentacoes_on_data_devolucao ON movimentacoes(data_devolucao);

-- Criar tabela users
CREATE TABLE IF NOT EXISTS users (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name VARCHAR NOT NULL,
    email VARCHAR NOT NULL UNIQUE,
    role INTEGER DEFAULT 0 NOT NULL,
    encrypted_password VARCHAR NOT NULL,
    reset_password_token VARCHAR,
    reset_password_sent_at DATETIME,
    remember_created_at DATETIME,
    created_at DATETIME NOT NULL,
    updated_at DATETIME NOT NULL
);

CREATE UNIQUE INDEX IF NOT EXISTS index_users_on_email ON users(email);
CREATE UNIQUE INDEX IF NOT EXISTS index_users_on_reset_password_token ON users(reset_password_token);
CREATE INDEX IF NOT EXISTS index_users_on_role ON users(role);
