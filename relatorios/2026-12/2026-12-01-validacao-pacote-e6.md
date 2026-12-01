# Validação do pacote da E6/DCC060

**Autor** — Gabriel Lineker (`GabrielLineker`)

O pacote local foi conferido contra o modelo v3. A devolutiva da E5 segue incorporada ao PDF, ao DOCX e aos scripts. Foram conferidos 10 requisitos, 12 regras de negócio, 18 relações no modelo lógico, 10 consultas em álgebra relacional, 13 consultas SQL anotadas, três visões e oito planos de execução. A imagem do DER está incorporada ao DOCX e o fonte editável em Draw.io acompanha o PNG. O PDF consolidado tem 28 páginas e preserva o Apêndice A.

- PostgreSQL 17.12 em Docker, banco vazio e execução com `ON_ERROR_STOP=1`. Passaram os SQLs 01 a 07, incluindo 13 verificações declarativas e sete cenários de gatilho. Todas as consultas da seção 6 retornaram linhas. Ao final, a tabela de entregas tinha 200.006 linhas e o índice secundário estava presente. As medições históricas permanecem registradas em `sql/experimentos.md`.
- Protótipo em cópia temporária da pasta de entrega. Instalação limpa, build e 144 testes em 19 arquivos passaram. O guia e os acessos de avaliação indicam Lia e Caio.
- Supabase consultado em leitura. Cada sala de demonstração tem um docente. Lia está matriculada nas salas E6 e E7, vê a E8 no catálogo e segue sem entrega na atividade reservada. A atividade vence em 10/12 às 15h10, horário de Brasília.

Para empacotar, usar uma cópia do PDF local `relatorio_final.pdf` com o nome `grupo24/relatorio.pdf` exigido no modelo. O fonte do DER é `modelo.drawio`, permitido pelas orientações sobre ferramentas CASE. Confirmar a equipe cadastrada, pois a capa lista três integrantes e o modelo prevê cinco, e o horário da apresentação em relação ao prazo da atividade. Os slides ficaram fora desta verificação. O Markdown privado da equipe permanece fora do pacote acadêmico.

## Ensaio com o contêiner fixo

Gabriel Lineker (`GabrielLineker`) confirmou a apresentação em 07/12 e orientou seguir os nomes e a composição definidos no Classroom. O prazo da atividade reservada cobre a apresentação.

A conexão da porta 5432 pertence a `nexusclass-db`. A base da apresentação é `grupo24`, servida por `grupo24-e6-postgres-1` via `docker exec`. O contêiner acadêmico já tinha a carga e os gatilhos, mas ainda usava a visão antiga de professor e estava sem o índice. As visões acadêmicas foram sincronizadas e o índice instalado na mesma transação. O hash de `04_consultas.sql` montado coincidiu com o do arquivo local. Após parar e religar o contêiner, o healthcheck passou, as 200.006 entregas, a visão e o índice continuaram presentes e as consultas 4 e 6 retornaram duas e três linhas. O contêiner ficou ligado para o ensaio.

**Configuração final do Docker e SQLTools — Gabriel Lineker (`GabrielLineker`).** O contêiner fixo passou a ser `nexusclass-grupo24`, com volume nomeado e porta `127.0.0.1:5434`. O Compose acadêmico instala os SQLs automaticamente ao abrir um volume vazio. A conexão local do VS Code recebeu a entrada **NexusClass Grupo 24**. Um cliente PostgreSQL executado no Windows validou os parâmetros salvos no SQLTools. Tanto o fixo quanto o projeto descartável, iniciado em volume vazio na porta 5435, retornaram 200.006 entregas, visão e índice presentes e duas e três linhas nas consultas 4 e 6. O descartável foi removido com seu volume. Os dois contêineres acadêmicos anteriores foram removidos preservando seus volumes. Os serviços de desenvolvimento e dos demais projetos foram preservados.
