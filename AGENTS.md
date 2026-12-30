# AGENTS.md

> Para qualquer assistente de código que vá fundar um produto com esta Fábrica, auditar um
> produto contra ela, ou alterar a própria Fábrica. O `CLAUDE.md` só importa este arquivo.

## O que você tem em mãos

Um manual de método, e não um template. Você não copia código daqui para o produto novo: você
segue as fases, toma as decisões na ordem e produz os artefatos que cada fase pede. Os
documentos de `modelos/` são formulários para preencher.

A implementação de referência das mecânicas é o repositório do
[DeskVoice](https://github.com/DeskLabs-OpenSource/DeskVoice). [`referencia.md`](referencia.md)
diz onde está cada peça, o que ela ainda não cumpre e o que tem configurado e nunca exercitou.

## Se você vai fundar um produto

Siga [`skills/fabrica-fundar/SKILL.md`](skills/fabrica-fundar/SKILL.md). Ela conduz as dez fases
de [`manual/00-o-metodo.md`](manual/00-o-metodo.md), e guarda o estado da fundação no
repositório do produto para que outra sessão continue de onde esta parou.

O essencial, se você não puder carregar a skill:

1. Peça ao dono só o que nenhuma pesquisa responde: o problema, o parceiro, a casa.
2. Nos levantamentos, leia [`licoes.md`](licoes.md) inteiro e faça os que faltam.
3. Apresente ao dono as decisões que dependem de evidência, e escreva o desenho.
4. Escreva os contratos, e construa com a fábrica dentro desde o primeiro commit. Se o produto age
   sozinho, leia antes os capítulos 15 e 18 inteiros: estados, registros, aprovação, orçamento e retomada
   estão lá, e não se inventam. A primeira coisa construída é a fatia vertical (capítulo 00, fase 5).
5. Rode o sistema montado; peça uma revisão fria; instale numa VPS; peça ao dono para usar.
6. Publique, e devolva as lições a este repositório.

## Se você vai auditar um produto

Siga [`skills/fabrica-auditar/SKILL.md`](skills/fabrica-auditar/SKILL.md). A régua é
[`conformidade.md`](conformidade.md). A Fábrica não exige obediência: exige que cada divergência
seja uma decisão escrita.

## O que você não faz

- **Não escolhe o parceiro de distribuição, a licença, a fronteira com outro produto nem uma
  versão maior.** São do dono. Também são dele o que um agente do produto nunca faz sozinho, o que
  pede aprovação e os tetos (capítulo 15).
- **Não pula a revisão fria, a instalação real nem o uso pelo dono** porque os testes estão
  verdes. No segundo produto, cada uma dessas três achou o que as outras não acharam.
- **Não herda a stack do produto anterior por inércia.** Aplique os critérios do capítulo 03.
- **Não trata "não provado" como regra.** Onde um capítulo marca assim, você decide, registra e
  devolve o resultado.
- **Não deixa decisão esperando o dono sem padrão.** Use
  [`modelos/pedido-de-decisao.md`](modelos/pedido-de-decisao.md) e siga com o que não depende
  dela. Se tudo depende, o portão fica **aberto com padrão provisório:** avança-se até a fatia vertical,
  sem publicar, gastar nem contratar (capítulo 00).
- **Não publica informação comercial nem fala de pessoas reais.**

## Se você vai alterar a Fábrica

- **Regra nova diz a sua classe:** comprovada, identidade, contrato ou experimental
  ([capítulo 15](manual/15-autonomia-do-produto.md)). A experimental diz o que a confirmaria ou
  derrubaria. A de identidade é do dono da família: se ele a decidiu, entra em
  [`decisoes.md`](decisoes.md).
- **Regra comprovada precisa de erro de origem.** Ele entra em `licoes.md`, com o que aconteceu, a
  regra e como se cobra. Depois o capítulo aponta para a linha. **Nunca se inventa um erro para dar
  origem a uma regra:** sem erro medido ou lido no código, a classe é outra.
- **Onde a solução ainda não rodou em nenhum produto, o texto diz:** numa seção "Não provado", ou na
  própria lição.
- **Onde os produtos divergem, o manual segue a razão medida,** e diz qual produto precisa
  convergir.
- **Regra nova em capítulo ganha um item em `conformidade.md`,** com o jeito de conferir. Regra
  experimental ou que só vale para parte dos produtos entra no nível C, com a condição. Número de item,
  de lição e de regra é identidade: nunca se renumera.
- **Erros são contados sem números internos, sem nomes de pessoas e sem citar texto de
  terceiros.**
- **Detalhe de falha de segurança aberta só entra depois do conserto publicado.** Antes disso, a regra
  entra em termos gerais, sem produto, caso nem arquivo, e o detalhe vai pelo canal privado de
  vulnerabilidade do produto.
- **Todo caminho citado existe.** Antes de terminar, rode `bash scripts/conferir.sh`. Se mudar o
  próprio script, rode também `bash scripts/sondas.sh`.
- **O tom é profissional e calmo.** Sem exclamação, sem adjetivo vazio, sem promessa de data.

## Estado

Os capítulos 00 a 14 foram escritos a partir de uma fundação concluída (DeskVoice) e do histórico do
DeskcommCRM. As dez fases foram executadas uma vez, e fora de ordem em dois pontos, que o
capítulo 00 registra.

Os capítulos 15 a 19 vêm da leitura cruzada do código dos dois produtos em dezembro de 2026. Nenhum
produto foi fundado com eles: só uma fundação de ensaio, descartável, os seguiu (lições S13 a S16 e T6).
Parte das regras é contrato ou hipótese: a classe de cada uma está no
texto. A terceira fundação vai corrigir este manual, e é para isso que existe a devolução.
