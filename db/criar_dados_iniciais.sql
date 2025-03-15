-- Criar usuário administrador
INSERT INTO users (
    name,
    email,
    encrypted_password,
    role,
    created_at,
    updated_at
) VALUES (
    'Administrador do Sistema',
    'admin@gcm.local',
    -- Senha: Admin@123 (hash BCrypt)
    '$2a$12$K8HKz.8P1u.UuWQgz1HD8.GX9RvQS7EGyNYaYoZIywVPXmRS9EPiy',
    2, -- role: admin
    datetime('now', 'localtime'),
    datetime('now', 'localtime')
);

-- Criar unidade base
INSERT INTO unidades (
    nome,
    endereco,
    status,
    created_at,
    updated_at
) VALUES (
    'Base Central GCM',
    'Rua Principal, 100 - Centro',
    0, -- status: ativa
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
    'Equipe 1',
    0, -- status: ativa
    (SELECT id FROM unidades WHERE nome = 'Base Central GCM'),
    datetime('now', 'localtime'),
    datetime('now', 'localtime')
);
