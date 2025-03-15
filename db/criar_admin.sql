-- Inserir usuário administrador
INSERT INTO users (
    name,
    email,
    encrypted_password,
    role,
    created_at,
    updated_at
) VALUES (
    'Administrador',
    'admin@gcm.local',
    -- Senha: Admin@123 (já criptografada)
    '$2a$12$K8HKz.8P1u.UuWQgz1HD8.GX9RvQS7EGyNYaYoZIywVPXmRS9EPiy',
    2, -- role: admin
    datetime('now'),
    datetime('now')
);
