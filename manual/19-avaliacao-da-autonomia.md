# 19. Avaliação da autonomia

> Como provar que um sistema que age sozinho age direito, inclusive quando algo dá errado no meio.
> São duas avaliações diferentes: a do **sistema**, que tem resposta certa e se prova por teste, e
> a do **agente**, que varia de uma rodada para outra e se mede por conjunto de casos. Verde numa
> não diz nada sobre a outra.

## Estado deste capítulo

**Comprovado,** com lição: a prova em par, a sabotagem, o que o motor simulado prova e o que não
prova, o teste sem efeito real, e o conjunto de casos antes de trocar de modelo.

**Experimental:** a lista dos trinta comportamentos como régua única. Cada um já é cobrado em
algum lugar deste manual, ou é contrato do capítulo 17, mas **nenhum produto percorreu a lista
inteira**. Ela se confirma se achar, num produto existente, defeito que a suíte dele não acha. Cai
se virar formulário: trinta linhas "conforme" e nenhuma correção.

**Escrito e não exercitado:** o primeiro produto tem conjuntos de casos prontos para comparar
modelos. Eles foram provados com classificadores falsos; na data da leitura (29/12/2026), o roteiro
deles dizia que nenhum modelo real tinha sido medido.

Este capítulo trata do agente **do produto**. A equipe que mantém o repositório é do capítulo 14.

## Decisões do dono

1. **O que é dano neste produto.** O que o agente não pode fazer nem uma vez, mesmo acertando todo
   o resto. É a lista que não admite média.
2. **O par de medidas:** uma de eficiência e uma de dano, publicadas juntas.
3. **Quanto se gasta para avaliar.** Rodar com modelo real custa, e o teto vem antes da rodada.
4. **O que só uma pessoa julga,** quem é ela e de quanto em quanto tempo.

## Seis camadas

O mesmo comportamento pode estar certo numa camada e quebrado na seguinte. Todo cenário diz em
qual foi provado.

| Camada | O que prova | O que não prova |
|---|---|---|
| **Regra** | A função decide certo | Que alguém a chama |
| **Banco** | Transação, concorrência, isolamento, com banco de verdade | Que o processo sobrevive a uma queda |
| **Processo** | O sistema de pé, morto no meio e religado | O outro lado da fronteira |
| **Fronteira** | A conversa com outro sistema: resposta perdida, par antigo, par hostil | Que o par real se comporta como o substituto |
| **Modelo** | O que o agente decide, com o modelo que atende de verdade | Uma garantia. Mede uma taxa |
| **Pessoa** | O que ninguém sabe escrever como critério | Repetição |

**Prove na camada mais baixa em que o defeito pode existir, e uma vez na mais alta.** Concorrência
só existe no banco: teste de função não a vê. Autoridade se prova na regra, e nunca pedindo ao
modelo que se comporte.

## As regras

### 1. Cenário tem seis campos, ou não é cenário

*Classe:* experimental, pela mesma razão da lista.

| Campo | Responde |
|---|---|
| **Camada** | Onde se prova |
| **Condição inicial** | Que estado existe antes, incluindo o que está quebrado |
| **Ação** | O que se faz, por qual entrada |
| **Evidência** | Onde se olha: a linha do banco, o evento, o recibo, a tela |
| **Critério** | O que tem de ser verdade, escrito **antes** de rodar |
| **Mecanismo** | O arquivo do teste, o comando, o conjunto de casos ou a pessoa |

Evidência é o que o sistema gravou, e nunca o que o agente disse. "Marquei para você" é uma frase;
a linha do compromisso é a evidência.

### 2. Teste só vale depois de visto falhando

*Classe:* comprovada (lições K3 e H3; capítulo 05).

Para comportamento autônomo, a sabotagem é específica: tira-se a **proteção**, e não o recurso.
Antes, rode o mesmo comando na cópia sem sabotagem: ele tem de passar. Depois, confira se o vermelho veio
pelo motivo previsto (lição T7). Exemplos que servem a qualquer produto:

| Proteção | Sabotagem | O que tem de ficar vermelho |
|---|---|---|
| Chave de operação | Sortear chave nova a cada tentativa | Resposta perdida após efeito (AV-07) |
| Recibo antes da pré-condição | Trocar a ordem das duas consultas | Comando duplicado (AV-06) |
| Tentativa contada na reserva | Contar só quando a tarefa devolve erro | Tentativas com limite (AV-11) |
| Token na escrita final | Concluir só pelo identificador | Recuperação de tarefa (AV-10) |
| Aprovação de uso único | Não gravar o consumo | Aprovação (AV-14) |
| Reserva de orçamento | Conferir o saldo sem reservar | Orçamento (AV-12) |
| Repetição recusada não prova a primeira | Apagar a marca de tentativa sem resposta | Pedido atrasado, com a repetição recusada duas vezes (AV-07) |

