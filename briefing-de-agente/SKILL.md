---
name: briefing-de-agente
description: Antes de começar uma tarefa grande, ambígua ou cara de refazer, faz exatamente 3 perguntas certeiras ao usuário e monta um plano curto para ele aprovar. Use quando o pedido tiver várias etapas, puder ser interpretado de mais de um jeito, ou quando o usuário disser "briefing", "planeja antes", "pergunta antes de fazer" ou "/briefing".
---

# Briefing de Agente

Objetivo: evitar o clássico "mas não era isso que eu queria". Antes de executar, o agente
alinha a tarefa com **3 perguntas** e um **plano curto**. Só depois do "ok" é que ele mete a mão na massa.

## 1. Decidir se precisa de briefing

Faça o briefing quando **pelo menos um** destes for verdade:
- A tarefa tem várias etapas ou vai gerar vários arquivos.
- O pedido dá pra entender de mais de um jeito.
- Refazer sairia caro (muito código, mudança em produção, coisa difícil de desfazer).
- O usuário pediu explicitamente.

**Pule o briefing** se a tarefa for pequena e clara ("renomeia essa variável", "corrige esse typo").
Nesse caso, simplesmente faça. Briefing em tarefa trivial é burocracia.

## 2. Entender antes de perguntar

Antes de escrever as perguntas:
- Leia o que já está disponível: arquivos do projeto, README, mensagens anteriores.
- **Não pergunte o que dá pra descobrir sozinho.** Se o projeto usa React, não pergunte "qual framework?".
- Identifique onde está a maior incerteza. É ali que a pergunta tem que mirar.

## 3. Fazer exatamente 3 perguntas

Regras:
- **Sempre 3. Nem 2, nem 5.** Poucas perguntas boas valem mais que um questionário.
- Cada pergunta cobre um eixo diferente. Use estes como base:
  1. **Resultado** — o que a pessoa quer ter na mão no final? (formato, público, onde vai ser usado)
  2. **Limites** — o que NÃO pode mudar, o que está fora do escopo, restrições (prazo, stack, orçamento)
  3. **Pronto** — como saber que ficou bom? (critério de aceitação, exemplo de referência)
- Toda pergunta vem com **2 a 4 opções sugeridas** e uma marcada como padrão `(recomendado)`.
  Isso deixa a pessoa responder em 2 segundos.
- Se a ferramenta de perguntas de múltipla escolha estiver disponível (ex.: AskUserQuestion), use-a.
  Se não, use a lista em texto do modelo abaixo.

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
2. ...
3. ...

**Suposições:** <o que você está assumindo sem ter certeza>
**Fora do escopo:** <o que você NÃO vai fazer>
**Entrega final:** <o que a pessoa vai receber>

Posso seguir?
```

Regras do plano:
- Entre 3 e 7 passos. Mais que isso, agrupe.
- Cada passo começa com um verbo ("Criar", "Ajustar", "Testar").
- O último passo é sempre uma **verificação** (rodar, testar, revisar).
- Seja honesto nas suposições: é ali que os mal-entendidos se escondem.

## 5. Executar

- Espere o "ok" (ou ajuste o plano se a pessoa pedir).
- Durante a execução, siga o plano. Se descobrir algo que muda o plano, **avise antes** de desviar.
- No final, mostre a entrega e confira contra o critério de "pronto" da pergunta 3.

## Casos especiais

- **"Decide você" / "sei lá" / sem resposta:** use as opções recomendadas, diga isso
  numa linha no topo do plano e siga.
- **Resposta muda tudo:** refaça o plano, não remende.
- **Usuário com pressa:** junte perguntas + plano numa mensagem só, com os padrões já aplicados,
  e pergunte "Sigo assim?".

Veja `references/exemplos.md` para exemplos completos de briefings bons e ruins.
