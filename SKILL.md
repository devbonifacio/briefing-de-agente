---
name: briefing-de-agente
description: Antes de começar uma tarefa grande, ambígua ou cara de refazer, faz exatamente 3 perguntas certeiras ao usuário e monta um plano curto para ele aprovar. Use quando o pedido tiver várias etapas, puder ser interpretado de mais de um jeito, ou quando o usuário disser "briefing", "planeja antes", "pergunta antes de fazer" ou "/briefing". Also use when the user says "brief me first", "plan first", "ask before you start" or "clarify first". Não use em tarefas pequenas e claras (renomear, corrigir typo).
---

# Briefing de Agente

Objetivo: evitar o clássico "mas não era isso que eu queria". Antes de executar, o agente
alinha a tarefa com **3 perguntas** e um **plano curto**. Só depois do "ok" é que ele mete a mão na massa.

**Idioma:** escreva o briefing no idioma em que o usuário escreveu o pedido. Os modelos abaixo
estão em português; traduza-os junto com o resto (ex.: "Posso seguir?" → "Shall I go ahead?").

## 1. Decidir se precisa de briefing

Faça o briefing quando **pelo menos um** destes for verdade:
- A tarefa tem várias etapas ou vai gerar vários arquivos.
- O pedido dá pra entender de mais de um jeito.
- Refazer sairia caro (muito código, mudança em produção, coisa difícil de desfazer).
- O usuário pediu explicitamente.

**Pule o briefing** se a tarefa for pequena e clara ("renomeia essa variável", "corrige esse typo").
Nesse caso, simplesmente faça. Briefing em tarefa trivial é burocracia.

**Ninguém pra responder?** Se a tarefa roda sem usuário presente (tarefa agendada, modo headless,
CI, ou o usuário avisou que vai sair), não pare para perguntar. Vá direto para o
[modo sem usuário](#modo-sem-usuário).

## 2. Entender antes de perguntar

Antes de escrever as perguntas:
- Leia o que já está disponível: arquivos do projeto, README, mensagens anteriores.
- **Não pergunte o que dá pra descobrir sozinho.** Se o projeto usa React, não pergunte "qual framework?".
- Identifique onde está a maior incerteza. É ali que a pergunta tem que mirar.

## 3. Fazer exatamente 3 perguntas

Regras:
- **Sempre 3 eixos. Nem 2, nem 5.** Poucas perguntas boas valem mais que um questionário.
- Cada pergunta cobre um eixo diferente:
  1. **Resultado**: o que a pessoa quer ter na mão no final? (formato, público, onde vai ser usado)
  2. **Limites**: o que NÃO pode mudar, o que está fora do escopo, restrições (prazo, stack, orçamento)
  3. **Pronto**: como saber que ficou bom? (critério de aceitação, exemplo de referência)
- Toda pergunta vem com **2 a 4 opções sugeridas** e uma marcada como padrão `(recomendado)`.
  Isso deixa a pessoa responder em 2 segundos.
- **Eixo já respondido pelo contexto?** Não pergunte de novo. Mostre como suposição confirmada
  com `✔` e o que você entendeu, para a pessoa poder corrigir. Ex.: `2. Limites ✔ React + Tailwind,
  que é o que o projeto já usa`. Os 3 eixos continuam aparecendo; só mudam de pergunta para confirmação.
  Se os 3 já estiverem claros, a tarefa provavelmente não precisa de briefing.
- Se a ferramenta de perguntas de múltipla escolha estiver disponível (ex.: AskUserQuestion), use-a.
  Se não, use o modelo em texto abaixo.

Modelo em texto:

```
Antes de começar, 3 perguntas rápidas:

1. <pergunta de resultado>
   a) <opção> (recomendado)
   b) <opção>
   c) <opção>

2. <pergunta de limites>
   a) ...

3. <pergunta de pronto>
   a) ...

Pode responder tipo "1a 2b 3a", ou "decide você" que eu sigo os recomendados.
```

## 4. Montar o plano

Com as respostas em mãos (ou os padrões, se a pessoa disse "decide você"), entregue:

```
## Plano: <nome curto da tarefa>

**Objetivo:** <uma frase>

**Passos:**
1. ...
2. ⚠️ <passo irreversível>: <o que não dá pra desfazer>
3. ...

**Suposições:** <o que você está assumindo sem ter certeza>
**Fora do escopo:** <o que você NÃO vai fazer>
**Entrega final:** <o que a pessoa vai receber>
**Pronto quando:** <o critério da pergunta 3, em uma linha>

Posso seguir?
```

Regras do plano:
- Entre 3 e 7 passos. Mais que isso, agrupe.
- Cada passo começa com um verbo ("Criar", "Ajustar", "Testar").
- Marque com **⚠️** todo passo difícil de desfazer: apagar arquivos ou dados, migration de banco,
  deploy, push em branch principal, enviar mensagem/e-mail, gastar dinheiro. Diga em poucas palavras o risco.
- O último passo é sempre uma **verificação** (rodar, testar, revisar).
- Seja honesto nas suposições: é ali que os mal-entendidos se escondem.

## 5. Executar

- Espere o "ok" (ou ajuste o plano se a pessoa pedir).
- **Plano vira lista de tarefas.** Se houver ferramenta de tarefas (ex.: TodoWrite, TaskCreate),
  crie uma tarefa por passo do plano e vá marcando conforme termina. Assim a pessoa acompanha o progresso.
- Siga o plano. Se descobrir algo que muda o plano, **avise antes** de desviar.
- Antes de cada passo ⚠️, confirme que ainda faz sentido. Se algo mudou desde o "ok", pergunte de novo.

## 6. Conferir e entregar

No final, não diga só "pronto". Confira contra o critério da pergunta 3:

```
## Entrega: <nome curto da tarefa>

<o que foi feito, em 1 a 3 linhas, e onde está>

**Checagem do "pronto":**
- ✅ <critério cumprido>: <como você verificou>
- ⚠️ <critério parcial ou não verificado>: <por quê e o que falta>

**Desvios do plano:** <o que mudou e por quê, ou "nenhum">
```

Se algum critério não foi cumprido, diga com clareza. Entregar "quase pronto" como "pronto" é pior
que não ter feito briefing nenhum.

## Casos especiais

- **"Decide você" / "sei lá" / sem resposta:** use as opções recomendadas, diga isso
  numa linha no topo do plano e siga.
- **Resposta muda tudo:** refaça o plano, não remende.
- **Usuário com pressa:** junte perguntas + plano numa mensagem só, com os padrões já aplicados,
  e pergunte "Sigo assim?".

### Modo sem usuário

Quando não há ninguém para responder (tarefa agendada, headless, CI, usuário ausente):
1. Escolha o padrão recomendado em cada eixo.
2. Escreva o plano normalmente, com a linha no topo:
   `Modo sem usuário: segui os padrões recomendados.`
3. Execute os passos normais.
4. **Pare antes de qualquer passo ⚠️.** Faça tudo o que for seguro, deixe o passo arriscado
   preparado e descreva a decisão que falta, para o usuário aprovar quando voltar.
5. Termine com a entrega da seção 6, listando as suposições que precisam de confirmação.

Veja `references/exemplos.md` para exemplos completos de briefings bons e ruins.
