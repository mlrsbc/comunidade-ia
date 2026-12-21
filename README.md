# IA com Critério — projeto de empresa em validação

Nome provisório de uma empresa brasileira de curadoria auditada de skills e agentes de IA: fonte oficial, licença, custo, permissão e risco conferidos; termo traduzido para português simples; novidade transformada em sistema pequeno e testável.

Site: https://mlrsbc.github.io/comunidade-ia/

## Estado honesto

- Sem venda aberta, clientes, alunos, depoimentos ou resultados comerciais próprios.
- Produto “Leia e Adapte uma Skill”, com preço pretendido de R$ 19, está em validação.
- Sem grupo aberto e sem fórum.
- Notícias são canal secundário de aquisição e autoridade, não o centro da empresa.
- Auditorias atuais de repositórios são leitura de fonte oficial, com selo “só lido”, não instalação executada.
- Preços de ofertas futuras no documento completo são hipóteses datadas.

## Site

- `/` — home da empresa.
- `/produto/` — produto de R$ 19 em validação, sem checkout.
- `/oportunidades/` — ranking estratégico.
- `/como-funciona/` — método, scorecard e escada de ofertas.
- `/noticias/` — matérias humanizadas com fonte oficial.
- `/auditorias/` — repositórios +50k auditados.
- `/fontes-e-metodo/` — fontes e lacunas.
- `/faq/` e `/contato/` — perguntas e lista ainda não aberta.

## Estrutura do repositório

- `research/empresa-projeto-completo-2026-12-21.md` — projeto completo da empresa, oportunidades, ofertas, finanças, riscos e roadmap.
- `research/` — persona, cases, REA comparativo e auditorias.
- `data/empresa.json` — tese, ofertas, ranking e critérios de validação em formato estruturado.
- `data/` — base versionável legada em JSON, schema SQL e validador. Coleções antigas de simulação não fazem parte da experiência pública.
- `skills/` — skills próprias de curadoria, tradução, arquitetura e base de dados.
- `REFERENCIAS.md` — fontes e princípios aproveitados.

## Validar a base

```bash
python3 data/validate.py
```
