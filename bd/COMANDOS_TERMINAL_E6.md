# Comandos da E6 no terminal

**Atualização do link — Gabriel Lineker (`GabrielLineker`).**

[Abrir o protótipo NexusClass na Vercel](https://nexus-class-two.vercel.app/)

Para abrir o protótipo pelo PowerShell:

```powershell
Start-Process 'https://nexus-class-two.vercel.app/'
```

Abrir o **PowerShell na raiz do NexusClass**, com o contêiner `nexusclass-grupo24` em execução.

## Gatilho RN12

```powershell
Get-Content -Raw -Encoding UTF8 bd/02_gatilho_rn12_ao_vivo.sql |
    docker exec -i nexusclass-grupo24 psql -X -U postgres -d grupo24 -v ON_ERROR_STOP=1 -f -
```

Mostrar os dois avisos `NOTICE`, com o vínculo aceito e o bloqueio `23514`, seguidos de `ROLLBACK`.

## Índice da consulta 4

```powershell
Get-Content -Raw -Encoding UTF8 bd/03_indice_explain.sql |
    docker exec -i nexusclass-grupo24 psql -X -U postgres -d grupo24 -v ON_ERROR_STOP=1 -f -
```

Mostrar os dois blocos `QUERY PLAN`. O primeiro usa `uq_entrega_atividade_aluno`. O segundo usa `idx_entrega_atividade_aluno_atividade`, restaurado pelo `ROLLBACK` entre os planos.
