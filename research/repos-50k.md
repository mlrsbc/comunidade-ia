# Repositórios acima de 50 mil stars para a Comunidade IA — auditoria em 21/12/2026

Candidatos novos/diferentes dos já publicados no portal da Comunidade IA (conferido em 21/12/2026). Nenhum dos 12 repete o portal (Addy Osmani, Matt Pocock, Emil Kowalski, pstack/gstack, Brian Lovin, Anthropic skills, Notion skills/plugin, OpenAI plugins/skills, Vercel agent-skills, Google skills/gemini-skills/demolab, awesome-copilot, cursor/plugins, Shopify AI Toolkit, sandbox-mcp).

Método: stars, forks, arquivamento e último commit na API oficial do GitHub em 21/12/2026 (~07h UTC / 04h Brasília). Licença lida no arquivo LICENSE de cada repo. Facilidade, custo e riscos pelo README oficial. Star mede visibilidade, não qualidade: no fim, dois repos >55 mil stars arquivados.

| Repo | Stars 21/12/2026 | Último commit | Licença | Nota | Veredito |
|---|---:|---|---|---:|---|
| n8n-io/n8n | 214.815 | 21/12/2026 | Sustainable Use (fair-code) + Enterprise | 9,0 | Vale testar |
| microsoft/markitdown | 203.194 | 14/12/2026 | MIT | 9,0 | Vale testar |
| ollama/ollama | 190.906 | 21/12/2026 | MIT (modelos: licença própria) | 9,0 | Vale testar |
| langgenius/dify | 163.436 | 21/12/2026 | Apache 2.0 modificada | 7,5 | Vale testar (nuvem) |
| open-webui/open-webui | 161.616 | 19/12/2026 | Open WebUI License (branding) | 8,0 | Vale testar |
| langflow-ai/langflow | 157.405 | 18/12/2026 | MIT | 8,0 | Vale testar |
| Comfy-Org/ComfyUI | 152.256 | 21/12/2026 | GPL-3.0 | 7,5 | Vale testar (visual) |
| browser-use/browser-use | 124.008 | 16/12/2026 | MIT | 6,5 | Observar |
| openai/whisper | 115.225 | 31/08/2026 | MIT (código e pesos) | 8,0 | Vale testar |
| modelcontextprotocol/servers | 93.054 | 18/12/2026 | Apache 2.0 novo / MIT antigo | 7,0 | Observar/estudar |
| cline/cline | 72.268 | 16/12/2026 | Apache 2.0 | 7,5 | Vale testar (código) |
| Mintplex-Labs/anything-llm | 69.461 | 21/12/2026 | MIT | 8,5 | Vale testar |

Nota = utilidade para comunidade com iniciantes (facilidade × manutenção × custo × risco).

## 1. n8n — automação visual que também monta agentes
- Link: github.com/n8n-io/n8n · 214.815 stars · 61.915 forks
- Faz: automação visual (gatilho → ação → condição), 400+ integrações na descrição (README: 1.500+), agentes com ferramentas, aprovação humana e registro. Código só quando bloco não resolve.
- Para quem: automatizar sem virar programador; quem já programa.
- Facilidade: alta no uso; média instalando (Docker). Nuvem elimina instalação.
- Manutenção: commit 21/12/2026. Licença fair-code Sustainable Use; partes Enterprise (.ee) separadas; vender como serviço tem restrições.
- Custo: gratuito hospedando ou assinatura nuvem; modelo de IA à parte.
- Riscos: credencial real erra em escala. Conta de teste, aprovação humana, nunca compartilhar fluxo com chave.
- Caso: formulário → resumo com IA → planilha → envio ao grupo após aprovação.
- Nota 9,0 — Vale testar.
- Notícia: esteira de fábrica digital, cada bloco passa o trabalho adiante. Analogia: receita em setas, IA como um dos cozinheiros. Na prática, automação visível que o grupo corrige junto. Essencial: poderoso e ativo, licença fair-code, não MIT.

