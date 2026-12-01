# E6/DCC060 — Gatilhos e índices

**Autor:** Gabriel Lineker (`GabrielLineker`)

A cópia acadêmica local em `atualizacoes/grupo24/` recebeu `sql/06_triggers.sql`, `sql/06_verificacao_triggers.sql`, `sql/07_indices.sql` e `sql/experimentos.md`.

- PostgreSQL 17.12 isolado. Scripts 01 a 06 executados em ordem, com 13 casos declarativos e sete casos de gatilhos. A RN07 registrou atraso e preservou a submissão na avaliação. A RN12 aceitou vínculos da mesma escola e barrou vínculos entre escolas distintas. Após o rollback permaneceram 200.006 entregas.
- B-tree em `entrega_atividade (id_aluno, id_atividade)`. A consulta 4 passou de 6,024 ms para 1,471 ms na mediana. A 7 trocou de índice sem ganho de tempo observado. A 12 manteve a leitura sequencial.
- Revisão do SQL acadêmico. As funções usam nomes de tabela qualificados e executam com os privilégios do chamador. Os scripts de instalação verificam a presença de Supabase Auth para evitar aplicação acidental nesse ambiente.
- O Docker Desktop precisou ser iniciado e o acesso ao daemon exigiu elevação. O servidor Vite respondeu em 5173. O Supabase Auth retornou HTTP 400 nas tentativas com os perfis locais DCC000. A validação acadêmica foi concluída no contêiner.

**Relatório acadêmico.** Foram incorporadas as seções 7.2, 7.3 e 8 ao DOCX, com complementação da linha existente de uso do Codex no Apêndice A. A seção 9 registra o fluxo previsto e depende do protótipo para receber os trechos de código.

**Envio para revisão — Gabriel Lineker (`GabrielLineker`).** Gabriel enviou a cópia de `atualizacoes/` a Gianlucca Paiva e removeu o ZIP de revisão da raiz local após o envio. João Victor ficou responsável pelos slides.

**Retorno da revisão — Gabriel Lineker (`GabrielLineker`).** Gianlucca Paiva validou o material. Os scripts da E6 foram executados apenas no PostgreSQL 17.12 em Docker. A equipe decidiu manter o índice na base acadêmica. Entre as quatro consultas medidas, a 4 teve a redução mais expressiva, de 6,024 ms para 1,471 ms na mediana. As consultas 3, 7 e 12 não tiveram ganho de tempo comparável. O grupo optou por preservar o banco ativo diante do benefício observado em um cenário específico e do custo de manter um índice adicional nas escritas. Nenhum script da E6 foi aplicado ao Supabase de produção.

**Empacotamento do protótipo — Gabriel Lineker (`GabrielLineker`).** O frontend de `2a493fa` foi copiado para `atualizacoes/grupo24/app/`. A cópia traz a configuração pública do Supabase, o link da Vercel e campos em branco para duas contas discentes e duas docentes. Em diretório limpo, passaram `npm ci`, `tsc -b --noEmit`, o build e os 144 testes. O Edge abriu as telas de login local e da Vercel. O Compose acadêmico carregou 200.006 entregas e passou nas verificações de integridade e nos sete casos de gatilho. Falta informar contas, turma e atividade e conferir a consulta e a inserção autenticadas.

**Conferência da E6 — Gabriel Lineker (`GabrielLineker`).** A seção 9 foi atualizada com o cliente Supabase, a consulta por turma e o envio de entrega. Os quatro logins funcionaram e os papéis conferiram. O Professor 1 e o Aluno 1 retornaram vínculos e atividades em leitura autenticada. O Professor 2 e o Aluno 2 entraram, mas não retornaram vínculos elegíveis na consulta. A inserção fica para o ensaio com uma atividade sem entrega anterior.

**Encerramento — Gabriel Lineker (`GabrielLineker`).** O DOCX e o PDF foram conferidos e nomeados como `relatorio_final`. O ZIP de revisão para Gianlucca Paiva foi gerado com 196 arquivos e passou na verificação de integridade. As devolutivas de E1 a E4 já foram tratadas. A retomada da devolutiva da E5 está em `atualizacoes/DEVOLUTIVA_E5.md`. Restam os slides de João Victor, o ensaio da inserção e das duas consultas e a montagem do ZIP de submissão.

**Atualização em 01/12 — Gabriel Lineker (`GabrielLineker`).** O arquivo local da devolutiva foi removido após a incorporação das correções. O histórico da execução está no [relatório da E5](../2026-12/2026-12-01-devolutiva-e5.md) e o ponto de retomada vigente está na [validação do pacote E6](../2026-12/2026-12-01-validacao-pacote-e6.md).
