# Base de dados versionável — Comunidade IA

JSON simples, um arquivo por coleção, pensado para viver no Git junto do site:
diff legível, ID estável e nenhuma dependência para ler.

## Como usar

```bash
python3 validate.py   # valida JSON, IDs, relações, contagens e dados pessoais
```

- `manifest.json` — índice das coleções, prefixos de ID e contagens.
- `*.json` — coleções no envelope `{ "meta": {...}, "items": [...] }`.
- `schema.sql` — schema SQL equivalente (SQLite/PostgreSQL) para migração futura.
- Documentação completa em `../docs/` (modelo, relações e dicionário de dados).

## Regras rápidas

1. **ID estável**: `prefixo_slug` (ex.: `skl_curadoria-fontes`). Nunca reaproveitar
   ID; mudar o nome não muda o ID.
2. **Simulação rotulada**: todo exemplo atual tem `meta.is_simulation: true` e
   títulos com `[Simulação]` onde aplicável. Simulação nunca vira prova.
3. **Sem dados pessoais**: nada de nome real, e-mail, telefone ou documento nesta
   pasta. Membros são apelidos fictícios de exemplo.
4. **Relação por ID**: campo `*_id` aponta para um item; `*_ids` é lista de IDs.
   O validador confere se todos os alvos existem.
5. **Mudou a estrutura?** Suba `meta.schema_version`, atualize `manifest.json`,
   `schema.sql` e `../docs/`, e rode o validador antes de commitar.
