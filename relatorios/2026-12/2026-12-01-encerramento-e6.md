# Encerramento da sessão — E6/DCC060

**Autor** — Gabriel Lineker (`GabrielLineker`)  
**Data** — 01/12/2026

## Estado ao encerrar

- A devolutiva da E5 foi incorporada aos SQLs e ao relatório consolidado. O PDF final de 28 páginas está em `atualizacoes/grupo24/relatorio_final.pdf` e preserva o Apêndice A original.
- O roteiro em `atualizacoes/ROTEIRO_APRESENTACAO_E6.md` prevê **15 minutos em 07/12**, sem divisão de falas. A sequência cobre DER, gatilhos RN07 e RN12, comparação das consultas 4 e 12 para os índices, demonstrações ao vivo e três minutos de arguição.
- O contêiner fixo `nexusclass-grupo24` foi validado com PostgreSQL 17.12, banco `grupo24` e 200.006 entregas. No SQLTools, usar **NexusClass Grupo 24**, em `127.0.0.1:5434`. As consultas **4 e 6** retornaram duas e três linhas. O Compose também foi validado em volume vazio e aplica os SQLs automaticamente. [Validação do pacote e do Docker](2026-12-01-validacao-pacote-e6.md)
- Para o protótipo, Lia alterna entre as salas E6 e E7 para mostrar a consulta parametrizada. A primeira inserção fica reservada na Sala E6, na atividade **Apresentação E6 - entrega ao vivo**. Para ensaiar, usar **Ensaio E6 - entrega de teste**. Os acessos permanecem no Markdown local de demonstração.

## Quando os slides chegarem

1. Cruzar os slides com o roteiro e ajustar a ordem, as transições e o tempo conforme o conteúdo real. Identificar em quais slides aparecem o DER, os casos aceito e barrado dos gatilhos e os planos antes/depois das consultas 4 e 12. Manter espaço para as duas demonstrações e a arguição.
2. Ensaiar a troca do slide para o SQLTools e depois para a Vercel. Confirmar `grupo24` antes de executar as consultas 4 e 6. Usar a atividade de ensaio para preservar a primeira inserção ao vivo.
3. Fechar `grupo24_E6.zip` com `relatorio_final.pdf`, `slides.pdf` e os demais arquivos consolidados, conforme o enunciado específico do Classroom. O texto indica **11/12** para relatório e código, enquanto o campo da atividade mostra **06/12 às 23h59**. A finalidade do campo de 06/12 ficou para confirmação.