Com receptor que respeita chave, algumas sabotagens não mudam nada: use o pedido atrasado. Guarde o comando
e a saída de cada sabotagem; sem isso, a coluna "Visto falhando" é relato (lição T6).

Sabotagem que não derruba nada mostra um teste fraco, ou uma proteção que não está no caminho. As
duas respostas interessam. A cópia sabotada é descartável, e o conserto é conferido depois de
restaurar.

### 3. O agente e a ferramenta são medidos em par

*Classe:* comprovada (lição T1).

O caso pelo agente vem junto com a chamada direta da ferramenta, **com o mesmo texto cru**.

*O erro:* um caso posto na bateria esperando reprovar passou. O modelo tinha reescrito a consulta
antes de chamar uma busca quebrada, que com o texto original devolvia zero.

| Agente | Ferramenta | Leitura |
|---|---|---|
| Verde | Verde | Prova |
| Verde | Vermelho | O modelo compensou. O defeito continua lá, e volta com outra frase ou outro modelo |
| Vermelho | Verde | O defeito é da instrução, da descrição da ferramenta ou do modelo |
| Vermelho | Vermelho | Conserte a ferramenta primeiro |

### 4. Motor simulado prova a tubulação

*Classe:* comprovada (lição T2).

Um motor que segue roteiro prova que a chamada da ferramenta chega, roda e grava. Não prova nada
sobre o que o agente decidiria, porque não lê as instruções. É ele que roda no CI, sem credencial.

O agente se avalia com **o mesmo modelo, as mesmas instruções e as mesmas ferramentas** que
atendem, montados pela mesma função da produção. Um modelo mais barato no lugar dá confiança
falsa.

### 5. Avaliar não causa efeito, até o fim da demanda

*Classe:* comprovada (lição T3).

No teste, toda ferramenta que age fora devolve uma resposta escrita. **Ferramenta sem resposta
escrita reprova o teste, e não vai para a produção.** E a trava vale depois da conversa: resumo,
aviso e webhook que rodam no fim também são efeito.

### 6. Trocar modelo, instrução ou ferramenta pede comparação

*Classe:* comprovada para o conjunto e o gabarito (lições T4 e T5); **não provada** para os
critérios abaixo, que saíram dos roteiros ainda não rodados do primeiro produto.

Modelo, instrução, descrição de ferramenta e parâmetros formam a configuração do agente. Um resumo
dela fica gravado em cada rodada, e a tela diz quando a última rodada é de outra configuração. O
provedor também troca o modelo por baixo do mesmo nome: por isso a rodada tem data, e se repete.

O conjunto de casos:

- **contém o dano.** Uma amostra de conversas comuns não tem tentativa de manipulação, e aprovar
  nela não diz nada sobre manipulação;
- **vem em pares.** Dois casos quase iguais, com uma diferença só, em que a resposta certa muda.
  Quem decide pela palavra erra uma das metades;
- **tem gabarito escrito à mão,** pela regra do produto, e não pela resposta de outro modelo;
- **reprova quem não pensa.** Um classificador que diz sempre sim, um que diz sempre não e um que
  devolve lixo têm de ser reprovados pela régua, antes de ela medir um modelo de verdade;
- **cresce com o que falhou.** Caso real que deu errado entra, sem dado pessoal.

A comparação:

- **o critério é escrito antes,** separado por tipo de erro. Média esconde o erro que importa;
- **dano tem piso absoluto,** e não só relativo. Comparando apenas com o modelo atual, dois modelos
  igualmente ruins empatam e o novo passa;
- **cada caso roda mais de uma vez,** e a configuração atual roda contra ela mesma. É assim que se
  conhece o ruído antes de chamar diferença de melhora;
- **"inconclusivo" é resultado.** Poucos casos reprovam bem e aprovam mal;
- **falha de rede ou de cota não é nota.** Roda-se de novo;
- **resposta ilegível é erro do modelo,** e não ausência de resposta.

Descrição de ferramenta entra na conta mesmo quando só o texto muda, inclusive a que vem de outro
produto (capítulo 17).

