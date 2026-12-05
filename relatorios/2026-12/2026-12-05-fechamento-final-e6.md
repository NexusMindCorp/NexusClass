# Fechamento da validação final da E6/DCC060

**Autor** — Gabriel Lineker (`GabrielLineker`)  
**Data** — 05/12/2026

## Estado da entrega

- A pasta `atualizacoes/grupo24/` reúne o relatório consolidado de 28 páginas, os slides finais de 12 páginas, o DER em PNG, a fonte Draw.io, as dez consultas em álgebra, os SQLs, os experimentos e o protótipo. As consultas 4 e 6 dos slides coincidem com os scripts de apresentação e com o SQL oficial.
- O [roteiro](../../bd/ROTEIRO_APRESENTACAO_E6.md) acompanha a ordem do PDF atual e reserva dois minutos para demonstrar a consulta por turma e a primeira inserção de uma entrega. Os [comandos de terminal](../../bd/COMANDOS_TERMINAL_E6.md) permitem mostrar o bloqueio da RN12 e os dois planos no PowerShell se a saída do SQLTools não aparecer.
- O LEIAME do protótipo aponta para `app/ACESSO_AVALIACAO.md` e indica o fluxo com a conta de aluna e a atividade de ensaio. Os fluxos da E6 usam as permissões dos perfis de avaliação.

## Evidências

- PostgreSQL 17.12 inicializado por Compose em um volume novo. No contêiner fixo `nexusclass-grupo24`, em `127.0.0.1:5434`, a consulta 4 retornou duas atividades pendentes e a 6 retornou três dúvidas, uma sem professor. Os sete cenários do verificador de gatilhos passaram. A RN12 aceitou o vínculo válido, barrou o inválido com `23514` e desfez a demonstração.
- O `EXPLAIN ANALYZE` no contêiner fixo usou `Index Only Scan` nos dois planos e confirmou a troca para o índice secundário. Após o `ROLLBACK`, o índice estava presente e o banco mantinha 200.006 entregas. No volume novo, o planejador também usou o índice novo, via bitmap. Os slides conservam as medições do experimento registrado.
- A instalação limpa do protótipo, o build e os 144 testes em 19 arquivos passaram. Os dois perfis de avaliação autenticaram na Vercel, e a Lia também entrou na cópia local via Vite. A consulta autenticada retornou atividades nas salas E6 e E7. A atividade reservada permaneceu disponível para o primeiro envio. A validação hospedada foi feita em leitura.

## Ponto de retomada

Apresentação reservada para 07/12, das 18h15 às 18h30, na sala S304. Abrir o SQLTools conectado a `grupo24` e deixar a Vercel autenticada como Lia. A montagem e o envio de `grupo24_E6.zip` ficam com Gabriel. Usar os PDFs com os nomes do enunciado específico, incluir as fontes e os scripts das etapas anteriores e levar o guia de avaliação junto ao app. O guia privado da equipe fica fora do pacote.
