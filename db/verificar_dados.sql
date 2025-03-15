-- Verificar unidades
SELECT id, nome, endereco, created_at FROM unidades;

-- Verificar equipes
SELECT e.id, e.nome, e.status, u.nome as unidade 
FROM equipes e 
JOIN unidades u ON e.unidade_id = u.id;