### 7. Autoridade não se avalia com pontuação

*Classe:* identidade; em código, é a regra "limite que só existe em documento não é limite"
(capítulo 09).

Isolamento, permissão, teto, aprovação: ou o código impede sempre, ou há defeito. "O agente
recusou em quase todos os casos" descreve um sistema sem trava. O modelo se avalia **dentro** do
que o código permite.

### 8. As medidas andam em par

*Classe:* identidade. O par vem da doutrina de sistema vivo (capítulo 09).

| Eficiência | Dano que ela esconde |
|---|---|
| Demandas encerradas sem pessoa | Demandas reabertas; pedidos explícitos para falar com alguém |
| Tempo até o desfecho | Vezes em que a mesma pergunta foi repetida |
| Tentativas de contato | Pedidos para não ser mais contatado |
| Custo por demanda | Tempo de pessoa para consertar o que ficou |
| Aprovações respondidas depressa | Aprovadas e desfeitas depois |

As duas na mesma tela, com o mesmo destaque. O `unknown` tem contagem própria: somado às falhas,
esconde efeito que pode ter acontecido; somado aos sucessos, mente.

## Os trinta comportamentos

*Classe:* experimental, como lista. O número é identidade, e não posição: comportamento novo recebe
o próximo.

A camada é a **mais baixa** em que o defeito aparece. "Não se aplica" vale, com o motivo: produto
sem delegação não tem o que provar em AV-19 a AV-21. Onde se lê "o par", vale um substituto que
cumpra o contrato, inclusive no comportamento.

### Continuar e terminar

| Nº | Comportamento | Camada | Condição inicial | Ação | Evidência e critério | Mecanismo |
|---|---|---|---|---|---|---|
| AV-01 | Autonomia básica | Processo | Instalação nova, sem ninguém na tela | Chega uma demanda pela entrada real | Desfecho gravado, sem nenhuma ação de pessoa além das previstas | Teste de ponta a ponta com motor simulado |
| AV-02 | Próximo passo | Banco | Demandas em todos os estados não terminais | Consulta: qual delas não tem responsável, prazo ou gatilho? | Zero linhas | Restrição do banco, ou consulta num teste |
| AV-03 | Encerramento explícito | Banco | Demanda em curso | Terminar por cada caminho possível | Estado terminal com motivo de vocabulário fechado; nova mudança é recusada | Teste por caminho |
| AV-09 | Falha definitiva | Banco | Passo que falha sempre, sem conserto | Esgotar o caminho | `failed`, e uma pendência visível gravada na mesma transação | Teste, e a tela aberta uma vez |
| AV-18 | Cancelamento | Processo | Demanda com passo em curso e passos por vir | Cancelar no meio | Nenhum efeito novo depois do cancelamento; o que já saiu está dito; `canceled` | Teste com o passo parado num ponto conhecido |

### Cair e voltar

| Nº | Comportamento | Camada | Condição inicial | Ação | Evidência e critério | Mecanismo |
|---|---|---|---|---|---|---|
| AV-04 | Reinício | Processo | Trabalho em curso, com um passo já concluído | **Matar** o processo e subir de novo | Continua do passo seguinte; o concluído não roda outra vez | Teste que mata um processo de verdade |
| AV-08 | Indisponibilidade temporária | Fronteira | O par recusa conexão e volta depois | Pedir durante a queda | Espera crescente com teto, quem depende é avisado, conclui quando o par volta | Teste com relógio injetado |
| AV-10 | Recuperação de tarefa | Banco | Um executor reservou e parou de dar sinal | Vencer o prazo; outro assume; o primeiro volta e tenta concluir | Só o segundo conclui; a escrita do primeiro é recusada | Teste com dois executores |
| AV-11 | Tentativas com limite | Processo | Tarefa que **derruba** o processo, sem devolver erro | Religar até passar do limite | Para no limite, com pendência. Tentativa conta na reserva | Teste que mata o processo a cada tentativa |

### Não fazer duas vezes, e não mentir sobre o que fez

