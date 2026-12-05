# Apresentação de Banco de Dados — Grupo 24

**Autor** — Gabriel Lineker (`GabrielLineker`)

**07/12/2026, 18h15–18h30, sala S304.** Os primeiros 10 minutos são de exposição. Os 5 finais ficam para perguntas e troca de equipe.

| Abra | Para quê |
|---|---|
| [Roteiro e notas de estudo](ROTEIRO_APRESENTACAO_E6.md) | Cronograma, falas, motivações e arguição |
| [Comandos no terminal](COMANDOS_TERMINAL_E6.md) | Copiar e executar o gatilho ou o índice pelo PowerShell |
| [DER](../atualizacoes/grupo24/der.png) | Modelo de dados |
| [01 — Consultas](01_consultas_ao_vivo.sql) | Consultas 4 e 6 |
| [02 — Gatilho](02_gatilho_rn12_ao_vivo.sql) | Vínculo aceito e bloqueio da RN12 |
| [03 — Índice](03_indice_explain.sql) | Reproduzir os dois planos da consulta 4 durante o ensaio |
| [Planos registrados](../atualizacoes/grupo24/sql/experimentos.md) | Recortes da consulta 4 para mostrar na apresentação |
| [Relatório final](../atualizacoes/grupo24/relatorio_final.pdf) | Referência para a arguição |

## Preparar o banco e ensaiar

1. Na raiz do projeto, execute `docker compose -f atualizacoes/grupo24/compose.yaml up -d --wait`.
2. No SQLTools, escolha **NexusClass Grupo 24**, em `127.0.0.1:5434`, banco `grupo24`. Execute `SELECT current_database();` e confira o nome antes de seguir.
3. No arquivo 01, selecione e execute cada consulta separadamente. A 4 deve retornar duas linhas. A 6 deve retornar três, uma com professor nulo.
4. Execute o arquivo 02 inteiro na mesma sessão. Abra o painel de mensagens para mostrar o vínculo aceito, o bloqueio com `23514` e o `ROLLBACK`.
5. No ensaio, execute o arquivo 03 inteiro na mesma sessão. Ele remove o índice secundário dentro de uma transação, mede o plano, restaura o índice com `ROLLBACK` e mede de novo. Se interromper o script antes do rollback, execute `ROLLBACK;` na mesma sessão. Deixe os dois planos registrados da consulta 4 abertos para a apresentação.

Para validar os três arquivos pelo PowerShell na raiz do projeto:

```powershell
$OutputEncoding = [System.Text.UTF8Encoding]::new($false)
Get-ChildItem bd -Filter '*.sql' | Sort-Object Name | ForEach-Object {
    Get-Content -Raw -Encoding UTF8 -LiteralPath $_.FullName |
        docker exec -i nexusclass-grupo24 psql -X -U postgres -d grupo24 -v ON_ERROR_STOP=1 -f -
    if ($LASTEXITCODE -ne 0) { throw "Falha em $($_.Name)" }
}
```

## Último ensaio técnico

Em 04/12/2026, os três arquivos passaram no contêiner `nexusclass-grupo24`. A consulta 4 retornou duas linhas e a 6 retornou três, uma com professor nulo. A RN12 aceitou o vínculo válido, barrou o inválido com `23514` e executou o rollback. A comparação apresentou os dois índices esperados. Depois do rollback, o índice secundário estava presente e o banco continuava com 200.006 entregas.
