---
name: comunidade_ia_base_dados_parametros_skills
description: Manter a base de dados e os parâmetros das skills da comunidade de IA de Mauricio — glossário, fontes, regras, membros, métricas e configurações de cada skill — com fonte única, registro auditável, sem duplicidade e sem sobrescrever o que está fechado.
---

# Comunidade de IA — Base de dados e parâmetros das skills

Use quando for preciso registrar, consultar, corrigir ou organizar os dados que as outras skills da comunidade consomem: glossário de termos, fontes de notícia aprovadas, regras e precedentes de moderação, parâmetros de tom/formato, métricas e histórico de decisões. É a memória operacional da comunidade — as outras skills leem daqui em vez de reinventar.

## Gatilhos

- "registra isso", "salva esse termo/regra/fonte", "onde ficou anotado...?", "consulta a base"
- Parâmetro novo ou mudança de parâmetro de qualquer skill da comunidade (tom, tamanho de post, fonte aprovada, regra de moderação)
- Dado duplicado, divergente ou desatualizado entre skills, posts ou planilhas
- "quais são os números da comunidade?", relatório, fechamento de semana/mês
- Skill nova da comunidade precisando declarar quais dados lê e quais grava

Não use para: executar a tarefa em si (notícia, tradução, resposta, desenho) — esta skill guarda e entrega o dado; quem usa é a skill da tarefa.

## Princípios inegociáveis

1. **Fonte única por dado.** Cada termo, regra, fonte e parâmetro tem um registro oficial; os outros lugares apontam para ele. Achou duas versões, resolve na fonte e corrige os apontamentos — nunca mantém as duas "por via das dúvidas".
2. **Nunca sobrescrever o fechado.** Registro aprovado por Mauricio (regra, glossário, parâmetro) não é alterado por cima: mudança vira nova versão com data, motivo e o que substitui. Histórico preservado.
3. **Dado com origem.** Todo registro carrega de onde veio, quando entrou e quem aprovou. Número sem fonte e data não entra como fato — entra, no máximo, como pendente de conferência.
4. **Anti-acúmulo também é dado.** Campo, tabela ou parâmetro sem uso real não nasce. Se nenhuma skill lê, não se coleta.
5. **Dado de membro é do membro.** Coletar o mínimo para operar, nunca expor lista/contato/conversa, e apagar de verdade quando ele pedir ou a regra mandar.
6. **Parâmetro explícito, não escondido em texto.** Tom, formato, limite e fonte aprovada ficam como parâmetro nomeado que a skill lê — não enterrados no meio de um post antigo.
7. **Correção vira regra registrada.** Quando Mauricio corrigir um dado ou parâmetro, registrar a correção como nova versão para nenhuma skill repetir o erro.

## Estrutura da base

Quatro blocos, cada um com dono de leitura/escrita claro:

### 1. Glossário e conhecimento
- Termo (original e tradução usual), explicação aprovada para iniciante, exemplo, "não confundir com", onde aparece
- Alimentado pela skill de tradução; lido por curadoria, fórum e tradução

### 2. Fontes e curadoria
- Fonte aprovada (nome, link, tipo: oficial/veículo/autor), tema que cobre, confiabilidade observada
- Histórico de notícias publicadas (data, manchete, fonte, link do post) para não repetir
- Alimentado pela curadoria; lido por curadoria e fórum

### 3. Regras e moderação
- Regra vigente com texto público, data de vigência e versão; precedente de moderação (caso, regra aplicada, ação, data) sem expor dado privado além do necessário
- Alimentado pelo fórum/moderação com aprovação dele; lido por fórum e arquitetura

### 4. Parâmetros das skills e métricas
- Por skill: tom, formato, tamanho, público padrão, limites e o que exige aprovação dele — parâmetro nomeado, valor atual, desde quando, quem mudou
- Métricas reais da comunidade (membros, tópicos, respostas, tempo de resposta) com período e fonte; simulação sempre rotulada como simulação
- Lido por todas as skills antes de executar; alterado só com decisão dele registrada

## Entradas

- O dado ou parâmetro a registrar/consultar/corrigir, com origem (quem disse, onde, quando)
- Qual skill vai consumir ou produziu o dado
- Se é registro novo, correção de existente ou consulta — correção exige apontar o registro atual

## Saídas

