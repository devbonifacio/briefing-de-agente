# Exemplos de briefing

## ✅ Exemplo bom: "Cria uma landing page pra minha loja de velas"

```
Antes de começar, 3 perguntas rápidas:

1. Qual o objetivo principal da página?
   a) Vender direto (botão de compra / WhatsApp) (recomendado)
   b) Só apresentar a marca
   c) Captar e-mails para lista

2. Tem alguma restrição de tecnologia ou identidade visual?
   a) Livre, pode escolher stack e cores (recomendado)
   b) Tenho logo e cores, vou mandar
   c) Precisa ser em HTML puro (sem framework)

3. Como você vai saber que ficou bom?
   a) Fica bonita no celular e carrega rápido (recomendado)
   b) Parece com um site de referência que vou mandar
   c) Passa nota alta no Lighthouse

Pode responder tipo "1a 2b 3a", ou "decide você".
```

Usuário: `1a 2b 3a` + manda o logo.

```
## Plano: Landing page da loja de velas

**Objetivo:** página que converte visita em compra pelo WhatsApp.

**Passos:**
1. Extrair paleta de cores do logo.
2. Criar estrutura: hero, produtos em destaque, depoimentos, rodapé com contato.
3. Adicionar botão fixo de WhatsApp no mobile.
4. Otimizar imagens e fontes.
5. Testar em tela de celular e medir tempo de carregamento.

**Suposições:** produtos e preços vêm de uma lista fixa (sem painel admin).
**Fora do escopo:** carrinho de compras, pagamento online.
**Entrega final:** um site pronto para publicar.

Posso seguir?
```

Por que é bom: cada pergunta mira um eixo diferente, todas têm padrão e o plano expõe a suposição
mais arriscada (sem painel admin).

---

## ❌ Exemplo ruim: o questionário infinito

```
1. Qual o nome da loja?
2. Quais cores você gosta?
3. Qual fonte?
4. Quantos produtos?
5. Tem Instagram?
6. Qual framework?
7. ...
```

Por que é ruim: muitas perguntas, nenhuma com sugestão, várias dava pra descobrir sozinho
ou decidir depois. A pessoa desiste antes de responder.

---

## ❌ Exemplo ruim: briefing em tarefa trivial

Usuário: "troca o título da página para 'Bem-vindo'"

Agente: "Antes de começar, 3 perguntas..." 🤦

Por que é ruim: a tarefa é clara e fácil de desfazer. É só fazer.

---

## ✅ Exemplo bom: usuário com pressa

Usuário: "faz um script que organiza meus downloads, rápido"

```
Vou com os padrões, me corrige se algo estiver errado:

1. Organizar por tipo (Imagens, PDFs, Vídeos, Outros) ✔
2. Só mover arquivos, nunca apagar ✔
3. Pronto = rodar uma vez e a pasta ficar organizada, com um resumo do que foi movido ✔

## Plano
1. Criar script em Python que lê a pasta Downloads.
2. Mapear extensões para categorias.
3. Mover arquivos (criando as pastas se precisar).
4. Imprimir resumo.
5. Testar numa pasta de teste antes da real.

Sigo assim?
```