## 2. MarkItDown (Microsoft) — arquivo vira texto que a IA entende
- Link: github.com/microsoft/markitdown · 203.194 stars · 15.616 forks
- Faz: PDF, Word, PowerPoint, Excel, imagem, áudio e HTML para Markdown com títulos, listas, tabelas e links. README: saída para IA/texto, não fidelidade visual.
- Para quem: alimentar IA com documentos sem copiar e colar.
- Facilidade: média. Python, sem janela; primeira vez com passo a passo, depois um comando.
- Manutenção: commit 14/12/2026. MIT. Custo gratuito; nuvem opcional pode custar.
- Riscos: alerta no README — acessa com permissões de quem executa; cuidado com origem desconhecida; PDF escaneado/tabela pode sair imperfeito.
- Caso: apostila em Markdown como base de perguntas e resumos.
- Nota 9,0 — Vale testar.
- Notícia: antes de a IA ler, alguém traduz o arquivo. Analogia: receita à mão para ficha limpa. Na prática, primeira etapa de "converse com meus documentos". Essencial: simples e MIT, pede Python e conferência.

## 3. Ollama — modelo de IA no próprio computador
- Repo: ollama/ollama · 190.906 stars · 19.757 forks
- Faz: instala/executa modelos abertos localmente. README cita nuvem também; local só no modo local.
- Para quem: IA sem mensalidade e sem enviar texto a terceiros; base de outras ferramentas da lista.
- Facilidade: alta instalando (Windows/macOS/Linux) e com modelo pequeno; atenção à memória do PC.
- Manutenção: commit 21/12/2026. MIT do programa; cada modelo tem licença própria.
- Custo: gratuito; custo é hardware. Riscos: modelo pequeno erra mais; baixar só de fonte conhecida.
- Caso: resumir/reescrever textos pessoais offline, sem custo por uso.
- Nota 9,0 — Vale testar.
- Notícia: modelo dentro do computador. Analogia: máquina de café própria, sem fila nem pagar por xícara, mas depende do grão e da máquina. Na prática, testar e manter texto sensível em casa. Essencial: fácil; respeite hardware e licença do modelo.

## 4. Dify — aplicativo de IA com fluxo, documentos e publicação
- Repo: langgenius/dify · 163.436 stars · 25.909 forks
- Faz: agentes/fluxos, base de documentos (RAG), ferramentas, publicação app/API. Nuvem ou Docker Compose.
- Para quem: assistente utilizável por outras pessoas, com tela.
- Facilidade: média-alta na nuvem; baixa instalando (vários serviços).
- Manutenção: commit 21/12/2026. Licença Apache 2.0 modificada, condições comerciais extras.
- Custo: nuvem grátis/paga, servidor próprio, modelo à parte.
- Riscos: sobrepõe n8n/Langflow; app publicado pode expor documento interno.
- Caso: assistente que responde de um manual, link só do grupo.
- Nota 7,5 — Vale testar, nuvem primeiro.
- Notícia: oficina completa de fluxo, documentos e publicação. Analogia: food truck montado, não só a receita. Na prática, mostrar app funcionando ao grupo. Essencial: nuvem antes de assumir servidor.

## 5. Open WebUI — tela de conversa para modelos locais e APIs
- Repo: open-webui/open-webui · 161.616 stars · 23.435 forks
- Faz: chat auto-hospedado offline com Ollama e APIs compatíveis; Docker, pip, desktop em repo separado.
- Para quem: instalou Ollama e quer tela com histórico e vários modelos.
- Facilidade: alta no uso; média instalando (Docker). Desktop reduz barreira.
- Manutenção: commit 19/12/2026. Licença própria Open WebUI, preservar marca; não é MIT.
- Custo: gratuito hospedando; modelo local ou API paga.
- Riscos: expor na internet sem senha forte vira serviço público. Manter local.
- Caso: chat privado em casa comparando modelos locais.
- Nota 8,0 — Vale testar. Ele é tela de chat; AnythingLLM é documentos.
- Notícia: modelo sem tela é motor sem painel; aqui vem o painel. Analogia: volante e banco num motor que já funcionava. Na prática, Ollama sem terminal. Essencial: uso próprio ótimo; licença exige marca.

