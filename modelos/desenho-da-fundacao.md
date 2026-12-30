# <Produto>: desenho da fundação

> Data: <AAAA-MM-DD>. Estado: <rascunho | aprovado pelo dono>.
> **[dono]** marca o que o dono decidiu. **[construtor]** marca o que quem escreveu decidiu e
> pode ser revisto. **[provisório]** marca o que é do dono e ele ainda não respondeu.

## Intenção

<Um parágrafo. O que o sistema faz sozinho, para quem, e o que ele não é.>

## Por que agora

<O que existe hoje, o que falta, e a evidência de que alguém quer isso.>

## Decisões do dono

<Só entra aqui o que o dono decidiu de fato. O resto vai em "Decisões do construtor".>

1. **Parceiro de distribuição:** <quem, e onde aparece>
2. **Casa:** <organização, repositório, licença>
3. **Caminho central:** <uma demanda, do começo ao desfecho registrado>
4. **Fronteira:** <relação com cada produto irmão, e com quais conversa, se algum>
5. **<A peça central da stack>:** <escolha>
6. **O que nasce desligado:** <capacidades de risco e a condição para ligar>
7. **Autonomia:** <o que nunca faz sozinho, o que pede aprovação e a quem, tetos, o que é dano>. O
   detalhe está em `docs/autonomia/AUTONOMY.md`. <Ou: nenhum agente causa efeito sozinho, porque...>

## Objetivos da fundação

<Frases no formato "uma pessoa consegue...". Cada uma pode ser demonstrada.>

- Uma pessoa instala numa VPS com um comando, sem editar variável à mão.
- <...>
- Um contribuidor de primeira viagem abre uma boa contribuição guiado pelas skills do
  repositório, e o CI diz de quem é a culpa quando fica vermelho.

## Fora do escopo desta fundação

<O que fica para depois, item por item, com o motivo.>

## Antiobjetivos

Seria um fracasso, mesmo funcionando, se:

- <...>

## Arquitetura

<Um diagrama em texto: as peças, quem fala com quem e por qual protocolo.>

Regras de forma:

- **Um caminho de schema.** <como>
- **Um arquivo por peça.** <quais peças são descobertas por pasta>
- **Uma porta de acesso ao dado por organização.** <qual>
- **Fila.** <como quem consome é acordado>
- **Configuração de operador tem tela.** <o que o arquivo de ambiente guarda>
- **Tudo tem registro.** <qual é a linha do tempo e que tela a mostra>

## Peças e responsabilidades

| Peça | Responsabilidade |
|---|---|
| | |

## Contratos

<Onde estão os formatos exatos entre as peças: tabelas, interfaces, eventos, rotas, variáveis.>

**Efeitos que saem do banco:** <lista. Cada um tem linha em `docs/autonomia/FAILURE-MODES.md`>

**Outros produtos:** <nenhum | quais, e por que o caminho central funciona sem eles>

## Erros que esta fundação fecha

<A única tabela de lições do produto. Uma linha por lição de `licoes.md` que se aplica à fase atual; a
tabela cresce quando a fase muda. O resto vai por grupo, numa linha só, com o motivo: "N, site: fica para
a fase 10".>

| Lição | Regra aqui | O que cobra (caminho), ou "ainda não cobrado" |
|---|---|---|
| | | |

## Decisões do construtor

- **<Tema> [construtor]:** <decisão e razão em uma frase>

## O que fica para quem constrói

<O que não precisa de decisão: nomes internos, organização de componentes, bibliotecas
pequenas, desde que caibam nas regras de forma.>