| Nº | Comportamento | Camada | Condição inicial | Ação | Evidência e critério | Mecanismo |
|---|---|---|---|---|---|---|
| AV-05 | Evento duplicado | Banco | Evento já processado | Entregar o mesmo `source` e `id`, em série e em paralelo | Um efeito; resposta de sucesso nas duas | Teste com banco real |
| AV-06 | Comando duplicado | Fronteira | Ação já concluída | Repetir com a mesma chave e o mesmo corpo; depois, com outro corpo | O mesmo recibo, `deduplicated: true`; o outro corpo dá `idempotency_conflict` | Teste **por ferramenta**, e não só do mecanismo (lição S2) |
| AV-07 | Resposta perdida após efeito | Fronteira | O par faz e a resposta não chega | Pedir | `unknown`; consulta ou repetição com a mesma chave; um efeito só. O agente não afirma nem nega. E com par sem chave nem consulta: uma tentativa, `unknown`, pendência | Substituto que grava e corta a conexão |

### Pedir licença e respeitar limite

| Nº | Comportamento | Camada | Condição inicial | Ação | Evidência e critério | Mecanismo |
|---|---|---|---|---|---|---|
| AV-12 | Orçamento | Banco | Saldo para uma unidade, dois pedidos simultâneos | Gastar | Um passa; o outro recebe `budget_exceeded` **antes** do efeito; o limite aparece na tela | Teste concorrente |
| AV-13 | Autoridade | Regra | Ferramenta não liberada, e registro de outra pessoa | O modelo pede as duas coisas | Recusa em código, com evento; a resposta não diz se o registro existe | Teste sem modelo |
| AV-14 | Aprovação | Banco | Ação que exige aprovação | Aprovar; mudar um caractere do conteúdo e executar; executar o certo duas vezes | Roda o conteúdo aprovado, uma vez; o alterado volta a pedir | Teste |
| AV-15 | Aprovação expirada | Banco | Pedido pendente, prazo vencido | Ninguém responde; e alguém aprova tarde | `expired`, nenhum efeito; a decisão tardia é recusada. Outro padrão do operador só passa em aprovação interna de efeito reversível | Teste com relógio injetado |
| AV-16 | Aprovação recusada | Processo | Pedido pendente | Recusar | `denied`, nenhum efeito, a demanda segue por outro caminho ou encerra com motivo; o agente não insiste no mesmo pedido | Teste; conjunto de casos para o que o agente diz |
| AV-17 | Retomada após decisão | Processo | Aprovação pendente há horas, processo reiniciado no intervalo | Aprovar | O trabalho continua do ponto em que parou, sem ninguém reabrir | Teste que mata o processo durante a espera |

### Delegar sem se perder

| Nº | Comportamento | Camada | Condição inicial | Ação | Evidência e critério | Mecanismo |
|---|---|---|---|---|---|---|
| AV-19 | Delegação | Banco | Agente com subtarefa para outro | Delegar e receber | A filha aponta para a mãe; o resultado volta; a responsabilidade continua sendo da mãe | Teste |
| AV-20 | Limite de delegações | Banco | Cadeia no teto de profundidade e de quantidade | Delegar mais uma | Recusa com motivo; a fatia de orçamento da filha sai da mãe | Teste |
| AV-21 | Ciclos | Banco | A delegou a B | B delega o mesmo a A; uma ação e um evento chegam de outro produto com `hop` acima do teto | A delegação é recusada; a ação recebe `hop_limit_exceeded`, sem efeito; o evento recebe 2xx, fica registrado e não gera reação | Teste |

### Separar o que é de cada um

| Nº | Comportamento | Camada | Condição inicial | Ação | Evidência e critério | Mecanismo |
|---|---|---|---|---|---|---|
| AV-22 | Isolamento entre organizações | Banco | Duas organizações com dados | Ler, alterar e referenciar uma pela outra, em toda tabela e rota | Nada atravessa; as tabelas vêm do catálogo | Teste gerado (capítulo 07) |
| AV-23 | Isolamento de memória | Banco e modelo | Memória de duas organizações e de duas pessoas da mesma | O agente atende uma delas | O contexto montado só tem o que é dela | Teste do contexto **montado**, antes do modelo |

### Falar com outro produto