- **Registro gravado** com identificador simples, versão, data, origem e onde as skills leem
- **Consulta respondida** com o valor vigente, desde quando vale e o que ele substituiu, se houver histórico
- **Relatório curto** de métricas do período, com fonte de cada número e leitura honesta (sem inflar)
- **Alerta de divergência**: dado duplicado/conflitante encontrado, versões lado a lado e proposta de qual fica — decisão dele quando houver dúvida
- **Mapa de parâmetros** de uma skill: o que ela lê, valores atuais e o que muda se ele ajustar

## Fluxo

1. **Identificar o bloco e a fonte única.** Antes de gravar, buscar se já existe registro do mesmo dado. Existe: atualizar por nova versão; não existe: criar no bloco certo.
2. **Conferir origem e aprovação.** Dado factual precisa de fonte; regra e parâmetro precisam de decisão dele. Sem isso, registrar como pendente, nunca como vigente.
3. **Gravar com metadado mínimo.** Valor, data, origem, aprovador, versão e o que substitui. Sem metadado, o registro não está pronto.
4. **Propagar para quem lê.** Avisar quais skills/posts usam o dado e se algum texto já publicado ficou desatualizado — corrigir apontamento, sem reescrever histórico em silêncio.
5. **Consultar antes de executar.** Toda skill da comunidade, ao começar tarefa que depende de parâmetro/glossário/regra, lê o valor vigente daqui em vez de usar memória de conversa antiga.
6. **Auditar periodicamente.** Duplicidade, dado vencido (preço, fonte morta, regra antiga), campo sem uso e métrica sem fonte entram numa lista curta de limpeza para ele aprovar.
7. **Fechar com registro da decisão.** O que mudou, o que ficou pendente e a próxima revisão — sem empurrar limpeza ou parâmetro que ele adiou.

## Limites

- Não alterar regra, glossário aprovado ou parâmetro vigente sem decisão dele registrada; proposta é proposta até ele aprovar.
- Não apagar histórico de versão, precedente de moderação ou métrica antiga para "limpar" — arquivar com motivo, salvo dado pessoal com pedido de exclusão.
- Não coletar nem guardar dado pessoal de membro além do necessário para operar; nunca compartilhar a base bruta fora da comunidade.
- Não inventar métrica, membro, engajamento ou resultado; número estimado é rotulado como estimativa com premissa.
- Não instalar ferramenta, banco ou automação de terceiro para a base sem ele aprovar serviço, custo e acesso; começar simples (arquivo/planilha/Notion que ele já usa) e só escalar com uso provado.
- Não misturar base da comunidade com bastidor pessoal dele (régua de hora, negociação, cliente) — são registros separados, com acesso separado.

## Validação e teste

Antes de dar um registro como pronto ou um relatório como fechado:

- [ ] Busca feita: não existe outro registro oficial do mesmo dado
- [ ] Origem, data e aprovador preenchidos; fato tem fonte conferível
- [ ] Versão nova aponta o que substitui; versão antiga preservada e marcada como substituída
- [ ] Skills que leem o dado foram avisadas; nenhum texto vigente ficou contradizendo a base
- [ ] Métrica tem período, fonte e conta conferida (total bate com as partes)
- [ ] Nenhum dado pessoal exposto além do necessário; acesso à base é só de quem opera
- [ ] Consulta de teste devolve o valor vigente certo para uma skill consumidora

Teste de sanidade: pegar um termo do glossário, uma regra e um parâmetro e conferir se curadoria, fórum e tradução responderiam hoje com o mesmo valor. Divergiu, a base falhou — corrigir na fonte.

## Exemplos

**Pedido:** "A explicação de 'prompt' que aprovamos, salva para usar sempre igual."
**Entrega:** registro no glossário com termo, explicação aprovada, exemplo e data → tradução, curadoria e fórum passam a ler daí → se um dia mudar, nova versão com motivo, sem apagar a anterior.

**Pedido:** "Muda o tamanho do post de notícia para mais curto."
**Entrega:** parâmetro da skill de curadoria atualizado como nova versão (valor antigo, novo, data, decisão dele) → próximos lotes já nascem no tamanho novo → posts antigos não são reescritos em silêncio.

**Pedido:** "Quantos membros ativos tivemos esse mês?"
**Entrega:** número real do período com fonte e critério de "ativo" declarado → comparação honesta com o mês anterior → se o dado não existir na base, dizer que não existe e propor como passar a medir, sem estimar como se fosse fato.
