# 🧭 briefing-de-agente

🇧🇷 Português | [🇬🇧 English](README.en.md)

![versão](https://img.shields.io/badge/vers%C3%A3o-1.1.0-blue) ![licença](https://img.shields.io/badge/licen%C3%A7a-MIT-green)

> Uma Agent Skill que faz seu agente de IA **perguntar antes de sair fazendo**.

Sabe quando você pede algo pro agente, ele gera 300 linhas e... não era nada disso? 😅
Essa skill resolve isso: antes de uma tarefa grande ou ambígua, o agente faz **3 perguntas certeiras**
(com opções sugeridas) e monta um **plano curto** para você aprovar.

## 📸 Na prática

A skill no Claude Code: pergunta (com ✔ no que já descobriu), monta o plano (com ⚠️ no passo arriscado) e transforma em tarefas:

![Briefing de agente no Claude Code](docs/demo.gif)

## ✨ Como funciona

```
Você: cria uma landing page pra minha loja

Agente: Antes de começar, 3 perguntas rápidas:
  1. Objetivo?        a) Vender (recomendado)  b) Apresentar marca  c) Captar e-mails
  2. Restrições?      a) Livre (recomendado)   b) Tenho logo/cores  c) HTML puro
  3. O que é "pronto"? a) Bonita no celular (recomendado)  b) Igual a uma referência

Você: 1a 2b 3a

Agente: ## Plano ... Posso seguir?
```

- **Sempre 3 perguntas**: resultado, limites e critério de pronto.
- **Opções com padrão recomendado**: responde em 2 segundos, ou diz "decide você".
- **Plano com suposições e fora do escopo**: os mal-entendidos aparecem antes do código.
- **Inteligente**: pula o briefing em tarefas triviais e não pergunta o que o projeto já responde (mostra como `✔`).
- **Passos perigosos com ⚠️**: apagar, migration, deploy... ficam marcados no plano.
- **Entrega conferida**: no fim, checa o resultado contra o critério de "pronto".
- **Funciona sozinha**: em tarefas agendadas/headless, segue os padrões e para antes de qualquer passo ⚠️.
- **Fala a sua língua**: o briefing sai no idioma do pedido.

## 📦 Instalação

### Claude Code

**Jeito rápido (script):**
```bash
git clone https://github.com/devbonifacio/briefing-de-agente.git
cd briefing-de-agente
./install.sh            # Linux / macOS  (use --projeto para instalar só no projeto atual)
.\install.ps1           # Windows PowerShell  (use -Projeto)
```

**Manual, Linux / macOS**
```bash
git clone https://github.com/devbonifacio/briefing-de-agente.git
mkdir -p ~/.claude/skills
cp -r briefing-de-agente ~/.claude/skills/
```

**Manual, Windows (PowerShell)**
```powershell
git clone https://github.com/devbonifacio/briefing-de-agente.git
mkdir $HOME\.claude\skills -Force
Copy-Item -Recurse .\briefing-de-agente $HOME\.claude\skills\
```

Ou só para um projeto: copie a pasta para `.claude/skills/` dentro do projeto.

> ⚠️ O caminho final tem que ser `.claude/skills/briefing-de-agente/SKILL.md`.
> Cuidado para não ficar uma pasta dentro da outra (`briefing-de-agente/briefing-de-agente/`).

Depois, reabra o Claude Code.

### Claude (app)
Compacte a pasta em `.zip` e envie na área de **Skills** das configurações do app.

## 🚀 Uso

Ela ativa sozinha em tarefas grandes ou ambíguas. Para forçar:

```
/briefing-de-agente cria um sistema de login
```
ou simplesmente: *"faz um briefing antes"*.

## 📁 Estrutura

```
briefing-de-agente/
├── SKILL.md              # instruções da skill
├── docs/
│   ├── demo.gif          # a skill funcionando (animado)
│   └── demo.png          # print da v1.0
├── references/
│   └── exemplos.md       # briefings bons e ruins
├── evals/
│   └── casos-de-teste.md # quando deve (e não deve) ativar
├── install.sh            # instalador Linux / macOS
├── install.ps1           # instalador Windows
└── CHANGELOG.md          # histórico de versões
```

## 🤝 Contribuindo

Ideias, exemplos novos e traduções são bem-vindos! Abra uma issue ou PR.

## 📄 Licença

MIT. Feito por [Bonifácio](https://github.com/devbonifacio).
