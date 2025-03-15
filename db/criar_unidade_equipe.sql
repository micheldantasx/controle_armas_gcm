-- Criar unidade base
INSERT INTO unidades (
    nome,
    endereco,
    created_at,
    updated_at
) VALUES (
    'Base Central da GCM',
    'Rua da Guarda Municipal, 100 - Centro',
    datetime('now', 'localtime'),
    datetime('now', 'localtime')
);

-- Criar equipe padrão
INSERT INTO equipes (
    nome,
    status,
    unidade_id,
    created_at,
    updated_at
) VALUES (
    'Equipe Alfa',
    0, -- status: ativa
    (SELECT id FROM unidades WHERE nome = 'Base Central da GCM'),
    datetime('now', 'localtime'),
    datetime('now', 'localtime')
);
