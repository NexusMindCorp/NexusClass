# Devolutiva da E5/DCC060

**Autor** — Gabriel Lineker (`GabrielLineker`)

A consulta 2 passou a demonstrar junção interna com `ON`, condição no `WHERE`, `USING` e `NATURAL JOIN`. As 13 perguntas receberam anotações dos recursos SQL. O resumo docente agrupa as entregas por atividade e usa `LEFT JOIN` para incluir atividades ainda sem entrega.

No PostgreSQL 17.12 em Docker, as quatro variantes da consulta 2 retornaram as mesmas três linhas. A comparação bidirecional com `EXCEPT ALL` confirmou a equivalência na carga. A demonstração retornou duas turmas para Alice e duas atividades para Pietro. A consulta ao catálogo confirmou a atualização automática apenas em `auth_perfil`. A edição afetou uma linha e a biografia de Alice voltou ao valor original após o rollback.

Os arquivos da entrega ficam em `atualizacoes/grupo24/`. Foram sincronizados os scripts, as seções 6 e 7.1 do DOCX e o PDF. As consultas medidas na seção 8 permaneceram iguais. O ensaio, os slides e o ZIP de submissão seguem no roteiro da E6.
