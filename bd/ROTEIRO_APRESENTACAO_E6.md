# Roteiro da apresentação E6 — NexusClass

**Autor** — Gabriel Lineker (`GabrielLineker`)  
**Grupo 24 · DCC060 · 07/12/2026 · 18h15–18h30 · Sala S304**

| Horário | Ação | Fechamento |
|---|---|---|
| 18h15–18h16 | Situar o problema e o recorte. | “Vamos mostrar como o banco organiza essas relações.” |
| 18h16–18h18 | Abrir o DER e apontar os vínculos de matrícula e docência. | “Esses vínculos também alimentam as consultas e precisam respeitar a escola.” |
| 18h18–18h21 | Abrir o SQLTools e executar as consultas 4 e 6. | “Vimos como consultar os dados. Agora vamos tentar gravar um vínculo inválido.” |
| 18h21–18h23 | Executar o caso RN12 e mostrar o bloqueio. | “Na consulta de pendências, também medimos o custo de localizar as entregas.” |
| 18h23–18h25 | Mostrar os planos antes e depois da consulta 4. | Encerrar após explicar a troca de índice e o resultado medido. |
| 18h25–18h30 | Responder às perguntas e liberar a estação. | Qualquer integrante pode ser chamado. |

## Contexto e recorte

O NexusClass centraliza tarefas que costumam ficar espalhadas entre ferramentas, como avisos, entrega de atividades e dúvidas. O recorte da apresentação é o banco das salas virtuais. Uma escola reúne turmas. Professores publicam atividades e alunos entregam trabalhos e registram dúvidas. Folha de pagamento, secretaria acadêmica e transmissão de aulas ficam fora desse recorte.

## Modelo de dados

Abra o [DER](../atualizacoes/grupo24/der.png) e siga **Escola → Turma → Atividade → Entrega**. Depois aponte `aluno_turma` e `professor_turma`.

- **Decisão de modelagem escolhida para destacar.** Matrícula e docência são relações entre pessoas e turmas. Há vários alunos e professores em uma turma e uma pessoa pode se vincular a várias turmas. As tabelas associativas representam esses pares. A matrícula ainda guarda a situação do vínculo, como ativa ou cancelada.
- **Integridade dos vínculos.** As FKs ligam cada vínculo aos registros de origem. A escola do perfil e a da turma vêm dessas respectivas relações. A RN12 verifica a coerência entre elas ao inserir ou alterar o vínculo, sem duplicar a escola nas tabelas intermediárias.
- **Entrega.** Uma entrega identifica uma atividade e um aluno. A unicidade do par impede duas entregas distintas para o mesmo aluno na mesma atividade. Esse par também explica a existência do índice original associado à restrição de unicidade.

## Consultas ao vivo

Use [01_consultas_ao_vivo.sql](01_consultas_ao_vivo.sql). Confira a conexão `grupo24` antes de começar.

1. **Consulta 4 — O que Alberto ainda precisa entregar na DCC000?** A consulta externa lista as atividades da turma. A subconsulta identifica as atividades já entregues por Alberto e o `NOT IN` exclui essas atividades da lista. Mostre as **duas linhas** restantes. A consulta atende à exigência de usar agregação ou subconsulta.
2. **Consulta 6 — Quais dúvidas foram registradas na DCC000 e quem as respondeu?** A junção interna com turma limita o recorte à DCC000. O `LEFT JOIN` com o perfil do professor mantém a dúvida mesmo sem correspondência. Mostre as **três linhas**, com professor nulo em uma delas.

Para a arguição, um `INNER JOIN` com professor descartaria a dúvida sem resposta. Na 4, a coluna de atividade nas entregas é obrigatória. Se a subconsulta pudesse retornar `NULL`, a lógica de três valores do SQL poderia impedir que `NOT IN` retornasse as pendências esperadas.

## Gatilho ao vivo — RN12

Rode [02_gatilho_rn12_ao_vivo.sql](02_gatilho_rn12_ao_vivo.sql) inteiro. O primeiro vínculo docente é aceito. O segundo tenta vincular o mesmo professor a uma turma de outra escola. Mostre a mensagem com `23514` e a identificação da regra no script. O rollback desfaz o vínculo aceito.

A regra compara valores de `perfil` e `turma`. As FKs existentes garantem a existência dos registros. Um `CHECK` comum na tabela de vínculo não consulta as duas tabelas. O gatilho `BEFORE INSERT OR UPDATE` usa essa comparação para barrar a gravação, inclusive quando a operação parte diretamente de SQL. A função é reaproveitada em matrícula e docência. Sua verificação ocorre nas gravações dessas relações. Alterações na escola de registros já vinculados exigiriam cobertura própria.

Para a arguição, a **RN07** compara o instante da entrega com o prazo em `atividade`. Ela grava o horário e a condição de atraso. Uma avaliação posterior que apenas atualiza nota e feedback preserva ambos. [Implementação oficial](../atualizacoes/grupo24/sql/06_triggers.sql) · [Sete cenários de verificação](../atualizacoes/grupo24/sql/06_verificacao_triggers.sql)

## Índice — leitura dos planos

Abra os recortes **Consulta 4 — Antes** e **Consulta 4 — Depois** dos [experimentos](../atualizacoes/grupo24/sql/experimentos.md). Para reproduzir os planos no ensaio, use [03_indice_explain.sql](03_indice_explain.sql).

1. A subconsulta da 4 procura as entregas por aluno e lê seus IDs de atividade. No índice original do `UNIQUE`, a atividade vem primeiro. No B-tree secundário `(id_aluno, id_atividade)`, as entradas de um aluno formam um intervalo do índice. Isso reduz a leitura necessária para encontrar suas entregas.
2. Aponte o nó de acesso à tabela `entrega_atividade`. Nos dois planos ele é `Index Only Scan`. O nome muda de `uq_entrega_atividade_aluno` para `idx_entrega_atividade_aluno_atividade`. Os buffers em cache desse nó passaram de **989 para 4** no experimento.
3. Aponte o custo total estimado, **5903,58 → 431,69**, e a mediana do tempo real da consulta, **6,024 → 1,471 ms**. Custo é uma unidade do planejador. Tempo é medido em milissegundos e pode variar nas execuções do dia. A mediana é de cinco execuções por condição após aquecimento, com **200.006 entregas**.

Para a arguição, a consulta **12** manteve `Seq Scan`. Ela agrega notas de todas as entregas por aluno, sem filtro seletivo por aluno, e precisa da coluna `nota`, ausente do índice. O índice secundário ocupa espaço e tem custo de manutenção em escritas. O benefício medido na 4 justifica seu uso para esse tipo de acesso.

## Conferência da entrega e apoio à arguição

- [Relatório consolidado](../atualizacoes/grupo24/relatorio_final.pdf), incluindo as seções de gatilhos, índices e protótipo, e [modelo v3](../atualizacoes/modelo_trabalho_v3.pdf).
- O protótipo demonstra a consulta parametrizada ao alternar entre turmas e o registro de uma entrega no Supabase. Os acessos e a atividade reservada estão no [guia local de demonstração](../atualizacoes/ACESSOS_DEMONSTRACAO_E6.md). Os cinco blocos da exposição seguem o aviso da apresentação.
- A pasta acadêmica reúne esquema, carga, verificações, consultas, visões, gatilhos, índices, experimentos, DER, álgebra, Compose e protótipo. Os slides e a montagem do ZIP de submissão são conferências separadas do ensaio.
