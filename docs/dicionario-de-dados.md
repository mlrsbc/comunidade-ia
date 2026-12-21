# Dicionário de dados — Comunidade IA (schema 1.0.0)

Campos por coleção. `FK` = referência a ID de outra coleção.
Campos comuns a quase todas: `id`, `status`, `version`, `created_at`, `updated_at`.

## skills (`skl_`)
| Campo | Tipo | Descrição |
|---|---|---|
| `slug`, `name` | texto | Identificador legível e nome da habilidade |
| `area` | enum | Uma das 8 áreas (ver `docs/README.md`) |
| `summary`, `when_to_use` | texto | O que faz e quando aplicar |
| `inputs`, `outputs` | lista de texto | Entradas necessárias e entregas esperadas |
| `level` | enum | `iniciante` \| `intermediario` \| `especialista` |

## agents (`agt_`) — agentes especialistas por área
| Campo | Tipo | Descrição |
|---|---|---|
| `slug`, `name`, `area`, `mission` | texto/enum | Papel, área única e missão em uma frase |
| `responsibilities`, `inputs`, `outputs`, `guardrails` | lista de texto | O que faz, recebe, entrega e nunca faz |
| `skill_ids` | lista FK → skills | Skills que o agente aplica |
| `escalates_to_agent_id` | FK → agents ou `null` | Para quem escala (segurança é o topo: `null`) |

## parameters (`par_`)
| Campo | Tipo | Descrição |
|---|---|---|
| `key` | texto único | Chave de configuração (ex.: `posts_por_pagina`) |
| `scope` | texto | `site` \| `noticias` \| `forum` \| `reputacao` \| `moderacao` |
| `type` + `value` | enum + valor | `string` \| `integer` \| `number` \| `boolean`; valor deve combinar com o tipo |
| `description` | texto | Para que serve, em linguagem simples |
| `editable_by_agent_id` | FK → agents | Agente responsável pela decisão do valor |

## glossary_terms (`trm_`)
| Campo | Tipo | Descrição |
|---|---|---|
| `slug`, `term` | texto | Termo como aparece para o leitor |
| `definition_simple`, `example` | texto | Definição sem jargão e exemplo do dia a dia |
| `area` | enum | Área dona do termo |
| `related_skill_ids` | lista FK → skills | Skills que usam o termo |
| `related_term_ids` | lista FK → glossary_terms | Termos vizinhos |

## sources (`src_`)
| Campo | Tipo | Descrição |
|---|---|---|
| `slug`, `title`, `publisher_label` | texto | Título e quem publica (rótulo, sem dado pessoal) |
| `source_type` | enum | `documentacao` \| `repositorio` \| `blog` \| `pesquisa` \| `comunidade` \| `video` |
| `url` | texto | Link da fonte (simulação usa `example.org`) |
| `trust_level` | enum | `baixa` \| `media` \| `alta` — ver `par_nivel-confianca-minimo-fonte` |
| `language`, `published_at`, `accessed_at`, `notes` | texto/data | Idioma, datas e ressalvas de uso |
| `curated_by_agent_id` | FK → agents | Quem cadastrou/classificou |

## posts (`pst_`) — notícias/posts
| Campo | Tipo | Descrição |
|---|---|---|
| `slug`, `title`, `category`, `summary` | texto | Manchete, editoria e resumo |
| `analogy_simple`, `applied_context`, `essential_points` | texto/lista | Analogia, uso prático e essencial da matéria |
| `author_agent_id` | FK → agents | Agente autor |
| `reviewer_agent_ids` | lista FK → agents | Revisores (linguagem, segurança...) |
| `source_ids` | lista FK → sources | Fontes; obrigatório para publicar |
| `skill_ids`, `glossary_term_ids`, `tags` | listas | Skills, termos e etiquetas do post |
| `status`, `published_at` | enum/data | `rascunho` \| `em-revisao` \| `publicado` \| `arquivado` |

