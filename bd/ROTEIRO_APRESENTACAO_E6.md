# Roteiro da apresentação E6 — NexusClass

**Autor** — Gabriel Lineker (`GabrielLineker`)  
**Grupo 24 · DCC060 · 07/12/2026 · 18h15–18h30 · Sala S304**

Abra o [PDF de apresentação](../atualizacoes/grupo24/slides.pdf). A numeração abaixo segue as páginas do PDF.

| Horário | Slides | Ação |
|---|---|---|
| 18h15–18h16 | 1–3 | Apresentar a equipe, o problema e o recorte. |
| 18h16–18h17min30 | 4 | Explicar no DER a decisão de modelar matrícula e docência como vínculos. |
| 18h17min30–18h20 | 5–6 | Abrir o SQLTools e executar ao vivo as consultas 4 e 6, uma de cada vez. |
| 18h20–18h21min30 | 7 | Executar o script da RN12 e mostrar o vínculo aceito e o bloqueio. |
| 18h21min30–18h23 | 8–10 | Mostrar o resultado do comparativo e apontar o nó de acesso às entregas nos dois planos. |
| 18h23–18h25 | 11–12 | Alternar as turmas na Vercel, registrar uma entrega e voltar ao slide de encerramento. |
| 18h25–18h30 | 12 | Responder às perguntas e liberar a estação. Qualquer integrante pode ser chamado. |

## Antes de apresentar

