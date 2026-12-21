-- Comunidade IA — schema SQL equivalente à base JSON em data/*.json
-- Versão: 1.0.0 (2026-12-21) | Alvo: SQLite / PostgreSQL (tipos simples e portáveis)
-- Convenções:
--   * id TEXT estável no formato prefixo_slug (ex.: skl_curadoria-fontes); nunca reaproveitar.
--   * Listas de IDs do JSON (skill_ids, source_ids...) viram tabelas de junção (N:N).
--   * Campos livres em lista (inputs, outputs, tags...) podem ficar em JSON/TEXT na
--     migração inicial e virar tabela própria só quando houver consulta real sobre eles.
--   * Nenhuma tabela guarda dado pessoal (sem nome real, e-mail, telefone, documento).

PRAGMA foreign_keys = ON; -- SQLite; no PostgreSQL, FKs já são aplicadas por padrão.

CREATE TABLE skills (
  id          TEXT PRIMARY KEY,
  slug        TEXT NOT NULL UNIQUE,
  name        TEXT NOT NULL,
  area        TEXT NOT NULL CHECK (area IN (
                'engenharia-arquitetura','curadoria-noticias','linguagem-simples',
                'forum-moderacao','dados','acessibilidade-design',
                'marketplaces-ecommerce','seguranca-confianca')),
  summary     TEXT NOT NULL,
  when_to_use TEXT,
  level       TEXT CHECK (level IN ('iniciante','intermediario','especialista')),
  status      TEXT NOT NULL DEFAULT 'ativo',
  version     INTEGER NOT NULL DEFAULT 1,
  created_at  TEXT NOT NULL,
  updated_at  TEXT NOT NULL
);

CREATE TABLE agents (
  id                    TEXT PRIMARY KEY,
  slug                  TEXT NOT NULL UNIQUE,
  name                  TEXT NOT NULL,
  area                  TEXT NOT NULL,
  mission               TEXT NOT NULL,
  escalates_to_agent_id TEXT REFERENCES agents(id),
  status                TEXT NOT NULL DEFAULT 'ativo',
  version               INTEGER NOT NULL DEFAULT 1,
  created_at            TEXT NOT NULL,
  updated_at            TEXT NOT NULL
);

CREATE TABLE agent_skills (
  agent_id TEXT NOT NULL REFERENCES agents(id),
  skill_id TEXT NOT NULL REFERENCES skills(id),
  PRIMARY KEY (agent_id, skill_id)
);

CREATE TABLE parameters (
  id                    TEXT PRIMARY KEY,
  key                   TEXT NOT NULL UNIQUE,
  scope                 TEXT NOT NULL,
  type                  TEXT NOT NULL CHECK (type IN ('string','integer','number','boolean')),
  value                 TEXT NOT NULL, -- valor serializado; converter conforme "type"
  description           TEXT NOT NULL,
  editable_by_agent_id  TEXT REFERENCES agents(id),
  status                TEXT NOT NULL DEFAULT 'ativo',
  version               INTEGER NOT NULL DEFAULT 1,
  created_at            TEXT NOT NULL,
  updated_at            TEXT NOT NULL
);

CREATE TABLE glossary_terms (
  id                TEXT PRIMARY KEY,
  slug              TEXT NOT NULL UNIQUE,
  term              TEXT NOT NULL,
  definition_simple TEXT NOT NULL,
  example           TEXT,
  area              TEXT,
  status            TEXT NOT NULL DEFAULT 'ativo',
  version           INTEGER NOT NULL DEFAULT 1,
  created_at        TEXT NOT NULL,
  updated_at        TEXT NOT NULL
);

CREATE TABLE glossary_term_skills (
  term_id  TEXT NOT NULL REFERENCES glossary_terms(id),
  skill_id TEXT NOT NULL REFERENCES skills(id),
  PRIMARY KEY (term_id, skill_id)
);

CREATE TABLE glossary_term_related (
  term_id         TEXT NOT NULL REFERENCES glossary_terms(id),
  related_term_id TEXT NOT NULL REFERENCES glossary_terms(id),
  PRIMARY KEY (term_id, related_term_id)
);

CREATE TABLE sources (
  id                  TEXT PRIMARY KEY,
  slug                TEXT NOT NULL UNIQUE,
  title               TEXT NOT NULL,
  source_type         TEXT NOT NULL CHECK (source_type IN (
                        'documentacao','repositorio','blog','pesquisa','comunidade','video')),
  url                 TEXT,
  publisher_label     TEXT,
  trust_level         TEXT NOT NULL CHECK (trust_level IN ('baixa','media','alta')),
  language            TEXT,
  published_at        TEXT,
  accessed_at         TEXT,
  notes               TEXT,
  curated_by_agent_id TEXT REFERENCES agents(id),
  status              TEXT NOT NULL DEFAULT 'ativo',
  version             INTEGER NOT NULL DEFAULT 1,
  created_at          TEXT NOT NULL,
  updated_at          TEXT NOT NULL
);

CREATE TABLE members (
  id               TEXT PRIMARY KEY,
  handle           TEXT NOT NULL UNIQUE, -- apelido público; nunca nome real/e-mail aqui
  role             TEXT NOT NULL CHECK (role IN ('novo-membro','membro','especialista','moderador')),
  trust_level      TEXT NOT NULL,
  reputation_score INTEGER NOT NULL DEFAULT 0,
  status           TEXT NOT NULL DEFAULT 'ativo',
  version          INTEGER NOT NULL DEFAULT 1,
  created_at       TEXT NOT NULL,
  updated_at       TEXT NOT NULL
);

CREATE TABLE posts (
  id               TEXT PRIMARY KEY,
  slug             TEXT NOT NULL UNIQUE,
  title            TEXT NOT NULL,
  category         TEXT,
  summary          TEXT NOT NULL,
  analogy_simple   TEXT,
  applied_context  TEXT,
  author_agent_id  TEXT REFERENCES agents(id),
  status           TEXT NOT NULL DEFAULT 'rascunho'
                     CHECK (status IN ('rascunho','em-revisao','publicado','arquivado')),
  published_at     TEXT,
  version          INTEGER NOT NULL DEFAULT 1,
  created_at       TEXT NOT NULL,
  updated_at       TEXT NOT NULL
);

CREATE TABLE post_sources (
  post_id   TEXT NOT NULL REFERENCES posts(id),
  source_id TEXT NOT NULL REFERENCES sources(id),
  PRIMARY KEY (post_id, source_id)
);

CREATE TABLE post_skills (
  post_id  TEXT NOT NULL REFERENCES posts(id),
  skill_id TEXT NOT NULL REFERENCES skills(id),
  PRIMARY KEY (post_id, skill_id)
);

CREATE TABLE post_glossary_terms (
  post_id TEXT NOT NULL REFERENCES posts(id),
  term_id TEXT NOT NULL REFERENCES glossary_terms(id),
  PRIMARY KEY (post_id, term_id)
);

CREATE TABLE post_reviewers (
  post_id  TEXT NOT NULL REFERENCES posts(id),
  agent_id TEXT NOT NULL REFERENCES agents(id),
  PRIMARY KEY (post_id, agent_id)
);

CREATE TABLE forum_questions (
  id                      TEXT PRIMARY KEY,
  slug                    TEXT NOT NULL UNIQUE,
  title                   TEXT NOT NULL,
  body                    TEXT NOT NULL,
  author_member_id        TEXT NOT NULL REFERENCES members(id),
  area                    TEXT,
  accepted_answer_id      TEXT, -- FK adicionada após forum_answers (referência circular)
  duplicate_of_question_id TEXT REFERENCES forum_questions(id),
  vote_score              INTEGER NOT NULL DEFAULT 0,
  view_count              INTEGER NOT NULL DEFAULT 0,
  status                  TEXT NOT NULL DEFAULT 'aberta'
                            CHECK (status IN ('aberta','respondida','fechada-duplicada','fechada','arquivada')),
  version                 INTEGER NOT NULL DEFAULT 1,
  created_at              TEXT NOT NULL,
  updated_at              TEXT NOT NULL
);

CREATE TABLE forum_answers (
  id               TEXT PRIMARY KEY,
  question_id      TEXT NOT NULL REFERENCES forum_questions(id),
  author_member_id TEXT NOT NULL REFERENCES members(id),
  body             TEXT NOT NULL,
  vote_score       INTEGER NOT NULL DEFAULT 0,
  is_accepted      INTEGER NOT NULL DEFAULT 0, -- 0/1 (SQLite); BOOLEAN no PostgreSQL
  status           TEXT NOT NULL DEFAULT 'publicada'
                     CHECK (status IN ('publicada','em-revisao','removida','arquivada')),
  version          INTEGER NOT NULL DEFAULT 1,
  created_at       TEXT NOT NULL,
  updated_at       TEXT NOT NULL
);

-- No PostgreSQL: ALTER TABLE forum_questions
--   ADD CONSTRAINT fk_accepted_answer
--   FOREIGN KEY (accepted_answer_id) REFERENCES forum_answers(id);

CREATE TABLE answer_sources (
  answer_id TEXT NOT NULL REFERENCES forum_answers(id),
  source_id TEXT NOT NULL REFERENCES sources(id),
  PRIMARY KEY (answer_id, source_id)
);

CREATE TABLE question_skills (
  question_id TEXT NOT NULL REFERENCES forum_questions(id),
  skill_id    TEXT NOT NULL REFERENCES skills(id),
  PRIMARY KEY (question_id, skill_id)
);

CREATE TABLE question_glossary_terms (
  question_id TEXT NOT NULL REFERENCES forum_questions(id),
  term_id     TEXT NOT NULL REFERENCES glossary_terms(id),
  PRIMARY KEY (question_id, term_id)
);

CREATE TABLE reputation_events (
  id            TEXT PRIMARY KEY,
  member_id     TEXT NOT NULL REFERENCES members(id),
  event_type    TEXT NOT NULL,
  points_delta  INTEGER NOT NULL,
  parameter_id  TEXT REFERENCES parameters(id),
  target_type   TEXT NOT NULL, -- coleção do alvo: forum_answers, forum_questions, glossary_terms...
  target_id     TEXT NOT NULL, -- ID do alvo (FK polimórfica validada na aplicação/validador)
  reason        TEXT NOT NULL,
  status        TEXT NOT NULL DEFAULT 'aplicado',
  version       INTEGER NOT NULL DEFAULT 1,
  created_at    TEXT NOT NULL,
  updated_at    TEXT NOT NULL
);

CREATE TABLE moderation_actions (
  id                   TEXT PRIMARY KEY,
  action_type          TEXT NOT NULL,
  target_type          TEXT NOT NULL, -- coleção do alvo: posts, forum_questions, sources...
  target_id            TEXT NOT NULL, -- ID do alvo (FK polimórfica validada na aplicação/validador)
  related_target_id    TEXT,
  moderator_member_id  TEXT REFERENCES members(id),
  responsible_agent_id TEXT REFERENCES agents(id),
  reason_code          TEXT NOT NULL,
  reason               TEXT NOT NULL,
  report_count         INTEGER NOT NULL DEFAULT 0,
  status               TEXT NOT NULL DEFAULT 'em-revisao',
  version              INTEGER NOT NULL DEFAULT 1,
  created_at           TEXT NOT NULL,
  updated_at           TEXT NOT NULL
);

CREATE TABLE metric_definitions (
  id                TEXT PRIMARY KEY,
  slug              TEXT NOT NULL UNIQUE,
  name              TEXT NOT NULL,
  area              TEXT,
  definition        TEXT NOT NULL,
  formula           TEXT NOT NULL,
  unit              TEXT NOT NULL,
  period            TEXT NOT NULL CHECK (period IN ('dia','semana','mes')),
  source_collection TEXT NOT NULL,
  owner_agent_id    TEXT REFERENCES agents(id),
  status            TEXT NOT NULL DEFAULT 'ativo',
  version           INTEGER NOT NULL DEFAULT 1,
  created_at        TEXT NOT NULL,
  updated_at        TEXT NOT NULL
);

CREATE TABLE metrics_snapshots (
  id                    TEXT PRIMARY KEY, -- ex.: msn_2026-12-21
  snapshot_date         TEXT NOT NULL UNIQUE,
  period_label          TEXT,
  generated_by_agent_id TEXT REFERENCES agents(id),
  status                TEXT NOT NULL DEFAULT 'simulacao',
  version               INTEGER NOT NULL DEFAULT 1,
  created_at            TEXT NOT NULL,
  updated_at            TEXT NOT NULL
);

CREATE TABLE metrics_snapshot_values (
  snapshot_id          TEXT NOT NULL REFERENCES metrics_snapshots(id),
  metric_definition_id TEXT NOT NULL REFERENCES metric_definitions(id),
  value                REAL NOT NULL,
  PRIMARY KEY (snapshot_id, metric_definition_id)
);