## 6. Langflow — agentes desenhados em blocos
- Repo: langflow-ai/langflow · 157.405 stars · 10.528 forks
- Faz: construtor visual de agentes/fluxos; fluxo vira API ou servidor MCP; componente alterável em Python. Desktop, Docker, pip.
- Para quem: entender agente peça por peça; ponte para programar.
- Facilidade: média-alta com desktop; conceitos pedem explicação guiada.
- Manutenção: commit 18/12/2026. MIT.
- Custo: gratuito; modelo à parte ou local. Fluxo pode quebrar entre versões.
- Riscos: desenho bonito não garante resposta boa; testar perguntas reais.
- Caso: pergunta, busca em documentos do grupo, resposta com trecho.
- Nota 8,0 — Vale testar. Melhor sala de aula de agentes da lista.
- Notícia: agente vira desenho de caixas ligadas por fios. Analogia: blocos de encaixe antes da marcenaria. Na prática, grupo vê onde resposta nasce e erra. Essencial: MIT e didático; custo está no modelo.

## 7. ComfyUI — criação de imagem/vídeo em nós
- Repo: Comfy-Org/ComfyUI · 152.256 stars · 18.365 forks
- Faz: motor visual por nós para imagem, vídeo, 3D e áudio; desktop, portátil, nuvem. README afirma modelos grandes com 4 GB VRAM + 8 GB RAM (confirmar na máquina). Partner nodes: modelos fechados pagos.
- Para quem: cria visual e quer repetir processo com mesmos parâmetros.
- Facilidade: baixa a média; começar por fluxo pronto, uma peça por vez.
- Manutenção: commit 21/12/2026. GPL-3.0; modelos/nós têm licenças próprias.
- Custo: gratuito local com GPU decente; nuvem/partner pagos.
- Riscos: nó/modelo desconhecido é código de terceiro; direitos de imagem/voz e uso comercial são cuidado próprio.
- Caso: variações da mesma cena mantendo personagem/estilo, fluxo salvo.
- Nota 7,5 — Vale testar para criação visual; demais observar.
- Notícia: caixa-preta vira mesa de som, cada nó um botão visível. Analogia: cozinhar medindo ingredientes, não apertar pronto. Na prática, repetibilidade. Essencial: pede GPU, paciência e licença de cada modelo.

## 8. browser-use — agente que navega na web
- Repo: browser-use/browser-use · 124.008 stars · 13.924 forks
- Faz: biblioteca Python, modelo usa navegador real para abrir, clicar, preencher. Telemetria anonimizada ligada por padrão, desligável.
- Para quem: programa em Python e automatiza site sem API.
- Facilidade: baixa. Python 3.11+, chave de API, ler erro.
- Manutenção: commit 16/12/2026. MIT; nuvem paga separada.
- Custo: tarefa consome modelo; limitar passos/gasto.
- Riscos: maiores da lista. Logado pode comprar/apagar/enviar errado; pode violar termos do site; passar bloqueio anti-robô pede cautela legal/ética. Nunca credencial principal/cartão em teste.
- Caso: coletar preços/horários públicos em tabela para conferência humana.
- Nota 6,5 — Observar, depois de dominar automação com aprovação.
- Notícia: entrega o mouse para a IA. Analogia: estagiário rápido e distraído no navegador. Na prática, economiza cliques sem API. Essencial: página pública, sem login, limite de custo.

## 9. Whisper — transcrever áudio e vídeo localmente
- Repo: openai/whisper · 115.225 stars · 13.973 forks
- Faz: fala multilíngue para texto, tradução de fala, identificação de idioma. Código e pesos MIT.
- Para quem: grava aula, reunião, entrevista, vídeo e precisa de texto.
- Facilidade: média. Python/PyTorch + ffmpeg; depois um comando por arquivo.
- Manutenção: commit 31/08/2026, ritmo menor, maduro, não arquivado. Star é histórico.
- Custo: gratuito; modelo maior pede memória/GPU. Revisar nomes/números em português.
- Riscos: erra com ruído/sotaque; não é registro oficial sem revisão; consentimento para gravar terceiros.
- Caso: áudio do encontro vira texto, resumo e tarefas.
- Nota 8,0 — Vale testar.
- Notícia: ouvido que escreve. Analogia: colega que anota a reunião e troca um nome às vezes. Na prática, legenda, resumo e busca em gravações. Essencial: maduro e MIT; revise antes de publicar.

