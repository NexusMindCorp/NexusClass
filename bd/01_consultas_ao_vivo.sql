SELECT current_database();

-- Consulta 4. Atividades pendentes de Alberto.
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

-- Consulta 6. Dúvidas com ou sem professor.
-- Recursos: LEFT JOIN para incluir dúvidas sem professor.
SELECT duv.assunto, duv.descricao, duv.resposta, p.nome
FROM
  duvida duv
  LEFT JOIN perfil p ON (p.role = 'professor' AND duv.id_professor = p.id_perfil)
  INNER JOIN turma t ON t.id_turma = duv.id_turma
WHERE t.codigo_acesso = 'DCC000'
ORDER BY duv.created_at, duv.id_duvida;
