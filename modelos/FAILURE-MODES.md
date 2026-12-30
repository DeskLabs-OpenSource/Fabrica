# Mapa de falhas do <Produto>

> Todo efeito que sai do banco tem uma linha em "Efeitos". Só o que compromete tem tabela própria. Os
> tipos são os do piso, no capítulo 18 da Fábrica. Linha sem teste diz "não exercitado", e não fica em
> branco.

## Efeitos

| Efeito | Tipo: repetir é aceitável, só gasta ou compromete, e por quê | Destino | Respeita chave de repetição? Por quanto tempo? Onde está dito? | Dá para consultar depois? | Sem as duas coisas: quem confere, e onde? |
|---|---|---|---|---|---|
| <reenviar convite> | <repetir é aceitável, porque chega o mesmo link> | <e-mail> | — | — | — |
| | | | | | |

## <Efeito que compromete>

| O que dá errado | Como se percebe | `outcome` gravado | O que o sistema faz | O que quem depende ouve | Teste |
|---|---|---|---|---|---|
| Recusado antes de sair | | `not_applied` | | | |
| O outro lado recusa | | `not_applied` | | | |
| Prazo vence sem resposta | | `unknown` | | | |
| Aplicado, e a resposta se perde | | `unknown` | | | |
| Resposta fora da forma | | `unknown` | | | |
| O processo morre depois de gravar a intenção | | `unknown` | | | |
| Consulta não acha o recibo, com o primeiro pedido ainda a caminho | | `unknown` | <se o destino respeita a chave, repete com a mesma; senão, espera vencer o `expires_at` e consulta de novo, ou pendência> | | |
| Pedido repetido com a mesma chave | | <o do primeiro> | | | |
| Mesma chave, corpo diferente | | <o do primeiro não muda> | | | |
| Destino sem chave nem consulta, e a resposta se perde | | `unknown` | <não se repete depois que pode ter saído; pendência para uma pessoa> | | |
| O outro lado espera a própria aprovação: recibo `not_applied`, com `state` aberto | | `unknown` | <consulta até o recibo fechar; sem chave nova> | | |
| Execução cancelada, prazo vencido ou capacidade desligada, com o efeito em `unknown` | | <consulta uma vez; sem prova, `unknown`> | | | |
| Outro lado fora do ar por horas | | | | | |

## Falhas de dentro

| O que dá errado | Como se percebe | O que o sistema faz | Onde aparece | Teste |
|---|---|---|---|---|
| Processo morre com tarefa reservada | | | | |
| Tarefa derruba o processo toda vez | | | | |
| Tarefa trava com o processo vivo | | | | |
| Dois processos com a mesma tarefa | | | | |
| Tentativas esgotadas | | | | |
| Fim gravado sem o próximo passo | | | | |
| Aprovação vencida, alterada ou já usada | | | | |
| Duas chamadas disputam o último saldo | | | | |
| Cadeia de agentes ou de produtos em laço | | | | |
| Rotina que roda e não entrega nada | | | | |

## Quem olha

<Onde está a lista dos efeitos em `unknown`, quem a esvazia, e em quanto tempo.>
