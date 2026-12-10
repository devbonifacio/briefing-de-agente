# Changelog

## [1.1.0] - 2026-12-10

### Adicionado
- **Eixo já respondido vira ✔:** se o contexto já responde uma pergunta, a skill mostra a suposição em vez de perguntar de novo.
- **Passos irreversíveis com ⚠️** no plano (apagar, migration, deploy, push na main, enviar mensagem, gastar dinheiro).
- **Seção "Conferir e entregar":** bloco de checagem contra o critério de "pronto" no fim da tarefa.
- **Plano vira lista de tarefas** quando houver ferramenta de tarefas (TodoWrite / TaskCreate).
- **Modo sem usuário** para tarefas agendadas, headless e CI: usa os padrões e para antes de passos ⚠️.
- **Idioma do usuário:** o briefing sai no idioma do pedido. Gatilhos em inglês na descrição.
- README em inglês (`README.en.md`).
- Casos de teste em `evals/casos-de-teste.md`.
- Scripts de instalação `install.sh` e `install.ps1`.
- Novos exemplos em `references/exemplos.md`.
- GIF demo (`docs/demo.gif`) mostrando ✔, ⚠️ e o plano virando tarefas.

## [1.0.0] - 2026-11-15

- Primeira versão: 3 perguntas (resultado, limites, pronto), opções com padrão recomendado, plano curto e modo pressa.
