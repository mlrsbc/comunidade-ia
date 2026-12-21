# Comunidade IA — modelo de dados

Base versionável em `../data/`: JSON simples (um arquivo por coleção),
schema SQL equivalente e validador sem dependências. Criada em 2026-12-21,
versão de schema `1.0.0`. **Todos os registros atuais são exemplos de
simulação** (`meta.is_simulation: true`), sem dados pessoais.

## Por que JSON versionável (e não banco agora)

- O site é estático: a base pode ser lida direto no navegador ou na geração das páginas.
- Git dá histórico, revisão e reversão de cada mudança de conteúdo e de estrutura.
- Quando houver escrita real (cadastro, votos, moderação ao vivo), `data/schema.sql`
  é o caminho de migração para SQLite/PostgreSQL sem redesenhar as entidades.

## Coleções (13 arquivos, 90 itens de simulação)

| Coleção | Arquivo | Prefixo | Itens | Papel |
|---|---|---|---|---|
| Skills | `skills.json` | `skl_` | 12 | Habilidades reutilizáveis por área |
| Agentes especialistas | `agents.json` | `agt_` | 8 | Um papel especialista por área |
| Parâmetros | `parameters.json` | `par_` | 12 | Configuração tipada da comunidade |
| Termos/glossário | `glossary_terms.json` | `trm_` | 12 | Linguagem simples, com exemplo |
| Fontes | `sources.json` | `src_` | 6 | Origem e nível de confiança |
| Notícias/posts | `posts.json` | `pst_` | 4 | Notícia com fonte, analogia e aplicação |
| Perguntas do fórum | `forum_questions.json` | `qst_` | 4 | Dúvidas da comunidade |
| Respostas do fórum | `forum_answers.json` | `ans_` | 6 | Respostas, com fonte quando houver |
| Membros (simulação) | `members.json` | `mem_` | 5 | Apelidos fictícios, papel e reputação |
| Eventos de reputação | `reputation_events.json` | `rep_` | 6 | Pontos auditáveis, ligados a parâmetro |
| Ações de moderação | `moderation_actions.json` | `mod_` | 4 | Decisão, motivo e responsável |
| Definições de métricas | `metric_definitions.json` | `mdf_` | 8 | Fórmula, unidade e período |
| Retratos de métricas | `metrics_snapshots.json` | `msn_` | 3 | Valores por data (simulação) |

Índice máquina-legível: `../data/manifest.json`.

## Áreas e agentes especialistas

Uma área = um agente responsável, com skills próprias e caminho de escalação:

| Área (`area`) | Agente | Skills principais |
|---|---|---|
| `engenharia-arquitetura` | `agt_engenharia-arquitetura` | arquitetura de sistema, modelagem de dados |
| `curadoria-noticias` | `agt_curadoria-noticias` | curadoria de fontes, verificação de fatos |
| `linguagem-simples` | `agt_linguagem-simples` | resumo simples, analogia aplicada |
| `forum-moderacao` | `agt_forum-moderacao` | moderação de fórum, gestão de reputação |
| `dados` | `agt_dados` | modelagem de dados, verificação de fatos |
| `acessibilidade-design` | `agt_acessibilidade-design` | auditoria de acessibilidade, design inclusivo |
| `marketplaces-ecommerce` | `agt_marketplaces-ecommerce` | precificação em marketplaces, verificação de fatos |
| `seguranca-confianca` | `agt_seguranca-confianca` | segurança/privacidade, verificação de fatos |

Agente é **papel de trabalho**, não pessoa: missão, responsabilidades,
entradas, saídas, limites (`guardrails`) e `escalates_to_agent_id`.

## Relações

