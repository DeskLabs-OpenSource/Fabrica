# 16. Orquestração de agentes

> Este capítulo trata dos agentes **do produto**, que atendem a demanda de quem instalou. A equipe
> de agentes que mantém o repositório é outro assunto, e mora no
> [capítulo 14](14-equipe-autonoma.md). Aqui está quando um agente basta, como se define um,
> como um passa trabalho a outro sem perder o dono, o que limita a cadeia e como o caso chega a uma
> pessoa e volta.

## Estado deste capítulo

A **passagem** (trocar quem conduz) existe nos dois produtos. A **delegação com resultado** (pedir
um trabalho a outro agente e receber a resposta) **não existe em nenhum**: as regras 5, 6 e 7 são
desenho proposto, e estão marcadas. As classes de regra são as do
[capítulo 15](15-autonomia-do-produto.md).

## Decisões do dono

1. **Que agentes existem,** e o desfecho de cada um.
2. **Quem pode passar ou delegar para quem.** A lista é fechada, e começa vazia.
3. **Para que pessoa o caso vai** quando nenhum agente resolve, e em quanto tempo.
4. **Quem publica uma versão nova de um agente.**

## As regras

### 1. Um agente basta até prova em contrário

*Classe: experimental. Derruba-se com uma medição em que dividir melhorou o desfecho sem nenhum
dos motivos abaixo.*

Cada agente a mais traz uma emenda, e foi na emenda entre as peças que ficaram os defeitos graves da
segunda fundação (capítulo 00, fase 4). Há quatro motivos para um segundo:

| Motivo | Exemplo | Se não for isto |
|---|---|---|
| **Poderes que não podem conviver** | Quem lê texto de desconhecidos não move dinheiro | Uma ferramenta a menos no mesmo agente |
| **Contexto que não cabe ou que atrapalha** | Conversar com o cliente e preencher o sistema | Instrução mais curta |
| **Trabalho independente ao mesmo tempo** | Três partes que não se leem | Uma tarefa depois da outra |
| **Julgamento de quem não fez** | Avaliar o que outro escreveu (lição H8) | Um teste |

"Fica mais organizado" e "cada um com a sua persona" não são motivos. Papel é configuração.

### 2. O que não precisa de modelo é código

Caminho conhecido se escreve como fluxo, com os passos em ordem, e o agente entra só no passo que
pede julgamento. O modelo é [`modelos/WORKFLOW.md`](../modelos/WORKFLOW.md).

*No segundo produto:* a revisão que abre pendência depois de cada ligação são regras fixas, sem
modelo e sem rede. Ela continua funcionando quando o provedor de IA cai, que é justamente quando
mais ligação termina mal. *Classe: experimental: um produto adota, sem comparação medida.*

### 3. A definição tem versão, e a execução guarda qual usou

*O erro:* no segundo produto, editar um agente sobrescreve a linha. A ligação registra qual agente
atendeu, e não com que instrução. Quando o comportamento muda, não há o que comparar nem para onde
voltar (lição Q4). *Classe: comprovada.*

- **Entra na versão** tudo o que muda o comportamento: instrução, modelo, ferramentas, alcance de
  dados, limites, para quem passa.
- **Fica fora** o que é estado vivo: ligado, pausado, nível de autonomia em vigor.
- **Publicada não se edita.** Publicar troca o ponteiro; voltar é publicar a anterior.
- **O que está em andamento termina na versão em que nasceu.** A exceção é a retirada de poder:
  ferramenta desligada para já, em qualquer versão.
- **O limite declarado na versão vale no caminho que roda** (lição M7). Trocar de executor inclui
  conferir cada limite do anterior.

O formulário é [`modelos/AGENT.md`](../modelos/AGENT.md).

### 4. Passagem e delegação têm nomes diferentes

*Classe: contrato.*

| | Passagem | Delegação |
|---|---|---|
| O que muda | Quem conduz a mesma execução | Nasce uma execução filha |
| Quem é o dono depois | Quem recebeu | Quem pediu |
| O que volta | Nada | Resultado, ou falha com motivo |
| Orçamento | O mesmo relógio e o mesmo teto seguem | Uma fatia, reservada do pai |
| Existe em | Dois produtos | Nenhum |

Na passagem, o relógio e o custo **não zeram**, e vale o menor teto entre os agentes por quem o caso
passou. Quem recebe leva motivo e resumo, num bloco marcado como dado. O destino está pronto antes
de o atual sair: se ele não abre, o atual continua. É assim no segundo produto
(`packages/tools/src/handoff.ts`, `apps/voice/src/call-session.ts`).

### 5. Delegar é fazer um pedido com forma de resposta

**Não provado.** *Classe: experimental. Confirma-se quando um produto fechar uma demanda real por
delegação e o caso ficar mais simples do que com um agente só.*

O pedido leva:

- o objetivo e o critério de pronto;
- o que o filho pode ver e chamar: no máximo o que o pai pode, nunca mais;
- a fatia de orçamento e o prazo, os dois menores que os do pai;
- a forma do resultado, validada na volta;
- a origem: execução pai, raiz, profundidade, `correlation_id`.

A volta é um dos quatro estados terminais (capítulo 15, componente 2), com o resultado ou o motivo,
o que foi gasto e os efeitos causados. **O pai dorme enquanto espera,** e o fim do filho o acorda na
mesma transação em que é gravado. Pai que consulta em laço é a lição F4 outra vez.

