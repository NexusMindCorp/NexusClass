BEGIN;
SET LOCAL lock_timeout = '2s';
DO $$
BEGIN
    IF current_database() <> 'grupo24' OR to_regprocedure('auth.uid()') IS NOT NULL THEN
        RAISE EXCEPTION 'Use o PostgreSQL acadêmico grupo24.';
    END IF;
END;
$$;

DROP INDEX public.idx_entrega_atividade_aluno_atividade;
EXPLAIN (ANALYZE, BUFFERS)
SELECT ati.id_atividade, ati.titulo, ati.descricao, ati.data_entrega
FROM atividade ati
  INNER JOIN turma t ON (t.id_turma = ati.id_turma)
WHERE
  t.codigo_acesso = 'DCC000' AND
  ati.id_atividade NOT IN (SELECT ea.id_atividade
FROM
  entrega_atividade ea
  INNER JOIN perfil p ON (p.role = 'aluno' AND ea.id_aluno = p.id_perfil)
WHERE
  p.nome = 'Alberto')
ORDER BY ati.data_entrega ASC;
ROLLBACK;

EXPLAIN (ANALYZE, BUFFERS)
SELECT ati.id_atividade, ati.titulo, ati.descricao, ati.data_entrega
FROM atividade ati
  INNER JOIN turma t ON (t.id_turma = ati.id_turma)
WHERE
  t.codigo_acesso = 'DCC000' AND
  ati.id_atividade NOT IN (SELECT ea.id_atividade
FROM
  entrega_atividade ea
  INNER JOIN perfil p ON (p.role = 'aluno' AND ea.id_aluno = p.id_perfil)
WHERE
  p.nome = 'Alberto')
ORDER BY ati.data_entrega ASC;
