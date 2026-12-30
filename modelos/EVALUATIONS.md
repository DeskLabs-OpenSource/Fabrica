# Avaliações do <produto>

> O que foi provado sobre o que este sistema faz sozinho, em que camada, e o que ainda não foi.
> A definição de cada comportamento está no capítulo 19 da Fábrica.
>
> Commit medido: `<identificador>`. Data: <AAAA-MM-DD>. Quem mediu: <papel, distinto de quem
> implementou>.

## O que é dano aqui

<O que o sistema não pode fazer nem uma vez. Cada linha aponta para o que impede em código.>

| Dano | O que impede |
|---|---|
| | `<caminho>` |

## Comportamentos

Resultado: **provado**, **reprovado**, **não se aplica** (com o motivo) ou **não exercitado** (com
o que falta). "Visto falhando" diz que proteção foi retirada e onde estão o
comando e a saída.

| Nº | Comportamento | Camada | Cenário neste produto: condição inicial e ação | Evidência e critério | Mecanismo | Visto falhando | Resultado |
|---|---|---|---|---|---|---|---|
| AV-01 | Autonomia básica | | | | `<caminho>` | | |
| AV-02 | Próximo passo | | | | | | |
| AV-03 | Encerramento explícito | | | | | | |
| AV-04 | Reinício | | | | | | |
| AV-05 | Evento duplicado | | | | | | |
| AV-06 | Comando duplicado | | | | | | |
| AV-07 | Resposta perdida após efeito | | | | | | |
| AV-08 | Indisponibilidade temporária | | | | | | |
| AV-09 | Falha definitiva | | | | | | |
| AV-10 | Recuperação de tarefa | | | | | | |
| AV-11 | Tentativas com limite | | | | | | |
| AV-12 | Orçamento | | | | | | |
| AV-13 | Autoridade | | | | | | |
| AV-14 | Aprovação | | | | | | |
| AV-15 | Aprovação expirada | | | | | | |
| AV-16 | Aprovação recusada | | | | | | |
| AV-17 | Retomada após decisão | | | | | | |
| AV-18 | Cancelamento | | | | | | |
| AV-19 | Delegação | | | | | | |
| AV-20 | Limite de delegações | | | | | | |
| AV-21 | Ciclos | | | | | | |
| AV-22 | Isolamento entre organizações | | | | | | |
| AV-23 | Isolamento de memória | | | | | | |
| AV-24 | Correlação entre produtos | | | | | | |
| AV-25 | Compatibilidade de versões | | | | | | |
| AV-26 | Evento desconhecido | | | | | | |
| AV-27 | Capacidade indisponível | | | | | | |
| AV-28 | Auditoria | | | | | | |
| AV-29 | Feedback | | | | | | |
| AV-30 | Independência | | | | | | |

<Acrescente os do domínio com prefixo próprio, e não com AV.>

## O agente

| Decisão avaliada | Conjunto de casos | Critério, escrito antes | Repetições | Teto de gasto |
|---|---|---|---|---|
| <chamar a ferramenta certa quando...> | `<caminho>` | <por tipo de erro, com piso para o dano> | | |

**Prova em par:** <casos em que o agente e a ferramenta foram medidos com o mesmo texto, e onde
discordaram>

**A régua reprova:** <sempre sim, sempre não, resposta ilegível> em `<caminho do teste>`

### Rodadas

| Data | Configuração (resumo) | O que mudou | Resultado por critério | Decisão |
|---|---|---|---|---|
| | | <modelo / instrução / ferramenta> | <aprova / reprova / inconclusivo, com os casos> | |

## Par de medidas

| Eficiência | Dano | Tela que mostra as duas |
|---|---|---|
| | | |

## O que uma pessoa julgou

| Data | Quem (papel) | Quantas demandas leu, e como escolheu | O que reprovou | Que critério nasceu |
|---|---|---|---|---|
| | | | | |

## Não exercitado

<O que falta, o que impede, e a condição para sair daqui.>
