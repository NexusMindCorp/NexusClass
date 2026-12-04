# Testes para a apresentação da DCC061

Abra o terminal do VS Code na raiz do NexusClass, com as dependências instaladas. Para os comandos deste guia, basta usar o terminal. O navegador, o servidor da aplicação e o Docker podem ficar fechados.

Priorize a **Facade** na demonstração pelo código-fonte. Use **Gemini Adapter e Bot Factory** como segundo exemplo e deixe **Utils** como reserva. Abra a implementação e a spec do exemplo que for mostrar. Os hooks servem para localizar a chamada e podem ficar fechados quando a explicação começar pela implementação.

## Facade de entrega

**Abas para abrir** — [EntregaAtividadeFacade.ts](../src/patterns/facade/EntregaAtividadeFacade.ts), [entregaAtividadeFacade.spec.ts](../testes/patterns/facade/entregaAtividadeFacade.spec.ts). Para mostrar de onde vem a chamada, abra também [useEntregas.ts](../src/hooks/EntregasHooks/useEntregas.ts).

Mostre a chamada pelo hook e a sequência upload → UPSERT → remoção do arquivo antigo.

**Spec completa**

```powershell
npm run test:run -- --dir testes "testes/patterns/facade/entregaAtividadeFacade.spec.ts"
```

**Ordem do reenvio**

```powershell
npm run test:run -- --dir testes "testes/patterns/facade/entregaAtividadeFacade.spec.ts" -t "executar UPSERT antes"
```

**Compensação em caso de falha**

```powershell
npm run test:run -- --dir testes "testes/patterns/facade/entregaAtividadeFacade.spec.ts" -t "deve compensar"
```

## Gemini Adapter

**Abas para abrir** — [GeminiAdapter.ts](../src/patterns/adapter/GeminiAdapter.ts), [geminiAdapter.spec.ts](../testes/patterns/adapter/geminiAdapter.spec.ts). Para mostrar de onde vem a chamada, abra também [useChatBot.ts](../src/hooks/botsHooks/useChatBot.ts).

Mostre como o Adapter encapsula o SDK e como o teste simula um erro 503.

**Spec completa**

```powershell
npm run test:run -- --dir testes "testes/patterns/adapter/geminiAdapter.spec.ts"
```

**Nova tentativa após erro 503**

```powershell
npm run test:run -- --dir testes "testes/patterns/adapter/geminiAdapter.spec.ts" -t "retry com backoff exponencial"
```

## Bot Factory

**Abas para abrir** — [BotFactory.ts](../src/patterns/factory/BotFactory.ts), [botFactory.spec.ts](../testes/patterns/factory/botFactory.spec.ts).

Mostre onde a Factory concentra a configuração de Tigreso e Falcão.

**Spec completa**

```powershell
npm run test:run -- --dir testes "testes/patterns/factory/botFactory.spec.ts"
```

## Utils

**Abas para abrir** — [utils.ts](../src/lib/utils.ts), [utils.spec.ts](../testes/lib/utils.spec.ts).

Use `comparaDataHj` como exemplo opcional de análise de valor limite.

**Spec completa**

```powershell
npm run test:run -- --dir testes "testes/lib/utils.spec.ts"
```

**Análise de valor limite**

```powershell
npm run test:run -- --dir testes "testes/lib/utils.spec.ts" -t "Análise de Valor Limite"
```

## Execução conjunta

**Quatro specs da apresentação**

```powershell
npm run test:run -- --dir testes "testes/patterns/facade/entregaAtividadeFacade.spec.ts" "testes/patterns/adapter/geminiAdapter.spec.ts" "testes/patterns/factory/botFactory.spec.ts" "testes/lib/utils.spec.ts"
```

**Suíte principal (19 arquivos, 144 testes)**

```powershell
npm run test:run -- --dir testes
```

**Suíte principal com cobertura**

```powershell
npm run test:coverage -- --dir testes
```

O argumento `--dir testes` limita a execução à pasta principal. Na última conferência, passaram 64 testes nas quatro specs e 144 na suíte principal.

## Papel das ferramentas

| Ferramenta | Uso no NexusClass |
|---|---|
| Vitest | Executa as specs, avalia as asserções e controla dublês e relógios. |
| React Testing Library e jsdom | A Testing Library exercita hooks e componentes dentro do Vitest. O jsdom fornece um DOM simulado. |
| V8 | Mede cobertura de código em `src/lib` e `src/patterns` quando solicitada. |
| SQL, PostgreSQL e Supabase no Docker | Verificam integridade e autorização em um banco local preparado. Os 16 casos SQL têm execução própria. |
| Navegador e Playwright | Playwright é a ferramenta citada para automação no navegador. O reteste documentado de reenvio e avaliação usou a SPA em ambiente funcional, com conferência no banco. |

[Versão rápida em TXT](cmd-testes.txt)