```mermaid
erDiagram
  AGENTS }o--o{ SKILLS : "skill_ids"
  AGENTS |o--o| AGENTS : "escalates_to_agent_id"
  PARAMETERS }o--|| AGENTS : "editable_by_agent_id"
  GLOSSARY_TERMS }o--o{ SKILLS : "related_skill_ids"
  GLOSSARY_TERMS }o--o{ GLOSSARY_TERMS : "related_term_ids"
  SOURCES }o--|| AGENTS : "curated_by_agent_id"
  POSTS }o--|| AGENTS : "author_agent_id"
  POSTS }o--o{ SOURCES : "source_ids"
  POSTS }o--o{ SKILLS : "skill_ids"
  POSTS }o--o{ GLOSSARY_TERMS : "glossary_term_ids"
  FORUM_QUESTIONS }o--|| MEMBERS : "author_member_id"
  FORUM_QUESTIONS |o--o| FORUM_ANSWERS : "accepted_answer_id"
  FORUM_QUESTIONS |o--o| FORUM_QUESTIONS : "duplicate_of_question_id"
  FORUM_ANSWERS }o--|| FORUM_QUESTIONS : "question_id"
  FORUM_ANSWERS }o--|| MEMBERS : "author_member_id"
  FORUM_ANSWERS }o--o{ SOURCES : "source_ids"
  REPUTATION_EVENTS }o--|| MEMBERS : "member_id"
  REPUTATION_EVENTS }o--o| PARAMETERS : "parameter_id"
  MODERATION_ACTIONS }o--|| MEMBERS : "moderator_member_id"
  MODERATION_ACTIONS }o--|| AGENTS : "responsible_agent_id"
  METRIC_DEFINITIONS }o--|| AGENTS : "owner_agent_id"
  METRICS_SNAPSHOTS }o--o{ METRIC_DEFINITIONS : "values[].metric_definition_id"
```

Alvos polimórficos: `reputation_events` e `moderation_actions` apontam para
qualquer coleção via par `target_type` (nome da coleção) + `target_id`.
O validador confere se o alvo existe; no SQL, essa FK é validada na aplicação.

## Convenções

- **Envelope**: todo arquivo é `{ "meta": {...}, "items": [...] }`; `meta` traz
  `collection`, `schema_version`, `updated_at`, `language`, `is_simulation` e `disclaimer`.
- **ID estável**: `prefixo_slug-em-kebab-case`. Nunca reaproveitar; renomear o
  item não muda o ID. Retrato de métrica usa a data: `msn_2026-12-21`.
- **Campos comuns**: `status`, `version` (inteiro, sobe a cada edição relevante),
  `created_at` e `updated_at` em `AAAA-MM-DD`.
- **Enums em kebab-case sem acento** (`em-revisao`, `confianca-baixa`), para
  casar com URL, CSS e SQL sem conversão.
- **Simulação sempre rotulada**: `is_simulation: true`, `[Simulação]` no título
  e URLs `example.org`. Número de simulação nunca é apresentado como resultado.
- **Sem dados pessoais**: membros são apelidos fictícios; e-mail, telefone,
  documento e credencial não entram nesta base.

## Regras de integridade (validadas por `data/validate.py`)

1. JSON válido, envelope correto e contagens iguais às do `manifest.json`.
2. IDs únicos, no padrão do prefixo da coleção; slugs únicos por coleção.
3. Toda referência `*_id`/`*_ids` e todo alvo polimórfico existe.
4. Agentes cobrem exatamente as 8 áreas, um por área.
5. Resposta aceita pertence à pergunta e tem `is_accepted: true`.
6. Post `publicado` exige ao menos uma fonte (`par_exigir-fonte-em-noticia`).
7. Valor de parâmetro combina com o `type` declarado; evento de reputação
   ligado a parâmetro tem `points_delta` igual ao valor do parâmetro.
8. Nenhum padrão de e-mail, CPF ou telefone nos arquivos.

## Como evoluir

1. **Novo item**: copie um item da coleção, crie ID novo no padrão, ajuste
   `manifest.json` (contagem) e rode `python3 data/validate.py`.
2. **Novo campo**: adicione aos itens, documente em `dicionario-de-dados.md`,
   reflita em `data/schema.sql` e suba `schema_version` (ex.: `1.1.0`).
3. **Nova coleção**: arquivo novo + entrada no manifesto + prefixo próprio +
   regras no validador (`REQUIRED`, FKs) + tabela no SQL + linha nestas docs.
4. **Dado real**: só entra com fonte conferida e sem dado pessoal; ao trocar
   simulação por conteúdo real, remova o rótulo item a item, nunca em bloco.

Detalhe de campos: [dicionario-de-dados.md](dicionario-de-dados.md).