## 10. Servidores MCP de referência
- Repo: modelcontextprotocol/servers · 93.054 stars · 12.090 forks
- Faz: referência do Model Context Protocol para IA acessar ferramentas/dados com controle. README: exemplos educacionais, não produção.
- Para quem: entender como agentes se conectam a ferramentas.
- Facilidade: baixa a média; configurar cliente MCP e permissões.
- Manutenção: commit 18/12/2026. Licença: novo Apache 2.0, antigo MIT, docs CC-BY-4.0.
- Custo: gratuito; alguns chamam APIs pagas.
- Riscos: servidor MCP é chave que a IA usa na máquina/conta. Só conhecido, acesso mínimo, somente leitura se possível.
- Caso: assistente lê só uma pasta de estudos.
- Nota 7,0 — Observar e estudar.
- Notícia: tomada padrão entre IA e ferramentas. Analogia: mesmo plugue para vários aparelhos. Na prática, ligar IA aos arquivos com permissão controlada. Essencial: estudar; segurança antes de conectar.

## 11. Cline — agente de programação no editor
- Repo: cline/cline · 72.268 stars · 8.199 forks
- Faz: agente aberto no editor, terminal e desktop; lê projeto, altera e roda comandos com aprovação. Vários provedores.
- Para quem: programa um pouco ou quer aprender com projeto pequeno.
- Facilidade: média; julgar alteração exige noção básica.
- Manutenção: commit 16/12/2026. Apache 2.0.
- Custo: programa gratuito; modelo cobra por uso. Acompanhar custo por tarefa.
- Riscos: pode quebrar projeto/comando indesejado. Pasta de teste, Git, aprovação manual.
- Caso: página simples da comunidade, ajustes revisados um a um.
- Nota 7,5 — Vale testar para quem quer programar.
- Notícia: par de programação que mora no editor. Analogia: colega rápido cujas anotações você confere antes de assinar. Na prática, projeto pequeno sai do papel. Essencial: custo é o modelo; aprovação humana não é opcional.

## 12. AnythingLLM — conversar com os próprios documentos
- Repo: Mintplex-Labs/anything-llm · 69.461 stars · 7.898 forks
- Faz: app desktop Windows/macOS/Linux e Docker para documentos, agentes, modelos locais/APIs. Multiusuário só Docker.
- Para quem: iniciante que quer perguntar aos arquivos sem montar peças.
- Facilidade: alta no desktop, caminho mais curto da lista.
- Manutenção: commit 21/12/2026. MIT.
- Custo: gratuito; local pede hardware, API cobra e recebe conteúdo. Documento sensível: modelo local.
- Riscos: resposta confiante pode não estar no documento; pedir trecho e conferir.
- Caso: PDFs/anotações de um tema, perguntas com referência.
- Nota 8,5 — Vale testar. Melhor primeira IA com documentos.
- Notícia: estante que responde. Analogia: bibliotecário que leu a prateleira e aponta a página. Na prática, arquivo parado vira material consultável. Essencial: desktop, MIT, ativo; confira a fonte.

## Fora da lista principal (star não é qualidade)
- FlowiseAI/Flowise: 55.627 stars, arquivado, último push 13/08/2026. Pular para projeto novo.
- microsoft/autogen: 62.011 stars, arquivado, último push 12/11/2026. Só estudo histórico.
- AUTOMATIC1111/stable-diffusion-webui: 165.431 stars, último commit 02/03/2026, ritmo menor que ComfyUI.
- Ativos >50 mil fora por perfil de programador/sobreposição: AutoGPT 188.655, LangChain 151.013, Transformers 170.074, CrewAI 62.096, Mem0 70.767, RAGFlow 95.744. Segunda rodada possível.

## Ordem sugerida de teste
1. AnythingLLM ou Ollama + Open WebUI. 2. MarkItDown. 3. n8n com aprovação humana. 4. Whisper no próximo encontro. 5. Langflow ou Dify (um só). 6. ComfyUI com GPU. 7. Cline em projeto de teste. 8. MCP e browser-use: estudo/observação.

Fontes primárias: portal da Comunidade IA conferido para não repetir; API oficial do GitHub (repo e commits) em 21/12/2026; LICENSE e README de cada repositório. Link de cada repo: github.com seguido de /dono/repo indicado no item.
