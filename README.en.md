# 🧭 briefing-de-agente

[🇧🇷 Português](README.md) | 🇬🇧 English

![version](https://img.shields.io/badge/version-1.1.0-blue) ![license](https://img.shields.io/badge/license-MIT-green)

> An Agent Skill that makes your AI agent **ask before it builds**.

You ask the agent for something, it writes 300 lines and... that's not what you wanted. 😅
This skill fixes that: before a big or ambiguous task, the agent asks **3 sharp questions**
(with suggested answers) and writes a **short plan** for you to approve.

The skill's instructions are written in Portuguese, but **the briefing comes out in whatever language
you write in**. Ask in English, get an English briefing.

## 📸 In action

![Agent briefing in Claude Code](docs/demo.gif)

## ✨ How it works

```
You: build a landing page for my shop

Agent: Before I start, 3 quick questions:
  1. Goal?          a) Sell (recommended)  b) Show the brand  c) Collect emails
  2. Constraints?   a) Free choice (recommended)  b) I have a logo/colors  c) Plain HTML
  3. What's "done"? a) Looks great on mobile (recommended)  b) Matches a reference

You: 1a 2b 3a

Agent: ## Plan ... Shall I go ahead?
```

- **Always 3 axes:** outcome, limits and definition of done.
- **Suggested answers with a default:** reply in 2 seconds, or say "you decide".
- **Doesn't ask what it can find out:** if the project already answers an axis, it shows it as `✔` instead.
- **Plan with assumptions and out-of-scope:** misunderstandings show up before the code does.
- **Risky steps flagged with ⚠️:** deleting, migrations, deploys.
- **Checked delivery:** at the end, it checks the result against your definition of done.
- **Works unattended:** in scheduled/headless runs it follows the defaults and stops before any ⚠️ step.
- **Skips trivial tasks:** no briefing for "fix this typo".

## 📦 Install

### Claude Code

```bash
git clone https://github.com/devbonifacio/briefing-de-agente.git
cd briefing-de-agente
./install.sh            # Linux / macOS   (--projeto = current project only)
.\install.ps1           # Windows PowerShell   (-Projeto)
```

The final path must be `.claude/skills/briefing-de-agente/SKILL.md`. Restart Claude Code afterwards.

### Claude (app)
Zip the folder and upload it in the **Skills** section of the app settings.

## 🚀 Usage

It triggers on its own for big or ambiguous tasks. To force it:

```
/briefing-de-agente build a login system
```
or just say *"plan first"* / *"brief me before you start"*.

## 🧪 Tests

`evals/casos-de-teste.md` lists prompts that should (and should not) trigger the skill.

## 🤝 Contributing

Ideas, examples and translations are welcome. Open an issue or PR.

## 📄 License

MIT. Made by [Bonifácio](https://github.com/devbonifacio).