- Deixe o SQLTools conectado a **NexusClass Grupo 24** (`127.0.0.1:5434`, banco `grupo24`), com os scripts 01 e 02 abertos. Confirme a conexão com `SELECT current_database();`.
- Abra o [NexusClass na Vercel](https://nexus-class-two.vercel.app/) e deixe a sessão autenticada como **Lia** (`lia@nexus.com`). Confirme que a aba **Atividades** mostra as salas E6 e E7 e deixe um arquivo pequeno pronto para anexar.
- Preserve o primeiro envio em **Apresentação E6 - entrega ao vivo**. Para ensaiar a submissão, use **Ensaio E6 - entrega de teste**.

## Contexto e recorte

O NexusClass centraliza tarefas que costumam ficar espalhadas entre ferramentas, como avisos, entrega de atividades e dúvidas. O recorte da apresentação é o banco das salas virtuais. Uma escola reúne turmas. Professores publicam atividades e alunos entregam trabalhos e registram dúvidas. Folha de pagamento, secretaria acadêmica e transmissão de aulas ficam fora desse recorte.

## Modelo de dados

No slide 4, siga **Escola → Turma → Atividade → Entrega**. Depois aponte os vínculos de matrícula e docência. Deixe o [DER em tamanho original](../atualizacoes/grupo24/der.png) aberto caso seja preciso ampliar algum detalhe.

- **Decisão de modelagem escolhida para destacar.** Matrícula e docência são relações entre pessoas e turmas. Há vários alunos e professores em uma turma e uma pessoa pode se vincular a várias turmas. As tabelas associativas representam esses pares. A matrícula ainda guarda a situação do vínculo, como ativa ou cancelada.
- **Integridade dos vínculos.** As FKs ligam cada vínculo aos registros de origem. A escola do perfil e a da turma vêm dessas respectivas relações. A RN12 verifica a coerência entre elas ao inserir ou alterar o vínculo, sem duplicar a escola nas tabelas intermediárias.
- **Entrega.** Uma entrega identifica uma atividade e um aluno. A unicidade do par impede duas entregas distintas para o mesmo aluno na mesma atividade. Esse par também explica a existência do índice original associado à restrição de unicidade.

## Consultas ao vivo

Use [01_consultas_ao_vivo.sql](01_consultas_ao_vivo.sql). Confira a conexão `grupo24` antes de começar.

1. **Consulta 4 — O que Alberto ainda precisa entregar na DCC000?** A consulta externa lista as atividades da turma. A subconsulta identifica as atividades já entregues por Alberto e o `NOT IN` exclui essas atividades da lista. Mostre as **duas linhas** restantes. A consulta atende à exigência de usar agregação ou subconsulta.
2. **Consulta 6 — Quais dúvidas foram registradas na DCC000 e quem as respondeu?** A junção interna com turma limita o recorte à DCC000. O `LEFT JOIN` com o perfil do professor mantém a dúvida mesmo sem correspondência. Mostre as **três linhas**, com professor nulo em uma delas.

### Como ler a consulta 4

1. **Defina as atividades candidatas.** `FROM atividade ati` parte de todas as atividades. O `INNER JOIN turma t` associa cada uma à sua turma por `id_turma`. O filtro `t.codigo_acesso = 'DCC000'` delimita o universo de atividades da pergunta.
2. **Descubra o que já foi entregue.** A subconsulta parte de `entrega_atividade ea` e liga `ea.id_aluno` à chave do perfil. A junção exige o papel de aluno e o filtro `p.nome = 'Alberto'` seleciona o aluno da carga. A subconsulta devolve os IDs das atividades entregues. Ela é independente da consulta externa, pois usa apenas os próprios aliases.
3. **Calcule o que falta.** `ati.id_atividade NOT IN (...)` retira das candidatas os IDs já entregues. O `SELECT` devolve ID, título, descrição e prazo. `ORDER BY ati.data_entrega ASC` coloca os prazos mais próximos primeiro.

**E se houver dois alunos chamados Alberto?** A busca por nome reuniria as entregas dos dois. O nome é suficiente para a carga do exercício. Em uma tela com usuário identificado, o ID do perfil permite consultar uma pessoa específica.

**Por que o `NOT IN` funciona aqui?** `entrega_atividade.id_atividade` é obrigatório. Se a subconsulta pudesse devolver `NULL`, a comparação com um ID ausente da lista poderia resultar em desconhecido e o `WHERE` descartaria a linha. Uma alternativa seria um `NOT EXISTS` correlacionado pelo ID da atividade.

### Como ler a consulta 6

1. **Comece pelas dúvidas.** `FROM duvida duv` define os registros a preservar. O `INNER JOIN turma t` e o filtro de código selecionam as dúvidas da DCC000.
2. **Busque o professor quando houver vínculo.** O `LEFT JOIN perfil p` procura o perfil cujo ID corresponde a `duv.id_professor` e cujo papel é professor. A condição de papel fica no `ON`, então a linha de dúvida sobrevive quando nenhum professor casa com a condição, com `p.nome` nulo.
3. **Organize a resposta.** O `SELECT` mostra assunto, descrição, resposta e nome do professor. `ORDER BY duv.created_at, duv.id_duvida` usa a data de criação e desempata por ID.

**O que mudaria com `INNER JOIN` ou com o filtro de papel no `WHERE`?** Nos dois casos, a dúvida sem professor seria descartada. Com o filtro no `WHERE`, a linha preservada pelo `LEFT JOIN` tem papel nulo e a condição `p.role = 'professor'` fica desconhecida.

## Gatilho ao vivo — RN12

Rode [02_gatilho_rn12_ao_vivo.sql](02_gatilho_rn12_ao_vivo.sql) inteiro. O primeiro vínculo docente é aceito. O segundo tenta vincular o mesmo professor a uma turma de outra escola. Mostre a mensagem com `23514` e a identificação da regra no script. O rollback desfaz o vínculo aceito.

A regra compara valores de `perfil` e `turma`. As FKs existentes garantem a existência dos registros. Um `CHECK` comum na tabela de vínculo não consulta as duas tabelas. O gatilho `BEFORE INSERT OR UPDATE` usa essa comparação para barrar a gravação, inclusive quando a operação parte diretamente de SQL. A função é reaproveitada em matrícula e docência. Sua verificação ocorre nas gravações dessas relações. Alterações na escola de registros já vinculados exigiriam cobertura própria.

Para a arguição, a **RN07** compara o instante da entrega com o prazo em `atividade`. Ela grava o horário e a condição de atraso. Uma avaliação posterior que apenas atualiza nota e feedback preserva ambos. [Implementação oficial](../atualizacoes/grupo24/sql/06_triggers.sql) · [Sete cenários de verificação](../atualizacoes/grupo24/sql/06_verificacao_triggers.sql)

### Como justificar os gatilhos

- **Por que validar no banco?** A RN12 precisa consultar a escola em dois registros referenciados. Com as FKs do esquema atual, é possível referenciar um perfil e uma turma que existem em escolas diferentes. O gatilho aplica a regra tanto às gravações do aplicativo quanto às feitas diretamente por SQL.
- **Por que `BEFORE` e por linha?** A função recebe a linha proposta em `NEW` e pode barrar aquele vínculo antes de gravá-lo. `TG_TABLE_NAME` indica se o perfil vem de `id_aluno` ou `id_professor`. Se as escolas diferem, a função lança `23514` com a identificação `rn12_escola_vinculo`. Se o vínculo é válido, retorna `NEW`.
- **O que as duas mensagens do teste provam?** A primeira vem depois de um `INSERT` bem-sucedido. A segunda só aparece quando o bloco interno captura a violação com a identificação esperada. O `ROLLBACK` externo desfaz o vínculo aceito e deixa a base pronta para repetir a demonstração.
- **Por que o atraso é registrado na entrega?** A RN07 usa o horário do comando no banco e consulta o prazo da atividade. O atraso só é verdadeiro quando o envio ocorre depois do prazo. Guardar o resultado preserva a condição observada na submissão, inclusive se o professor avaliar a entrega ou prorrogar o prazo depois.

## Índice — leitura dos planos

No slide 8, compare os índices, os buffers, o custo estimado e o tempo mediano. Nos slides 9 e 10, aponte o nó de acesso às entregas em cada plano. Para executar a comparação no ensaio, use [03_indice_explain.sql](03_indice_explain.sql). Os [experimentos](../atualizacoes/grupo24/sql/experimentos.md) reúnem os planos completos e as medições.

1. A subconsulta da 4 procura as entregas por aluno e lê seus IDs de atividade. No índice original do `UNIQUE`, a atividade vem primeiro. No B-tree secundário `(id_aluno, id_atividade)`, as entradas de um aluno formam um intervalo do índice. Isso reduz a leitura necessária para encontrar suas entregas.
2. Aponte o nó de acesso à tabela `entrega_atividade`. Nos dois planos registrados nos slides ele é `Index Only Scan`. O nome muda de `uq_entrega_atividade_aluno` para `idx_entrega_atividade_aluno_atividade`. Os buffers em cache desse nó passaram de **989 para 4** no experimento. Na validação com um volume recém-criado, o PostgreSQL usou o índice novo via `Bitmap Index Scan` seguido de `Bitmap Heap Scan`. Se esse plano aparecer no ensaio, aponte o nome do índice no nó de bitmap e use os slides para explicar as medições registradas.
3. Aponte o custo total estimado, **5903,58 → 431,69**, e a mediana do tempo real da consulta, **6,024 → 1,471 ms**. Custo é uma unidade do planejador. Tempo é medido em milissegundos e pode variar nas execuções do dia. A mediana é de cinco execuções por condição após aquecimento, com **200.006 entregas**.

Para a arguição, a consulta **12** manteve `Seq Scan`. Ela agrega notas de todas as entregas por aluno, sem filtro seletivo por aluno, e precisa da coluna `nota`, ausente do índice. O índice secundário ocupa espaço e tem custo de manutenção em escritas. O benefício medido na 4 justifica seu uso para esse tipo de acesso.

### Como justificar o índice e interpretar o plano

- **Por que B-tree em vez de Hash?** O filtro em entregas é por igualdade em `id_aluno`, então um índice Hash simples poderia ajudar a localizar as linhas. O B-tree composto também disponibiliza `id_atividade`, que a subconsulta precisa devolver. Isso permite o `Index Only Scan` observado. No PostgreSQL 17, Hash atende a igualdade em uma coluna e não oferece esse tipo de leitura. O `Hash Join` que aparece no plano é uma operação de junção e independe do tipo de índice. [Tipos de índice](https://www.postgresql.org/docs/17/indexes-types.html) · [Índices compostos](https://www.postgresql.org/docs/17/indexes-multicolumn.html) · [Index-only scans](https://www.postgresql.org/docs/17/indexes-index-only-scans.html)
- **Por que essa ordem das colunas?** A busca começa pelo aluno, então colocar `id_aluno` primeiro reúne as entradas dele numa faixa da árvore. `id_atividade` vem depois para entregar à subconsulta o valor de que ela precisa. O `UNIQUE (id_atividade, id_aluno)` existente continua garantindo uma entrega por par e favorece buscas que começam pela atividade. O `ORDER BY` da consulta 4 é pelo prazo em `atividade`, por isso o plano ainda tem um `Sort`.
- **Por que pode aparecer `Heap Fetches` em um `Index Only Scan`?** O índice contém os valores necessários, mas o PostgreSQL ainda precisa confirmar se cada linha é visível à transação. Quando o mapa de visibilidade não basta, ele consulta a tabela. [Visibilidade em index-only scans](https://www.postgresql.org/docs/17/indexes-index-only-scans.html)
- **O que o experimento permite afirmar?** Na consulta 4, a troca de índice reduziu os acessos a blocos no nó das entregas e a mediana do tempo total na carga do trabalho. O número de buffers em cache conta acessos a blocos já em memória. Na consulta 7, o custo estimado caiu e a mediana passou de 0,114 para 0,124 ms. Na amostra, a melhoria de tempo ficou demonstrada para a consulta 4.

## Alternativa pelo terminal do VS Code

Se o SQLTools não exibir os avisos ou os planos, abra um terminal **PowerShell** na raiz do NexusClass e execute o comando do bloco correspondente. Os dois usam o contêiner da apresentação e executam o arquivo SQL inteiro na mesma sessão.

**Gatilho RN12.** Mostre no terminal os dois avisos `NOTICE`, o vínculo aceito e o vínculo barrado com `23514`, seguidos de `ROLLBACK`.

```powershell
Get-Content -Raw -Encoding UTF8 bd/02_gatilho_rn12_ao_vivo.sql |
    docker exec -i nexusclass-grupo24 psql -X -U postgres -d grupo24 -v ON_ERROR_STOP=1 -f -
```

**Índice.** Mostre os dois blocos `QUERY PLAN`. Procure `uq_entrega_atividade_aluno` no primeiro e `idx_entrega_atividade_aluno_atividade` no segundo. Deixe o script terminar para que o `ROLLBACK` restaure o índice antes do segundo plano.

```powershell
Get-Content -Raw -Encoding UTF8 bd/03_indice_explain.sql |
    docker exec -i nexusclass-grupo24 psql -X -U postgres -d grupo24 -v ON_ERROR_STOP=1 -f -
```

## Protótipo ao vivo

1. No slide 11, mude para a Vercel, já autenticada como Lia. Em **Atividades**, alterne entre a **Sala E6** e a **Sala E7** e mostre que a lista acompanha a turma selecionada. O ID da turma vai como valor ao filtro `.eq("id_turma", turmaNum)`.
2. Volte à **Sala E6**, abra **Apresentação E6 - entrega ao vivo**, anexe o arquivo e envie. Mostre a confirmação da entrega registrada.
3. Volte ao slide 12 para encerrar e abrir a arguição.

**O que cada ação demonstra?** Na consulta, o SDK recebe o ID da turma como valor separado da seleção de campos. Na inserção, o app envia o arquivo ao Storage e grava a referência na entrega. O par atividade–aluno define se o `upsert` cria uma entrega ou atualiza uma existente, por isso a demonstração usa a atividade reservada para o primeiro envio. Os SQLs da apresentação rodam no PostgreSQL acadêmico local. O protótipo usa o Supabase hospedado.

## Conferência da entrega e apoio à arguição

### Arguição sobre modelagem, consultas e índices

**Revisão para a apresentação de 07/12/2026 — Gabriel Lineker (`GabrielLineker`).** As respostas usam o esquema acadêmico, os gatilhos e os planos de execução registrados.

1. **Como a especialização de Perfil em Aluno, Professor e Master virou tabelas?**

   **Resposta sugerida.** “Usamos uma tabela `perfil`, com os dados comuns e a coluna `role` indicando o papel. Um `CHECK` limita os papéis aceitos. As relações de matrícula e docência têm tabelas próprias porque uma pessoa pode estar vinculada a várias turmas e uma turma pode ter várias pessoas.” A matrícula também guarda a situação do vínculo. [Esquema acadêmico](../atualizacoes/grupo24/sql/01_esquema.sql#L111)

2. **Se eu inserir em `professor_turma` um perfil de aluno da mesma escola diretamente por SQL, a RN12 impede?**

   **Resposta sugerida.** “No esquema acadêmico, a FK confere se o perfil existe e a RN12 compara as escolas. O `CHECK` de `perfil` valida os valores da coluna `role`. A combinação dessas regras permite que um vínculo gravado diretamente por SQL passe com um aluno da mesma escola. Para barrá-lo nesse ponto, seria preciso validar também o papel esperado.” Essa é uma pergunta sobre a integridade no PostgreSQL acadêmico. [Gatilho RN12](../atualizacoes/grupo24/sql/06_triggers.sql#L45)

3. **Por que usar gatilho na RN12? O que acontece se a escola de uma turma mudar depois?**

   **Resposta sugerida.** “Com as FKs atuais, cada referência é validada separadamente. O gatilho compara `perfil.id_escola` e `turma.id_escola` no `INSERT` ou `UPDATE` de matrícula e docência. Uma alteração direta na escola do perfil ou da turma exigiria outra validação para os vínculos existentes. Uma opção declarativa seria carregar `id_escola` no vínculo e criar duas FKs compostas que compartilhem esse valor.” [Gatilho RN12](../atualizacoes/grupo24/sql/06_triggers.sql#L45)

4. **Por que armazenar `atraso` se ele pode ser calculado pelo horário da entrega e pelo prazo?**

   **Resposta sugerida.** “Ele registra a condição no momento do envio, usando o prazo vigente naquele instante. Uma avaliação que altera somente nota e feedback preserva o horário e o atraso. Se o requisito fosse recalcular retroativamente após uma prorrogação, a regra teria de mudar.” [Gatilho RN07](../atualizacoes/grupo24/sql/06_triggers.sql#L13)

5. **A consulta 4 sabe se Alberto está matriculado na turma? Como vocês a escreveriam para o sistema?**

   **Resposta sugerida.** “A consulta do exercício seleciona atividades da DCC000 e exclui as que constam nas entregas de perfis chamados Alberto. Se ele não estiver matriculado e não tiver entregas nessa turma, todas as atividades podem aparecer como pendentes. Para o sistema, eu partiria do ID do aluno, exigiria matrícula ativa em `aluno_turma` e usaria `NOT EXISTS` para excluir entregas daquele aluno para cada atividade.” [Consulta 4](01_consultas_ao_vivo.sql#L3)

6. **Na consulta 6, professor nulo significa que a dúvida está sem resposta?**

   **Resposta sugerida.** “O `NULL` em `p.nome` indica que o `LEFT JOIN` não encontrou um perfil correspondente com papel de professor. A resposta está em `duv.resposta` e o estado de resolução está em `duv.resolvido`. Se o filtro `p.role = 'professor'` fosse para o `WHERE`, as dúvidas sem professor correspondente sairiam do resultado.” [Consulta 6](01_consultas_ao_vivo.sql#L17)

7. **Por que os dois planos usam `Index Only Scan`, mas os buffers vão de 989 para 4?**

   **Resposta sugerida.** “A restrição `UNIQUE` já cria um índice em `(id_atividade, id_aluno)`. Como a subconsulta busca por aluno, colocar `id_aluno` primeiro concentra as entradas procuradas no B-tree. O segundo campo fornece o ID da atividade. A queda de 989 para 4 foi no nó de acesso às entregas e contou acessos a blocos em cache. Nos planos registrados, `Heap Fetches: 0` indica que esse nó não precisou consultar a tabela para confirmar a visibilidade das linhas.” [Planos da consulta 4](../atualizacoes/grupo24/sql/experimentos.md#L126)

8. **O que ainda pesa no plano otimizado? Por que não criar um índice em `perfil(role, nome)`?**

   **Resposta sugerida.** “No plano registrado, o `Seq Scan` de `perfil` levou cerca de 1,380 ms, com 270 acessos a blocos em cache. O tempo do nó de `atividade` inclui a execução da subconsulta, então somar os dois contaria parte do trabalho duas vezes. O experimento isolou o efeito do índice de entregas. Para uma consulta de usuário autenticado, eu testaria primeiro o filtro pelo ID, que já é chave primária, e compararia os planos. Um índice por nome precisaria de uma medição própria.” [Plano otimizado](../atualizacoes/grupo24/sql/experimentos.md#L361)

9. **Por que o PostgreSQL fez `Seq Scan` em `turma` mesmo com índice no código de acesso?**

   **Resposta sugerida.** “Confirmamos o B-tree único em `codigo_acesso`. Na carga acadêmica havia quatro turmas, e o PostgreSQL escolheu examinar a tabela e aplicar o filtro. A busca local levou 0,033 ms. Esse resultado explica o plano local. A lentidão percebida na Vercel requer medir a requisição hospedada.”

### Perguntas sobre o protótipo e a integração

**Conferência de 07/12/2026 — Gabriel Lineker (`GabrielLineker`).** Consultas executadas em transação somente leitura no PostgreSQL 17.12 do contêiner acadêmico `nexusclass-grupo24`. Cadastro, bot e exclusão conferidos no código versionado do Supabase.

- **O que vamos mostrar no protótipo?** “Com a Lia autenticada, vamos alternar entre as salas E6 e E7 para mostrar o filtro por turma. Depois vamos fazer o primeiro envio na atividade reservada. Os scripts SQL rodaram no PostgreSQL local em Docker. O protótipo na Vercel usa o Supabase hospedado.” Se pedirem outro perfil, o professor publica e avalia nas próprias turmas, e o `master` tem funções administrativas.
- **Por que o acesso à turma parece lento?** “O código de acesso já tem um B-tree único. A tela de atividades filtra por `atividade.id_turma`. O índice que medimos no experimento começa por `entrega_atividade.id_aluno` e atende à consulta de entregas por aluno. Para explicar a demora na Vercel, precisamos medir a requisição no ambiente hospedado.” No Docker, a busca por código usou `Seq Scan` em quatro turmas mesmo com o índice e levou 0,033 ms. A consulta local por turma levou 0,030 ms sobre 25 atividades. São medições pontuais da base acadêmica.
- **O que acontece com `NULL` ou dois Albertos?** “Com `NULL` na lista, o `NOT IN` pode resultar em `UNKNOWN`, que o `WHERE` descarta. Aqui, `entrega_atividade.id_atividade` é `NOT NULL`. Já dois Albertos misturariam as entregas dos dois. Para consultar um aluno específico, eu filtraria pelo ID dele.” Na simulação, uma entrega atribuída ao homônimo fez a atividade E2 desaparecer da lista de pendências, enquanto a E3 permaneceu.
- **Como entram professores e administradores?** “O cadastro público cria um perfil de aluno. Os papéis privilegiados são provisionados administrativamente. A docência é registrada pelo vínculo professor–turma, e a RN12 confere se os dois pertencem à mesma escola ao gravar o vínculo.”
- **Como a IA recebe dados da aplicação?** “O Gemini pode solicitar uma função predefinida, como consultar atividades pendentes. A aplicação consulta o Supabase com a sessão do usuário, sujeita às políticas RLS, monta um resumo em texto e envia esse contexto ao Gemini.” A visibilidade depende do perfil, dos vínculos e da consulta. Um aviso da própria turma é um exemplo de informação compartilhada.
- **Como a exclusão trata o Storage?** “A Edge Function coleta os caminhos dos arquivos usando a RPC `listar_objetos_storage_perfil`. Depois apaga a conta e as chaves estrangeiras com `ON DELETE CASCADE` removem os registros vinculados. A função usa os caminhos coletados para apagar os arquivos do Storage em lotes e sinaliza se a limpeza for parcial.”

- [Relatório consolidado](../atualizacoes/grupo24/relatorio_final.pdf), incluindo as seções de gatilhos, índices e protótipo, e [modelo v3](../atualizacoes/modelo_trabalho_v3.pdf).
- A pasta acadêmica reúne esquema, carga, verificações, consultas, visões, gatilhos, índices, experimentos, DER, álgebra, Compose e protótipo. Os slides e a montagem do ZIP de submissão são conferências separadas do ensaio.
