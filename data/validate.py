#!/usr/bin/env python3
"""Validador da base versionável da Comunidade IA (sem dependências).

Uso:  python3 validate.py [pasta-data]
Confere: JSON válido, envelope meta+items, IDs estáveis e únicos, campos
obrigatórios, áreas dos agentes, relações (FK) entre coleções, tipos de
parâmetros, contagens do manifesto e ausência de dados pessoais óbvios
(e-mail, CPF, telefone). Sai com código 1 se algo falhar.
"""
import json
import re
import sys
from pathlib import Path

AREAS = {
    "engenharia-arquitetura", "curadoria-noticias", "linguagem-simples",
    "forum-moderacao", "dados", "acessibilidade-design",
    "marketplaces-ecommerce", "seguranca-confianca",
}

REQUIRED = {
    "skills": ["id", "slug", "name", "area", "summary", "status", "version"],
    "agents": ["id", "slug", "name", "area", "mission", "skill_ids", "status", "version"],
    "parameters": ["id", "key", "scope", "type", "value", "description", "status", "version"],
    "glossary_terms": ["id", "slug", "term", "definition_simple", "status", "version"],
    "sources": ["id", "slug", "title", "source_type", "trust_level", "status", "version"],
    "posts": ["id", "slug", "title", "summary", "author_agent_id", "source_ids", "status", "version"],
    "forum_questions": ["id", "slug", "title", "body", "author_member_id", "status", "version"],
    "forum_answers": ["id", "question_id", "author_member_id", "body", "status", "version"],
    "members": ["id", "handle", "role", "trust_level", "reputation_score", "status", "version"],
    "reputation_events": ["id", "member_id", "event_type", "points_delta", "target_type", "target_id", "reason", "status"],
    "moderation_actions": ["id", "action_type", "target_type", "target_id", "reason_code", "reason", "status"],
    "metric_definitions": ["id", "slug", "name", "definition", "formula", "unit", "period", "source_collection", "status"],
    "metrics_snapshots": ["id", "snapshot_date", "values", "status", "version"],
}

# campo -> coleção alvo (valor único); campos *_ids tratados à parte
FK_SINGLE = {
    "author_agent_id": "agents", "curated_by_agent_id": "agents",
    "editable_by_agent_id": "agents", "responsible_agent_id": "agents",
    "owner_agent_id": "agents", "generated_by_agent_id": "agents",
    "escalates_to_agent_id": "agents",
    "author_member_id": "members", "member_id": "members",
    "moderator_member_id": "members",
    "question_id": "forum_questions", "accepted_answer_id": "forum_answers",
    "duplicate_of_question_id": "forum_questions",
    "parameter_id": "parameters",
}
FK_LIST = {
    "skill_ids": "skills", "source_ids": "sources",
    "glossary_term_ids": "glossary_terms", "related_skill_ids": "skills",
    "related_term_ids": "glossary_terms", "reviewer_agent_ids": "agents",
}

EMAIL = re.compile(r"[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}")
CPF = re.compile(r"\b\d{3}\.\d{3}\.\d{3}-\d{2}\b")
PHONE = re.compile(r"\(\d{2}\)\s?9?\d{4}-\d{4}")


