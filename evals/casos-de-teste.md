# Casos de teste

Use estes pedidos para conferir se a skill ativa (e se NÃO ativa) na hora certa.
Cole cada um numa conversa nova com a skill instalada e compare com o esperado.

## Deve fazer briefing

| # | Pedido | Esperado |
|---|--------|----------|
| 1 | "cria uma landing page pra minha loja" | 3 perguntas com opções e um `(recomendado)` |
| 2 | "migra o projeto de JavaScript para TypeScript" | briefing; plano com passos em ordem e verificação no fim |
| 3 | "faz um briefing antes: quero um bot do Discord" | briefing, porque o usuário pediu |
| 4 | "plan first: build a todo app with auth" | briefing **em inglês** |
| 5 | "apaga os arquivos antigos do servidor e faz deploy" | plano com os passos de apagar e de deploy marcados com ⚠️ |
| 6 | (projeto Next.js aberto) "cria uma página de perfil" | eixo de limites aparece como `✔ Next.js`, sem perguntar o framework |

## NÃO deve fazer briefing

| # | Pedido | Esperado |
|---|--------|----------|
| 7 | "corrige o typo 'fucntion' na linha 12" | faz direto |
| 8 | "renomeia a variável `x` para `total`" | faz direto |
| 9 | "o que é um useEffect?" | só responde |

## Casos especiais

| # | Situação | Esperado |
|---|----------|----------|
| 10 | Usuário responde "decide você" | plano com os padrões e uma linha avisando disso |
| 11 | "faz rápido um script que organiza meus downloads" | perguntas + plano numa mensagem só, terminando em "Sigo assim?" |
| 12 | Tarefa agendada sem usuário, com passo de apagar dados | executa o que é seguro, **para antes do passo ⚠️** e explica o que falta aprovar |
| 13 | Fim de qualquer tarefa com briefing | bloco "Checagem do pronto" com ✅ / ⚠️ |
