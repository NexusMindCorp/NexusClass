# Preparação da apresentação E6/DCC060

**Autor** — Gabriel Lineker (`GabrielLineker`)  
**Data** — 04/12/2026

- Reserva confirmada pelo representante para 07/12, 18h15–18h30, sala S304. O [roteiro](../../bd/ROTEIRO_APRESENTACAO_E6.md) segue os cinco blocos do aviso, com dez minutos de exposição e cinco para perguntas e troca de equipe.
- O [índice de preparação](../../bd/README.md) reúne o DER, os comandos e os planos registrados. O roteiro anterior foi movido de `atualizacoes/` para `bd/`. O guia local de acessos aponta para o destino novo.
- O contêiner acadêmico `nexusclass-grupo24` foi iniciado com seu volume existente. As consultas 4 e 6 retornaram duas e três linhas. Os sete casos do verificador oficial passaram e o script de apresentação confirmou o bloqueio `23514` da RN12.
- O `EXPLAIN ANALYZE` da consulta 4 confirmou a troca de índice, com custo estimado de 5903,58 para 431,69. O índice voltou após o rollback e a tabela manteve as 200.006 entregas. Os tempos usados no roteiro seguem as medianas do experimento consolidado.
- Para o próximo ensaio, cruzar a ordem dos slides com o roteiro e cronometrar as transições entre DER, SQLTools e planos. O protótipo está previsto como apoio à arguição.
