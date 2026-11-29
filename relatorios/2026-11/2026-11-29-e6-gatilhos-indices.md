# E6/DCC060 — Gatilhos e índices

**Autor:** Gabriel Lineker (`GabrielLineker`)

A cópia acadêmica local em `atualizacoes/grupo24/` recebeu `sql/06_triggers.sql`, `sql/06_verificacao_triggers.sql`, `sql/07_indices.sql` e `sql/experimentos.md`. O plano está em `atualizacoes/PLANO_E6_ITENS_7_E_8.md`.

- PostgreSQL 17.12 isolado. Scripts 01 a 06 executados em ordem, com 13 casos declarativos e sete casos de gatilhos. A RN07 registrou atraso e preservou a submissão na avaliação. A RN12 aceitou vínculos da mesma escola e barrou vínculos entre escolas distintas. Após o rollback permaneceram 200.006 entregas.
- B-tree em `entrega_atividade (id_aluno, id_atividade)`. A consulta 4 passou de 6,024 ms para 1,471 ms na mediana. A 7 trocou de índice sem ganho de tempo observado. A 12 manteve a leitura sequencial.
- Revisão do SQL acadêmico. As funções usam nomes de tabela qualificados e executam com os privilégios do chamador. Os scripts de instalação verificam a presença de Supabase Auth para evitar aplicação acidental nesse ambiente.
- O Docker Desktop precisou ser iniciado e o acesso ao daemon exigiu elevação. O servidor Vite respondeu em 5173. O Supabase Auth retornou HTTP 400 nas tentativas com os perfis locais DCC000. A validação acadêmica foi concluída no contêiner.

**Relatório acadêmico.** Foram incorporadas as seções 7.2, 7.3 e 8 ao DOCX, com complementação da linha existente de uso do Codex no Apêndice A. A seção 9 registra o fluxo previsto e depende do protótipo para receber os trechos de código.

**Encerramento e retomada — Gabriel Lineker (`GabrielLineker`).** Gabriel enviou a cópia de `atualizacoes/` a Gianlucca Paiva e removeu o ZIP de revisão da raiz local após o envio. Gianlucca vai extrair a pasta e revisar o `relatorio.docx`, os scripts e os experimentos na cópia recebida. A sessão fica encerrada enquanto o grupo aguarda o retorno da revisão. Depois de incorporar os ajustes acordados, seguir o plano em `atualizacoes/PLANO_FECHAMENTO_E6.md` para o protótipo, a seção 9 e o pacote final. João Victor fica responsável pelos slides.

**Retorno da revisão — Gabriel Lineker (`GabrielLineker`).** Gianlucca Paiva validou o material. Os scripts da E6 foram executados apenas no PostgreSQL 17.12 em Docker. A equipe decidiu manter o índice na base acadêmica. Entre as quatro consultas medidas, a 4 teve a redução mais expressiva, de 6,024 ms para 1,471 ms na mediana. As consultas 3, 7 e 12 não tiveram ganho de tempo comparável. O grupo optou por preservar o banco ativo diante do benefício observado em um cenário específico e do custo de manter um índice adicional nas escritas. Nenhum script da E6 foi aplicado ao Supabase de produção.

**Empacotamento do protótipo — Gabriel Lineker (`GabrielLineker`).** O frontend de `2a493fa` foi copiado para `atualizacoes/grupo24/app/`. A cópia traz a configuração pública do Supabase, o link da Vercel e campos em branco para duas contas discentes e duas docentes. Em diretório limpo, passaram `npm ci`, `tsc -b --noEmit`, o build e os 144 testes. O Edge abriu as telas de login local e da Vercel. O Compose acadêmico carregou 200.006 entregas e passou nas verificações de integridade e nos sete casos de gatilho. Falta informar contas, turma e atividade e conferir a consulta e a inserção autenticadas.
