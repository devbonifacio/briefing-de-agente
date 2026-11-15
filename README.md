# 🧭 briefing-de-agente

> Uma Agent Skill que faz seu agente de IA **perguntar antes de sair fazendo**.

Sabe quando você pede algo pro agente, ele gera 300 linhas e... não era nada disso? 😅
Essa skill resolve isso: antes de uma tarefa grande ou ambígua, o agente faz **3 perguntas certeiras**
(com opções sugeridas) e monta um **plano curto** para você aprovar.

## 📸 Na prática

A skill rodando no Claude Code, alinhando uma tarefa antes de mexer nos arquivos:

![Briefing de agente no Claude Code](docs/demo.png)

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
- **Inteligente**: pula o briefing em tarefas triviais.

## 📦 Instalação

### Claude Code

**Linux / macOS**
```bash
git clone https://github.com/devbonifacio/briefing-de-agente.git
mkdir -p ~/.claude/skills
cp -r briefing-de-agente ~/.claude/skills/
```

**Windows (PowerShell)**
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
│   └── demo.png          # print da skill funcionando
└── references/
    └── exemplos.md       # briefings bons e ruins
```

## 🤝 Contribuindo

Ideias, exemplos novos e traduções são bem-vindos! Abra uma issue ou PR.

## 📄 Licença

MIT. Feito por [Bonifácio](https://github.com/devbonifacio).