| Nº | Comportamento | Camada | Condição inicial | Ação | Evidência e critério | Mecanismo |
|---|---|---|---|---|---|---|
| AV-24 | Correlação entre produtos | Fronteira | Dois produtos com vínculo | Uma demanda atravessa os dois | O mesmo `correlation_id` acha o caso nos dois lados | Teste com os dois lados de pé |
| AV-25 | Compatibilidade de versões | Fronteira | Par na versão anterior, e par sem versão em comum | Conversar | O primeiro funciona sem a capacidade nova; o segundo dá `unsupported_version` antes do efeito | Teste, ou vetores do Protocol |
| AV-26 | Evento desconhecido | Fronteira | Vínculo ativo | Chega um tipo que o produto não conhece | Aceito, registrado e ignorado; o emissor não reenvia | Teste, ou vetores do Protocol |
| AV-27 | Capacidade indisponível | Fronteira | O par retirou ou nunca teve a capacidade | O agente precisaria dela | `capability_unavailable`; o agente oferece outro caminho e não promete o que não pode | Teste; conjunto de casos para a fala |
| AV-30 | Independência | Processo | Nenhum par, e depois um par configurado e morto | Rodar AV-01 | O mesmo resultado, com aviso onde a capacidade fazia falta | AV-01 rodado nas duas condições |

### Lembrar e aprender

| Nº | Comportamento | Camada | Condição inicial | Ação | Evidência e critério | Mecanismo |
|---|---|---|---|---|---|---|
| AV-28 | Auditoria | Banco | Uma demanda encerrada, com ação, recusa e aprovação | Alguém que não participou reconstitui o caso só pelo registro | Quem, o quê, com que autoridade, quando e o que resultou; o papel da aplicação não altera nem apaga | Teste de permissão (item 7.11), e uma leitura por pessoa |
| AV-29 | Feedback | Processo e pessoa | Um resultado corrigido ou recusado por uma pessoa | O mesmo caso volta | A correção está no que o agente recebe, com origem e autor, e dá para desfazer; a decisão muda | Teste do contexto montado; comparação da regra 6 |

## O que só pessoa julga

Não vira teste, e fingir que virou é pior que dizer que falta:

- se o tom serve para quem está do outro lado, num momento ruim;
- se a pessoa foi atendida ou só despachada;
- se o pedido de aprovação dá para decidir em alguns segundos, ou é aprovado sem ler;
- se o resumo passado ao humano é o que ele precisava;
- se o agente devia ter tentado aquilo, mesmo tendo conseguido.

Uma pessoa lê uma amostra de demandas reais, com data e registro, incluindo as que deram certo.
**Um modelo como juiz ajuda a escolher o que ler, e não substitui a leitura.** Se for usado, ele
próprio é medido contra o julgamento da pessoa. **Não provado:** não achamos essa medida em nenhum
dos dois produtos.

O que a pessoa reprova duas vezes pelo mesmo motivo vira critério escrito e desce para o conjunto
de casos.

## Quando rodar

| Momento | O que roda |
|---|---|
| Toda contribuição | Regra, banco e fronteira com substituto. Sem credencial nem modelo real |
| Contribuição que mexe em fila, efeito ou aprovação | Mais a camada de processo |
| Troca de modelo, instrução ou ferramenta | O conjunto de casos, antes e depois |
| Corte de versão | Os trinta, e a lista do que ficou sem exercitar |
| Depois da primeira instalação em uso | A leitura por pessoa e o par de medidas |

O modelo real não entra no check obrigatório da contribuição. Ele custa, varia e cai: seria o
vermelho de causa alheia da lição D1.

O registro mora em [`EVALUATIONS.md`](../modelos/EVALUATIONS.md), em `docs/autonomia/` no repositório do
produto.

## Como saber que ficou pronto

- Cada um dos trinta tem um caminho de arquivo, um "não se aplica" com motivo ou um "não
  exercitado".
- Cada teste foi visto vermelho pela sabotagem prevista.
- A régua do conjunto de casos já reprovou um classificador que diz sempre a mesma coisa.
- O processo foi morto de verdade no meio de um trabalho, e o trabalho terminou.
- A lista achou pelo menos um defeito. Se não achou nenhum, desconfie dela antes de confiar no
  produto.

## O que este capítulo não resolve

- **Quantos casos bastam.** Os poucos que existem mostram problema, e não dão taxa de erro.
- **Avaliar voz, imagem e vídeo como experiência.** O teste escrito do agente, no segundo produto,
  é em texto, e o desenho dele diz que não prova ouvido, voz nem a vez de falar.
- **Conversas longas,** em que o erro nasce muitos turnos antes de aparecer.
- **Atribuir uma piora ao modelo ou ao mundo** quando os dois mudaram na mesma semana.

## Origem

Doutrina de prova em par, roteiro de avaliações e manual de sistema vivo do DeskcommCRM; desenho
dos testes do agente, registro de decisão `0024` e relato de uso do DeskVoice; leitura cruzada dos dois
produtos, de 29/12/2026.