## forum_questions (`qst_`) e forum_answers (`ans_`)
| Campo | Tipo | Descrição |
|---|---|---|
| `slug`, `title`, `body`, `area`, `tags` | texto/lista | Pergunta em si |
| `author_member_id` | FK → members | Autor (apelido fictício na simulação) |
| `skill_ids`, `glossary_term_ids` | listas FK | Skills e termos relacionados |
| `accepted_answer_id` | FK → forum_answers ou `null` | Resposta aceita como solução |
| `duplicate_of_question_id` | FK → forum_questions (opcional) | Original, quando `fechada-duplicada` |
| `vote_score`, `view_count` | inteiro | Saldo de votos e visualizações |
| `status` (pergunta) | enum | `aberta` \| `respondida` \| `fechada-duplicada` \| `fechada` \| `arquivada` |
| `question_id` (resposta) | FK → forum_questions | Pergunta respondida |
| `source_ids` (resposta) | lista FK → sources | Fonte que sustenta a resposta |
| `is_accepted`, `status` (resposta) | booleano/enum | Aceita? `publicada` \| `em-revisao` \| `removida` \| `arquivada` |

## members (`mem_`) — simulação, sem dados pessoais
| Campo | Tipo | Descrição |
|---|---|---|
| `handle` | texto único | Apelido público fictício (ex.: `membro-exemplo-01`) |
| `role` | enum | `novo-membro` \| `membro` \| `especialista` \| `moderador` |
| `trust_level` | texto | `novo` \| `regular` \| `confiavel` \| `moderacao` |
| `reputation_score`, `badge_slugs` | inteiro/lista | Saldo ilustrativo e selos |

## reputation_events (`rep_`)
| Campo | Tipo | Descrição |
|---|---|---|
| `member_id` | FK → members | Quem ganhou/perdeu pontos |
| `event_type` | texto | `resposta-aceita` \| `voto-positivo` \| `voto-negativo` \| `contribuicao-aprovada` |
| `points_delta` | inteiro | Pontos do evento (positivo ou negativo) |
| `parameter_id` | FK → parameters ou `null` | Parâmetro que define o valor; `null` = valor manual registrado |
| `target_type` + `target_id` | texto + FK polimórfica | Coleção e ID do conteúdo que gerou o evento |
| `reason` | texto | Motivo legível e auditável |

## moderation_actions (`mod_`)
| Campo | Tipo | Descrição |
|---|---|---|
| `action_type` | texto | `aprovar` \| `enviar-para-revisao` \| `fechar-duplicada` \| `sinalizar` \| `remover` |
| `target_type` + `target_id` | texto + FK polimórfica | Conteúdo moderado |
| `related_target_id` | texto ou `null` | Alvo relacionado (ex.: pergunta original da duplicada) |
| `moderator_member_id` | FK → members | Moderador responsável |
| `responsible_agent_id` | FK → agents | Área especialista da decisão |
| `reason_code`, `reason`, `report_count` | texto/inteiro | Código do motivo, explicação simples e nº de denúncias |
| `status` | enum | `em-revisao` \| `concluida` |

## metric_definitions (`mdf_`) e metrics_snapshots (`msn_`)
| Campo | Tipo | Descrição |
|---|---|---|
| `slug`, `name`, `area` | texto/enum | Nome da métrica e área dona |
| `definition`, `formula` | texto | O que mede e como calcula (sempre explícitos) |
| `unit`, `period` | texto/enum | Unidade e `dia` \| `semana` \| `mes` |
| `source_collection` | texto | Coleção de origem do cálculo |
| `owner_agent_id` | FK → agents | Agente responsável pela métrica |
| `snapshot_date`, `period_label` | data/texto | Data do retrato (`id` = `msn_<data>`) |
| `values[]` | lista | `{ metric_definition_id (FK), value (número) }` por métrica |
| `generated_by_agent_id`, `status` | FK/enum | Quem gerou; `simulacao` enquanto for exemplo |