Quando o filho falha, o pai escolhe entre quatro saídas escritas de antemão: tentar outra vez, fazer
sem aquilo, entregar parcial dizendo que é parcial, ou chamar uma pessoa. Parcial nunca é
`completed` calado (lição Q6).

### 6. A árvore inteira tem limite, e não só cada passo

*O erro:* no primeiro produto, o assistente respondeu ao atendimento automático de outra empresa, e
os dois robôs conversaram sozinhos por uma hora. Toda trava olhava uma resposta de cada vez, e cada
uma era legítima. O que faltava era contar por conversa (lição Q2). *Classe: comprovada para o teto
por unidade de trabalho; experimental para o resto da tabela.*

| Limite | Conta por | Ao bater |
|---|---|---|
| Passos do agente | Execução | Encerra com motivo |
| Respostas ou efeitos numa janela | Unidade de trabalho, somando agentes; numa conversa, a conversa inteira | Pausa e avisa uma pessoa |
| Passagens | Unidade de trabalho | A próxima só para pessoa |
| Profundidade | Raiz | Recusa a delegação |
| Filhos ao mesmo tempo | Pai | Espera |
| Custo e prazo | Raiz: a soma das fatias cabe no todo | Recusa antes de gastar |
| Saltos entre produtos | Correlação (capítulo 17) | Recusa a ação; registra o evento e não reage |

Os números nascem baixos e vêm de medição (lição D4). O segundo produto usa três passagens por
ligação. Profundidade: comece em um, e escreva por que precisou de dois.

### 7. Ciclo se detecta pela linhagem

**Não provado.** *Classe: experimental.* Contar passagens limita o estrago e não reconhece o laço: A,
B, A é permitido nos dois produtos.

- **Na delegação,** o pedido leva a lista de agentes da raiz até ali. Destino que já está nela com o
  mesmo objetivo é recusado, com motivo próprio.
- **Na passagem,** voltar é às vezes legítimo: a pessoa mudou de assunto. Volta sem fato novo desde
  a última passagem é recusada, e o caso vai para uma pessoa.

### 8. A passagem para uma pessoa é uma peça, com ida e volta

É o invariante 2 do Sistema vivo. Três momentos, e o defeito costuma morar no terceiro.

1. **Ida.** Motivo de uma lista fechada, o que já foi tentado, o que foi prometido, se quem está do
   outro lado sabe. Vira pendência com dono e prazo, e a pessoa confirma que pegou.
2. **Enquanto está com a pessoa.** O agente não age no caso. Quem tinha trabalho em andamento perde
   a vez antes do próximo efeito.
3. **Volta.** Uma função só devolve, chamada pela tela e pela ferramenta, e desfaz tudo o que a ida
   fez. *O erro:* no primeiro produto, a ida ligava três travas, a rota de devolver soltava uma e
   respondia sucesso. O agente ficava mudo (lição Q3).

**O que a pessoa resolveu volta como resultado.** *O erro:* no segundo produto, fechar a pendência
com uma nota não chega ao agente. Na ligação seguinte o assunto só some da lista (lição Q7). No
primeiro, a resposta da pessoa vira uma tarefa que retoma o agente com ela na mão
(`lib/agent-engine/agent/human-cases.ts`): é o desenho a seguir. *Classe: comprovada.*

### 9. Agente não manda em agente

*Classe: contrato.*

- O texto que um agente entrega a outro é **dado**: motivo, resumo, resultado. Entra delimitado, e o
  que vier de quem está sendo atendido continua marcado como tal.
- O poder não viaja no texto. "O responsável já autorizou" escrito num resumo não autoriza: a
  autorização é a linha de aprovação (capítulo 18, regra 12).
- O destino confere as próprias permissões, como faria com qualquer pedido.

### 10. Quem faz não se aprova

*Classe: comprovada na manutenção (lições H4 e H8); experimental no produto.* Se um agente avalia o
trabalho de outro, ele recebe o objetivo e o resultado, e não a conclusão de quem fez. O avaliador
que aprova tudo é medido: entram casos ruins de propósito, e ele precisa reprová-los
(capítulo 19).

## Como saber que ficou pronto

- Para cada agente além do primeiro, está escrito qual dos quatro motivos o justifica.
- Uma execução antiga mostra a versão da definição, e voltar para ela foi exercitado.
- O teste A, B, A termina em recusa ou numa pessoa.
- Duas partes automáticas ligadas uma à outra param sozinhas, e alguém é avisado.
- Um caso foi para uma pessoa, voltou com a resposta dela, e o agente continuou a partir dali.
- Com delegação: o processo foi derrubado com um filho em andamento, e o pai recebeu o desfecho.

## O que este capítulo não resolve

- **Se delegar vale o que custa.** Nenhum produto mediu. O demonstrador do DeskLabs Autonomy
  (repositório ainda privado) foi desenhado para exercitar o mecanismo com provedor simulado. Isso
  provaria a mecânica, e não a utilidade.
- **Agentes de instalações diferentes.** É interoperabilidade (capítulo 17).
- **Como escrever a instrução.** O capítulo 14 tem a forma que serviu à equipe de manutenção.

## Origem

Passagem entre agentes, passagem para pessoa, casos e teto de respostas do DeskcommCRM; passagem
entre agentes, revisão por regras e pendências do DeskVoice; equipe mantenedora, para as regras 1
e 10.