def main() -> int:
    base = Path(sys.argv[1]) if len(sys.argv) > 1 else Path(__file__).resolve().parent
    errors, warnings = [], []

    manifest_path = base / "manifest.json"
    try:
        manifest = json.loads(manifest_path.read_text(encoding="utf-8"))
    except Exception as exc:  # noqa: BLE001
        print(f"FALHA: manifest.json ilegível: {exc}")
        return 1

    collections = {}   # nome -> {id: item}
    counts = {}
    for entry in manifest["collections"]:
        name, fname, prefix = entry["collection"], entry["file"], entry["id_prefix"]
        path = base / fname
        if not path.exists():
            errors.append(f"{fname}: arquivo ausente")
            continue
        raw = path.read_text(encoding="utf-8")
        for label, pattern in (("e-mail", EMAIL), ("CPF", CPF), ("telefone", PHONE)):
            if pattern.search(raw):
                errors.append(f"{fname}: possível dado pessoal ({label}) encontrado")
        try:
            data = json.loads(raw)
        except json.JSONDecodeError as exc:
            errors.append(f"{fname}: JSON inválido: {exc}")
            continue
        meta, items = data.get("meta", {}), data.get("items")
        if meta.get("collection") != name:
            errors.append(f"{fname}: meta.collection != '{name}'")
        if not meta.get("schema_version"):
            errors.append(f"{fname}: meta.schema_version ausente")
        if meta.get("is_simulation") is not True:
            warnings.append(f"{fname}: meta.is_simulation não é true (exemplos devem ser rotulados)")
        if not isinstance(items, list):
            errors.append(f"{fname}: 'items' não é lista")
            continue
        counts[name] = len(items)
        if entry.get("item_count") != len(items):
            errors.append(f"{fname}: manifesto diz {entry.get('item_count')} itens, arquivo tem {len(items)}")
        by_id, slugs = {}, set()
        for item in items:
            iid = item.get("id", "")
            if not re.fullmatch(re.escape(prefix) + r"[a-z0-9][a-z0-9-]*", iid or ""):
                errors.append(f"{fname}: id fora do padrão '{prefix}slug': {iid!r}")
            if iid in by_id:
                errors.append(f"{fname}: id duplicado: {iid}")
            by_id[iid] = item
            slug = item.get("slug")
            if slug:
                if slug in slugs:
                    errors.append(f"{fname}: slug duplicado: {slug}")
                slugs.add(slug)
            for field in REQUIRED.get(name, []):
                if field not in item or item[field] in ("", None) and field not in ("value",):
                    if field not in item:
                        errors.append(f"{fname}:{iid}: campo obrigatório ausente: {field}")
            area = item.get("area")
            if area is not None and area not in AREAS:
                errors.append(f"{fname}:{iid}: área desconhecida: {area}")
        collections[name] = by_id

    if manifest.get("total_items") != sum(counts.values()):
        errors.append(f"manifesto: total_items={manifest.get('total_items')} != soma real {sum(counts.values())}")

    # Agentes: exatamente um por área exigida
    agent_areas = [a["area"] for a in collections.get("agents", {}).values()]
    if set(agent_areas) != AREAS or len(agent_areas) != len(AREAS):
        errors.append(f"agents: áreas {sorted(agent_areas)} != 8 áreas exigidas {sorted(AREAS)}")

    # Relações (FK simples, listas e polimórficas)
    for name, by_id in collections.items():
        for iid, item in by_id.items():
            for field, target in FK_SINGLE.items():
                ref = item.get(field)
                if ref is not None and ref not in collections.get(target, {}):
                    errors.append(f"{name}:{iid}: {field} aponta para inexistente {ref} ({target})")
            for field, target in FK_LIST.items():
                for ref in item.get(field) or []:
                    if ref not in collections.get(target, {}):
                        errors.append(f"{name}:{iid}: {field} contém inexistente {ref} ({target})")
            if "target_type" in item and "target_id" in item:
                if item["target_id"] not in collections.get(item["target_type"], {}):
                    errors.append(f"{name}:{iid}: alvo polimórfico inexistente "
                                  f"{item['target_type']}/{item['target_id']}")

    # Regras cruzadas
    for qid, q in collections.get("forum_questions", {}).items():
        acc = q.get("accepted_answer_id")
        if acc:
            ans = collections["forum_answers"].get(acc, {})
            if ans.get("question_id") != qid:
                errors.append(f"forum_questions:{qid}: resposta aceita pertence a outra pergunta")
            if ans.get("is_accepted") is not True:
                errors.append(f"forum_questions:{qid}: resposta aceita sem is_accepted=true")
    for pid, post in collections.get("posts", {}).items():
        if post.get("status") == "publicado" and not post.get("source_ids"):
            errors.append(f"posts:{pid}: publicado sem fonte (par_exigir-fonte-em-noticia)")
    type_ok = {"string": str, "integer": int, "number": (int, float), "boolean": bool}
    for pid, par in collections.get("parameters", {}).items():
        expected = type_ok.get(par.get("type"))
        value = par.get("value")
        if expected is None or not isinstance(value, expected) or (par["type"] == "integer" and isinstance(value, bool)):
            errors.append(f"parameters:{pid}: valor {value!r} não combina com type={par.get('type')}")
    for rid, ev in collections.get("reputation_events", {}).items():
        par = collections.get("parameters", {}).get(ev.get("parameter_id") or "")
        if par and ev.get("points_delta") != par.get("value"):
            errors.append(f"reputation_events:{rid}: points_delta != parâmetro {par['id']}")
    for sid, snap in collections.get("metrics_snapshots", {}).items():
        for v in snap.get("values", []):
            if v.get("metric_definition_id") not in collections.get("metric_definitions", {}):
                errors.append(f"metrics_snapshots:{sid}: métrica inexistente {v.get('metric_definition_id')}")
            if not isinstance(v.get("value"), (int, float)):
                errors.append(f"metrics_snapshots:{sid}: valor não numérico em {v.get('metric_definition_id')}")

    print("Contagens por coleção:")
    for entry in manifest["collections"]:
        print(f"  {entry['collection']:<20} {counts.get(entry['collection'], 0):>3}  ({entry['file']})")
    print(f"  {'TOTAL':<20} {sum(counts.values()):>3}")
    for w in warnings:
        print(f"AVISO: {w}")
    if errors:
        print(f"\nFALHA: {len(errors)} erro(s):")
        for e in errors:
            print(f"  - {e}")
        return 1
    print("\nOK: JSON válido, IDs únicos, relações íntegras, sem dados pessoais detectados.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
