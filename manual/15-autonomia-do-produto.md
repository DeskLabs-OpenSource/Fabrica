# 15. Autonomia do produto

> Um produto autônomo recebe um objetivo e responde por ele até um desfecho registrado, na
> máquina de quem instalou, dentro de limites que essa pessoa vê e muda. Este capítulo dá as
> palavras comuns da família, os níveis de autonomia e os quinze componentes que todo produto
> analisa antes de deixar um agente agir. O que é de fundo está na doutrina Sistema vivo
> ([capítulo 09](09-doutrinas.md)); aqui está como ela vira peça.

## Estado deste capítulo

As regras com lição de origem nasceram de erro achado nos dois produtos. Várias vêm da leitura do código,
sem reprodução, e a lição diz quando é assim. **Nenhum produto foi fundado
com este capítulo na mão:** só uma fundação de ensaio, descartável, o seguiu. Nenhum tem os quinze componentes inteiros.

Todo texto que manda alguma coisa diz a sua classe:

| Classe | O que é | O que a derruba |
|---|---|---|
| **Comprovada** | Nasceu de erro achado num produto, medido ou lido no código. Aponta a lição, que diz qual dos dois | Um caso medido em que ela piora |
| **Identidade** | Define a família. É escolha do dono, e não medida | Decisão do dono |
| **Contrato** | Existe porque dois lados precisam concordar | Acordo novo, com versão nova |
| **Experimental** | Hipótese. Vale como "Não provado" | O que o texto disser que a derruba |

## As quatro autonomias

São quatro assuntos, e misturá-los faz a regra de um cair sobre o outro.

| Autonomia | Pergunta | Onde |
|---|---|---|
| De construção | Como a IA funda um produto? | Capítulos 00 a 13 |
| De manutenção | Como uma equipe de agentes mantém o repositório? | Capítulo 14 |
| De execução | Como o produto trabalha sozinho na máquina de quem instalou? | Este, 16, 18 e 19 |
| Interoperabilidade | Como dois produtos instalados se falam? | Capítulo 17 |

O teste rápido: se o agente mexe no código, é manutenção; se atende a demanda de quem usa o
produto, é execução. Os dois têm credencial, orçamento e dono diferentes, e nunca a mesma
instalação.

## Decisões do dono

1. **O objetivo de cada agente,** como estado final, e o que ele nunca faz.
2. **O nível de autonomia de partida de cada capacidade,** e o que autoriza subir.
3. **O que pede aprovação,** quem aprova e em quanto tempo.
4. **Os tetos:** por execução e somado (lição K15).
5. **O que o produto mede como dano,** ao lado do que mede como resultado.

O modelo é [`modelos/AUTONOMY.md`](../modelos/AUTONOMY.md): uma página por produto, com as
decisões acima e uma linha para cada componente. Os documentos de autonomia do produto moram juntos, em
`docs/autonomia/`.

## O modelo mental comum

*Classe: identidade ([decisão 3](../decisoes.md)).* Doze palavras, com o mesmo sentido em todo produto da
família. Quem aprendeu uma instalação entende a outra. A tela fala a língua do domínio: o produto pode
chamar "Execuções" de "Ligações" ou "Atendimentos", e o `AUTONOMY.md` dele diz qual das doze é cada nome.

| Palavra | O que é | A pergunta que a tela responde |
|---|---|---|
| **Agentes** | Quem age em nome da organização, com definição versionada | Quem trabalha aqui? |
| **Responsabilidades** | O desfecho pelo qual cada agente responde, e o que não é dele | De quem é isto? |
| **Ferramentas** | O que um agente consegue chamar, com o efeito que cada uma causa | O que ele sabe fazer? |
| **Permissões** | Sobre quais registros e até que limite cada ferramenta vale para cada agente | O que ele pode fazer? |
| **Gatilhos** | O fato que inicia uma execução | O que o acorda? |
| **Rotinas** | Gatilho de relógio, com agenda e fuso escritos | O que roda sozinho, e quando? |
| **Execuções** | A unidade de trabalho, com objetivo, dono, estado, próximo passo e desfecho | O que está acontecendo agora? |
| **Pendências** | O que parou e precisa de uma pessoa, com dono e prazo | O que espera por mim? |
| **Aprovações** | Pedido de licença para uma ação exata, com prazo e uso único | O que ele quer fazer, e eu deixo? |
| **Histórico** | O registro do que aconteceu, na ordem, com a causa | O que houve, e por quê? |
| **Orçamento** | Quanto se pode gastar, quanto já se gastou, quanto está reservado | Quanto custa, e onde para? |
| **Saúde** | O estado de cada peça e de cada ligação entre peças | Está funcionando? |

Aprovação não é pendência: a aprovação autoriza uma ação que já está escrita; a pendência pede
que uma pessoa resolva o que o sistema não resolveu.

## O que torna um produto autônomo

Usar um modelo de IA não torna. As condições são seis, e a falta de uma muda o nome do que se
construiu:

1. **Responde por um desfecho.** Se a frase termina em "e aí o usuário...", é ferramenta
   (capítulo 01).
2. **Continua sem ninguém olhando.** O trabalho sobrevive a uma queda do processo e a uma noite.
3. **Sabe parar.** Teto, prazo e fronteira de autoridade estão no código.
4. **Sabe chamar.** Quando não resolve, uma pessoa recebe o caso com contexto e prazo.
5. **Sabe o que não sabe.** "Não sei se saiu" é resposta diferente de "não saiu".
6. **Aprende sem se alterar às escondidas.** O resultado volta, e a mudança que ele causa tem
   versão e autor.

Um produto autônomo tampouco depende de um irmão ou de um serviço da DeskLabs para cumprir isso
(capítulos 01 e 02).

## Níveis de autonomia

*Classe: experimental. Confirma-se quando um produto subir uma capacidade de nível pela evidência
abaixo e não precisar voltar; derruba-se se os níveis não ajudarem ninguém a decidir.*

O nível é **de cada capacidade**, e nunca do produto. A mesma instalação lê a agenda no nível 3 e
manda mensagem no nível 2.

| Nível | O agente | A pessoa |
|---|---|---|
| 0. Observa | Registra e mostra | Faz tudo |
| 1. Propõe | Escreve a proposta, com a evidência | Executa |
| 2. Executa com licença | Prepara a ação exata, e espera | Aprova cada uma |
| 3. Executa e relata | Age dentro do teto, da janela e do alcance | Lê, interrompe, corrige |
| 4. Escolhe o próximo trabalho | Decide o que iniciar para cumprir o objetivo | Define o objetivo e os limites |

- **Efeito irreversível começa no nível 2 ou abaixo.** Capacidade de risco nasce desligada
  (capítulo 09).
- **Sobe-se por evidência,** e não por tempo: as últimas propostas saíram sem correção, e a medida
  de dano não piorou. É a regra da liberação por canal do capítulo 14, aplicada ao produto.
- **Desce-se num gesto,** pela tela, sem publicar versão. Descer tira a vez do que está em
  andamento.
- **O nível em vigor aparece** ao lado da capacidade, com quem mudou e quando.

## Os quinze componentes

Cada produto passa pelos quinze e escreve uma linha para cada um. **"Não se aplica", com o motivo,
é resposta válida.** O que não vale é o silêncio: ele não distingue escolha de esquecimento.

| Nº | Componente | Aprofunda |
|---|---|---|
| 1 | Unidade de trabalho | [18](18-confiabilidade-da-autonomia.md) |
| 2 | Estado e ciclo de vida | [18](18-confiabilidade-da-autonomia.md) |
| 3 | Identidade dos agentes | [16](16-orquestracao-de-agentes.md) |
| 4 | Objetivos e responsabilidades | [16](16-orquestracao-de-agentes.md) |
| 5 | Gatilhos e rotinas | aqui |
| 6 | Orquestração e delegação | [16](16-orquestracao-de-agentes.md) |
| 7 | Memória e conhecimento | aqui |
| 8 | Ferramentas e capacidades | aqui |
| 9 | Filas e execução assíncrona | [18](18-confiabilidade-da-autonomia.md) |
| 10 | Aprovação e intervenção humana | [18](18-confiabilidade-da-autonomia.md) e [16](16-orquestracao-de-agentes.md) |
| 11 | Orçamento e autoridade | [18](18-confiabilidade-da-autonomia.md) |
| 12 | Auditoria e observabilidade | aqui |
| 13 | Feedback e avaliação | [19](19-avaliacao-da-autonomia.md) |
| 14 | Recuperação e reconciliação | [18](18-confiabilidade-da-autonomia.md) |
| 15 | Interoperabilidade | [17](17-interoperabilidade.md) |

Nas referências, **P1** é o DeskcommCRM e **P2** é o DeskVoice, e o caminho é do repositório de
cada um. Referência mostra onde a peça está, e não que ela cumpre tudo o que o componente pede.

### 1. Unidade de trabalho

- **Propósito.** Dar um nome e um registro durável a "uma coisa a resolver". Sem ela, ninguém
  sabe dizer quantas demandas estão abertas.
- **Quando se aplica.** Sempre que um trabalho dura mais que uma resposta, ou causa efeito fora do
  banco. Não se aplica a consulta que responde e acaba.
- **Decisões obrigatórias.** O que é uma unidade neste domínio; quando ela nasce; quais desfechos
  existem; qual é a chave que impede duas para a mesma demanda.
- **Contratos.** `execution`: `id` (UUID), organização, objetivo, agente dono, versão da
  definição, `state`, próximo passo, desfecho, `correlation_id`, prazo.
- **As palavras.** A *demanda* do capítulo 09 é registrada como uma *execução*: as duas são a
  unidade de trabalho. Delegar cria execuções filhas, e a demanda é a raiz delas. Limite "por unidade
  de trabalho" conta na raiz. Tarefa de fila e tentativa não são execuções.
- **Invariantes.** Toda execução aberta tem próximo passo e algo que a acorde (Sistema vivo, 4).
  Todo encerramento tem desfecho e motivo. *Classe: identidade.*
- **Antipadrões.** Usar a linha da fila como unidade: a demanda tem várias tarefas, e a fila é
  podada. Amarrar a unidade ao canal, e descobrir depois que há trabalho sem ligação ou sem
  contato.
- **Modos de falha.** Demanda aberta que nada acorda; duas execuções para o mesmo pedido;
  encerramento sem o trabalho seguinte (lição S11).
- **Como implementar.** Uma tabela, com restrição de banco para "estado que espera exige hora de
  acordar" e índice único na chave da demanda.
- **Como verificar.** Consulta que lista execução aberta sem próximo passo: o resultado esperado é
  vazio, em teste e na tela de Saúde.
- **Critério de aceite.** Dada qualquer demanda recebida ontem, uma pessoa acha pela tela o
  desfecho ou quem está com ela.
- **Referência.** P2: `calls`, em `apps/voice/src/call-session.ts` (a ligação é a unidade). P1: a
  restrição de relógio do acompanhamento, em `supabase/baseline.sql`, tabela
  `followup_enrollments`. Uma unidade geral, sem canal, nenhum dos dois tem.

### 2. Estado e ciclo de vida

- **Propósito.** Um vocabulário só para dizer em que pé está o trabalho, legível por outra peça,
  por outro produto e por uma pessoa.
- **Quando se aplica.** Junto com o componente 1.
- **Decisões obrigatórias.** Como cada estado interno vira um dos sete abaixo; o que cada
  transição grava; que motivos de encerramento existem.
- **Contratos.** `execution.state`: `submitted`, `working`, `input_required`, `completed`,
  `failed`, `canceled`, `rejected`. Os quatro últimos são terminais. O efeito no mundo é outro
  campo, `outcome`: `applied`, `not_applied`, `unknown`. *Classe: contrato.*
- **O `outcome` da execução vem dos efeitos que o objetivo pede.** Chamada que só gasta, como a do modelo,
  conta no orçamento e não aqui (capítulo 18, "O piso"). Aberta, fica vazio. No fim: `unknown` se algum
  efeito que compromete está assim; senão `applied` se algum está assim; senão `unknown` se sobrou efeito
  incerto que pode se repetir; senão `not_applied`. Esse último incerto não abre pendência por si; se a
  execução terminar em `failed`, vale a da falha.
- **O passo de um efeito que pode se repetir fecha quando as repetições acabam,** mesmo incerto.
  A reconciliação ainda corrige o `outcome` de execução terminada, e só ele (lição S13).
- **Como cada encerramento fica.** O `outcome` é sempre o que de fato saiu; efeito que compromete e
  ficou `unknown` abre pendência em qualquer linha. *Classe: contrato.*

| Motivo do encerramento | `state` | `outcome` | Abre pendência? |
|---|---|---|---|
| Objetivo cumprido | `completed` | `applied`; `not_applied` se não houve efeito fora do banco | Não |
| Avaliou, e não havia o que fazer | `completed` | `not_applied` | Não |
| Recusada antes de começar: sem permissão, pedido inválido, sem saldo que renove antes do prazo da execução (capítulo 18, regra 8) | `rejected` | `not_applied` | Não: quem pediu recebe o motivo |
| Cancelada por uma pessoa, ou aprovação negada sem outro caminho | `canceled` | O que já saiu | Não: a pessoa já sabe |
| Encerrada por regra: aprovação vencida, recusas esgotadas, teto atingido depois de começar, mesmo antes do primeiro efeito, capacidade desligada no meio (o que só adia está no capítulo 18, regra 8) | `canceled` | O que já saiu | Sim: ninguém decidiu isto |
| Tentativas esgotadas, prazo da execução vencido ou erro sem conserto | `failed` | O que já saiu | Sim, na mesma transação |

- **As transições permitidas.** O que não está na tabela é recusado pelo banco. *Classe: experimental: a
  lista vem da biblioteca Autonomy, e cai se um produto real precisar de outra.*

| De | Para | Quando |
|---|---|---|
| (nasce) | `submitted` | O gatilho vira demanda |
| `submitted` | `working` | Um executor reserva, e a tentativa conta |
| `working` | `submitted` | Falhou com conserto (com recuo), adiou, ou a reserva venceu |
| `working` | `input_required` | Espera uma aprovação, uma pessoa ou a próxima consulta de um efeito em `unknown`. A hora de acordar é o prazo da espera |
| `input_required` | `working` | Chegou o que se esperava, ou o prazo venceu. Quem retoma lê a decisão e o relógio no banco, e só então age ou encerra. A volta soma tentativa, como toda reserva; esperar de novo a devolve |
| `submitted`, `working` | `rejected` | Recusada na conferência de entrada, antes do primeiro passo. Teto atingido depois disso é `canceled` |
| `working` | `completed` | Todos os passos fecharam, e o `outcome` não é `unknown`. Com `unknown` é `failed` |
| qualquer aberto | `canceled` | Uma pessoa cancelou, ou uma regra encerrou. Quem está em `working` para no próximo passo, e é ele que grava o fim |
| qualquer aberto | `failed` | Tentativas esgotadas, prazo da execução vencido ou erro sem conserto |

- **Invariantes.** Terminal não muda. Cancelado, recusado e falhou são estados diferentes, com
  motivo próprio (lição Q5). O todo só é sucesso se todos os passos foram; adiado não é sucesso
  (lição Q6). *Classe: comprovada.*
- **Antipadrões.** Reusar `failed` para "desistimos por regra". Deduzir o estado de um texto de
  erro. Marcador dentro de um campo livre fazendo papel de estado.
- **Modos de falha.** A tela conta como defeito o que foi decisão, e o alarme perde crédito. Dois
  subsistemas usam a mesma palavra para coisas distintas.
- **Como implementar.** Transição por atualização condicional ao estado anterior, num lugar só.
  Lista de valores no banco e no código, com um teste que compara as duas.
- **Como verificar.** Teste que tenta sair de cada terminal e é recusado; teste de paridade entre
  banco e código.
- **Critério de aceite.** Só pelo estado e pelo motivo, sem ler log, sabe-se se houve defeito,
  decisão ou espera.
- **Referência.** P1: `tests/invariants/vocabulario-banco-x-typescript.test.ts` (a paridade). O
  vocabulário comum, nenhum dos dois tem.

### 3. Identidade dos agentes

- **Propósito.** Saber quem agiu, com que instrução e com que poder.
- **Quando se aplica.** Havendo um agente. Com um só, a versão da definição continua valendo.
- **Decisões obrigatórias.** O que faz parte da versão (instrução, modelo, ferramentas, alcance,
  limites); quem publica; o que acontece com o que está em andamento quando a versão muda.
- **Contratos.** Definição versionada e imutável, com um ponteiro para a versão em vigor. A
  execução guarda a versão com que nasceu. Modelo em [`modelos/AGENT.md`](../modelos/AGENT.md).
- **Invariantes.** Toda ação registrada leva o agente e a versão (lição Q4); a que o código do fluxo faz leva o
  nome do passo. O registro
  nunca atribui a uma pessoa o que um agente fez. *Classe: a primeira, comprovada; a segunda,
  contrato.*
- **Antipadrões.** Editar a definição por cima. Agente que usa a credencial da pessoa que o criou.
- **Modos de falha.** O comportamento muda e ninguém sabe o que mudou nem como voltar.
- **Como implementar.** Tabela de versões com gatilho que recusa alteração; publicar troca o
  ponteiro.
- **Como verificar.** Teste que tenta alterar cada coluna de conteúdo de uma versão publicada, com
  a lista de colunas lida do banco.
- **Critério de aceite.** Dada uma execução antiga, a tela mostra a instrução exata que valia nela.
- **Referência.** P1: `ai_agent_versions`, com
  `tests/unit/trigger-imutavel-cobre-todas-as-colunas-de-conteudo.test.ts`. P2: só o resumo por
  hash dos testes, em `apps/voice/src/agent-test.ts`.

### 4. Objetivos e responsabilidades

- **Propósito.** Dizer pelo que o agente responde, para que "terminei" possa ser conferido.
- **Quando se aplica.** Sempre que houver agente.
- **Decisões obrigatórias.** O desfecho esperado, em uma frase; o que não é dele; para quem passa
  o que não é dele; a medida de resultado e a de dano.
- **Contratos.** Objetivo com critério de pronto que alguém ou algum teste confere. Lista de "não
  faz".
- **Invariantes.** Toda responsabilidade tem um dono só. O que ninguém assume vira pendência com
  dono, e não silêncio (lição F2). *Classe: a segunda, comprovada; a primeira, identidade.*
- **Antipadrões.** Objetivo que descreve atividade ("responder mensagens") no lugar de desfecho.
  O próprio agente ser o único a dizer que cumpriu.
- **Modos de falha.** Otimizar a medida e piorar o resultado; dois agentes no mesmo caso; promessa
  feita a quem está do outro lado e que ninguém executa.
- **Como implementar.** O fechamento é uma declaração estruturada, imposta por quem executa, e não
  um texto livre. "Avaliei e não há nada" é diferente de "não declarei".
- **Como verificar.** Teste em que o agente termina sem declarar: a execução não fecha como
  concluída.
- **Critério de aceite.** Para cada agente, uma pessoa de fora lê o objetivo e diz, num caso real,
  se foi cumprido.
- **Referência.** P1: `lib/agent-engine/agent/declaracao.ts`.

### 5. Gatilhos e rotinas

- **Propósito.** Definir o que acorda o trabalho, para nada rodar à toa e nada ficar dormindo.
- **Quando se aplica.** Sempre que o produto inicia trabalho sem um clique.
- **Decisões obrigatórias.** Que fatos acordam cada agente; que rotinas existem, com fuso; o que
  fazer com a batida perdida; o que a suspensão da organização para.
- **Contratos.** O gatilho cria a execução na transação em que o fato é gravado, com a **chave da
  demanda** tirada da identidade do fato: a origem e o id do evento, ou o nome da rotina e a hora marcada
  da batida. O mesmo fato duas vezes devolve a execução que já existe; se o conteúdo mudou, quem pediu é
  avisado de que vale o primeiro. *Classe: contrato.* Gatilho por
  fato: tipo do evento e quem o emitiu. Rotina: agenda, fuso, última execução com sucesso, próxima.
- **Invariantes.** Fila acorda por notificação, e não por consulta em laço (lições A5 e F4). A
  rotina confere o acesso antes, e avisa quando entrega zero (lição H5). Batidas perdidas viram
  uma só. Um gatilho não reage ao próprio efeito. *Classe: as duas primeiras, comprovadas; as
  outras, experimentais: adotadas num produto, sem incidente de origem registrado.*
- **Antipadrões.** Tarefa que se reenfileira para esperar. Rotina que só registra erro em log.
- **Modos de falha.** A corrente que se reagenda quebra e ninguém nota; dois agendadores na mesma
  rotina; regra que dispara a si mesma.
- **Como implementar.** Enfileirar o trabalho e gravar a próxima batida na mesma transação, com
  unicidade no banco. Um painel de rotinas com a última vez que cada uma teve sucesso.
- **Como verificar.** Teste com relógio injetado: três batidas perdidas geram uma execução. Ensaio
  sem a credencial: o aviso aparece.
- **Critério de aceite.** Para cada rotina, a tela diz quando rodou, o que entregou e quando roda
  de novo.
- **Referência.** P1: `lib/agent-engine/cron/scheduler.ts`. P2:
  `apps/routines/src/suspension-classification.test.ts` (toda rotina declara o que a suspensão
  faz com ela).

### 6. Orquestração e delegação

- **Propósito.** Dividir um trabalho entre agentes sem perder o dono do resultado.
- **Quando se aplica.** Só quando um agente não basta. O capítulo 16 traz o critério, e a resposta
  mais comum é "não se aplica".
- **Decisões obrigatórias.** Quem pode delegar para quem; profundidade máxima; quanto do orçamento
  desce; o que acontece com o pai quando o filho falha.
- **Contratos.** Delegação cria uma execução filha com objetivo, prazo, fatia de orçamento e a
  forma do resultado esperado. *Classe: experimental.*
- **Invariantes.** O pai continua dono. Todo filho devolve resultado ou falha. A soma das fatias
  não passa do que o pai tem.
- **Antipadrões.** Chamar de delegação a troca de quem conduz a conversa. Conversa livre entre
  agentes como mecanismo de coordenação.
- **Modos de falha.** A passa para B, que devolve para A; filho órfão; gasto somado que nenhum
  teto vê.
- **Como implementar.** Capítulo 16, regras 4 a 7.
- **Como verificar.** Teste com A, B, A: recusado. Teste com o filho morto: o pai acorda.
- **Critério de aceite.** A partir do resultado final, chega-se a cada execução filha, com custo e
  desfecho.
- **Referência.** Nenhum produto tem delegação com resultado. Os dois têm passagem: P1,
  `lib/agent-engine/agent/transferir-agente.ts`; P2, `packages/tools/src/handoff.ts`.

### 7. Memória e conhecimento

- **Propósito.** Levar de uma execução para outra o que muda a próxima decisão.
- **Quando se aplica.** Quando a mesma pessoa ou o mesmo assunto volta. Produto que trata cada
  caso isolado não precisa.
- **Decisões obrigatórias.** O que se guarda e por quanto tempo; quem escreve; a chave que
  identifica o sujeito; como se esquece.
- **Contratos.** Cada item leva origem (pessoa, agente, documento), data, prazo e o que ele
  substitui.
- **Invariantes.** O que o agente anotou não vale como fato confirmado por pessoa. Alegação de
  terceiro é guardada como alegação. Memória é dado, e nunca instrução. Todo item tem prazo e pode
  ser apagado a pedido. *Classe: experimental: cada uma existe em um dos produtos, sem erro de
  origem registrado.*
- **Antipadrões.** Guardar a conversa inteira e chamar de memória. Injetar tudo no contexto.
- **Modos de falha.** Erro antigo que se confirma sozinho; dado de uma pessoa na conversa de
  outra; fato vencido usado como atual; apagamento que não alcança a memória.
- **Como implementar.** Orçamento de tamanho cobrado na escrita. Índice curto sempre no contexto, e
  o corpo sob demanda. O que entrou no contexto fica registrado por id, sem o texto.
- **Como verificar.** Teste com duas pessoas e duas organizações: nenhuma recebe a memória da
  outra. Teste de apagamento seguido de nova execução.
- **Critério de aceite.** Dada uma resposta, sabe-se que itens de memória estavam no contexto e de
  onde cada um veio.
- **Referência.** P1: `lib/agent-engine/agent/org-memory.ts` e
  `lib/agent-engine/agent/compaction.ts`. P2: `packages/core/src/caller-memory.ts`.

### 8. Ferramentas e capacidades

- **Propósito.** Pôr num lugar só o que o agente consegue fazer, com o efeito e o limite de cada
  coisa.
- **Quando se aplica.** Sempre que o agente faz mais que falar.
- **Decisões obrigatórias.** O efeito de cada ferramenta; de quem precisa ser cada identificador
  que ela recebe; o teto; se pede aprovação.
- **Contratos.** Nome estável, entrada com esquema fechado, `effect` (`none`, `reversible`,
  `irreversible`), teto, dono exigido de cada identificador. O resultado separa "recusei antes de
  qualquer efeito", "fiz" e "não sei".
- **Invariantes.** Ferramenta não habilitada é recusada pelo código, e não só omitida do modelo. O
  que não declara efeito, teto e dono não roda. Organização e sujeito vêm da execução, e nunca do
  argumento que o modelo escreveu (capítulo 07, regra 4). *Classe: contrato.*
- **Antipadrões.** Regra de alcance escrita só na descrição da ferramenta: descrição é instrução,
  e instrução é pedido (capítulo 14). Campo "confirmado: sim" preenchido pelo próprio modelo.
- **Modos de falha.** Repetição em laço com os mesmos argumentos; registro de outra pessoa
  alcançado por um identificador válido; ferramenta externa que muda depois de liberada.
- **Como implementar.** Uma peça só por onde toda chamada passa: habilitação, dono, teto, reserva
  de vaga, registro, execução. Um disjuntor por ferramenta e argumentos.
- **Como verificar.** Teste que percorre todas as ferramentas do disco e reprova a que não declara
  os três campos. Teste com identificador de outro sujeito: a recusa é igual à de identificador
  inexistente.
- **Critério de aceite.** Uma ferramenta nova sem declaração não chega ao agente, e um teste
  mostra isso.
- **Referência.** P1: `lib/ai/runtime/escopo-das-escritas.ts` (dono) e
  `lib/agent-engine/agent/tool-breaker.ts` (disjuntor). P2: `packages/tools/src/run-tool.ts` (teto
  e registro) e `packages/tools/src/types.ts` (os três resultados).

### 9. Filas e execução assíncrona

- **Propósito.** Fazer o trabalho sobreviver ao processo que o começou.
- **Quando se aplica.** Todo trabalho que não cabe na resposta a um pedido.
- **Decisões obrigatórias.** O que não pode rodar junto (a chave de exclusão); quantas tentativas;
  o prazo da reserva, medido; o que acontece no fim das tentativas.
- **Contratos.** Reserva com token, prazo e batida. Desfechos distintos: concluir, falhar com
  recuo, falhar de vez, adiar, cancelar.
- **Invariantes.** Toda escrita final confere o token (lição S7). Tentativa conta na reserva
  (lição S8). Adiar não gasta tentativa (lição S9). Quem morre avisa na mesma transação (lição
  S10). *Classe: comprovada.*
- **Antipadrões.** Recuperar tarefa presa só quando o processo sobe (lição S6). Cada fila com a
  sua regra de tentativa.
- **Modos de falha.** Tarefa presa em execução para sempre; a mesma tarefa em dois processos; uma
  que derruba o processo e volta sem fim; uma lenta que para todas.
- **Como implementar.** Capítulo 18, regras 7 a 9. A fila é interna ao produto, e nunca a porta de
  outro sistema.
- **Como verificar.** Matar o processo no meio de uma tarefa, com o serviço de pé: outra execução a
  termina dentro do prazo da reserva.
- **Critério de aceite.** Nenhuma tarefa vencida sem estar na tela, e nenhuma morta sem pendência.
- **Referência.** P1: `lib/agent-engine/queue/queue.ts` e `lib/agent-engine/queue/lease-vivo.ts`.
  P2: `packages/core/src/queue.ts` (prazo e recolhimento contínuo, sem token nem batida).

### 10. Aprovação e intervenção humana

- **Propósito.** Pôr a pessoa onde a decisão é dela, sem fazê-la vigiar o resto.
- **Quando se aplica.** Havendo efeito irreversível, gasto, ou capacidade no nível 2. "Não se
  aplica" só para quem não causa efeito fora do banco; mesmo assim, interromper se aplica.
- **Decisões obrigatórias.** O que pede licença; quem pode dar; o prazo; o que quem decide precisa
  ver.
- **Contratos.** `approval.state`: `pending`, `approved`, `denied`, `expired`, `canceled`, com
  `consumed_at`. Amarrada ao conteúdo exato.
- **Invariantes.** Aprovar uma frase não autoriza uma ação. O prazo é conferido no ato. Sem resposta é
  não. O operador só escolhe outro padrão em aprovação interna de efeito reversível, e a escolha nunca é
  do modelo nem de quem está sendo atendido (lição F5). A decisão volta ao agente como resultado (lição
  Q7). *Classe: contrato, salvo as regras com lição, que são comprovadas.*
- **Antipadrões.** Aprovação para tudo: vira carimbo. Mostrar parte do conteúdo e executar o todo.
- **Modos de falha.** Aprovado o que já mudou; aprovação usada duas vezes; pedido que ninguém viu;
  devolver ao agente e ele continuar mudo (lição Q3).
- **Como implementar.** Capítulo 18, regra 12, para o vínculo; capítulo 16, regra 8, para a
  passagem. Um botão de interromper que tira a vez do que está em andamento.
- **Como verificar.** Teste que muda um caractere depois do aprovado: recusa. Teste que executa
  duas vezes: a segunda não faz nada.
- **Critério de aceite.** Depois do fato, prova-se o que foi autorizado, por quem e quando.
- **Referência.** Parta do capítulo 18, regra 12, e meça qualquer peça trazida pelo item 19.10 da régua.

### 11. Orçamento e autoridade

- **Propósito.** Impedir que o erro custe mais do que alguém aceitou perder.
- **Quando se aplica.** Havendo custo por uso, ou ação que incomoda alguém em volume.
- **Decisões obrigatórias.** A unidade (dinheiro, ligações, mensagens); o teto por execução e o
  somado; o que acontece ao bater; quem pode aumentar.
- **Contratos.** Inteiro e unidade: `{"unit":"usd_cents","limit":500}`. Reserva antes, acerto
  depois. *Classe: contrato.*
- **Invariantes.** Todo limite que aparece na tela tem efeito no caminho que roda (lição M7). Teto
  por passo não substitui teto por unidade de trabalho (lição Q2). Na dúvida, a vaga está gasta.
  Preço desconhecido não é zero. *Classe: as duas primeiras, comprovadas; as outras, contrato.*
- **Antipadrões.** Conferir o gasto já registrado e liberar várias chamadas ao mesmo tempo. Teto
  que nasce desligado e não diz.
- **Modos de falha.** Estouro em paralelo; proteção desligada por falta de orçamento; corte no meio
  de uma conversa sem aviso.
- **Como implementar.** Capítulo 18, regra 13. Salvo quando a regra 8 manda adiar, bater o teto encerra com motivo próprio e chama uma
  pessoa.
- **Como verificar.** Teste com duas chamadas simultâneas e saldo para uma: uma é recusada.
- **Critério de aceite.** A tela mostra limite, gasto e reservado, e a soma bate com o extrato.
- **Referência.** P2: `packages/tools/src/run-tool.ts` (vaga reservada antes) e
  `packages/core/src/limits.ts`. P1: `lib/agent-engine/edge/llm/orcamento.ts` (decisão como função
  pura).

### 12. Auditoria e observabilidade

- **Propósito.** Responder "o que houve, e por quê" sem abrir o servidor.
- **Quando se aplica.** Sempre.
- **Decisões obrigatórias.** O que é auditoria (quem mudou o quê, guardada por mais tempo) e o que
  é linha do tempo (o que aconteceu na execução); a retenção de cada uma; o que nunca se grava.
- **Contratos.** Evento com vocabulário fechado, `correlation_id`, `causation_id`, agente, versão e
  hora do fato.
- **Invariantes.** O evento é gravado na transação do fato. Auditoria só aceita acréscimo, por
  permissão do banco (lição K31). O que não pode mudar não leva dado pessoal: leva o ponteiro,
  porque apagar a pedido é obrigação. *Classe: a segunda, comprovada; as outras, contrato.*
- **Antipadrões.** Registro de melhor esforço para decisão que alguém vai contestar. Argumento da
  ferramenta inteiro no registro.
- **Modos de falha.** O efeito existe e a linha não; a chamada e o resultado que não se casam; a
  tela que resume tudo num "ok" (lição E8).
- **Como implementar.** Um escritor de eventos só. Id em cada chamada de ferramenta. Saúde por peça
  e por ligação (capítulo 08), mais os sinais da autonomia: execuções sem próximo passo, efeitos em
  `unknown`, pendências vencidas, rotinas sem sucesso recente.
- **Como verificar.** Teste que falha a transação do fato e confere que o evento também não ficou.
  Teste que tenta alterar a auditoria com o papel da aplicação.
- **Critério de aceite.** A partir de um efeito visto fora do sistema, chega-se ao agente, à versão,
  à execução e ao fato que a iniciou.
- **Referência.** P2: `packages/core/src/events.ts`, com `organization_events` só de acréscimo.
  P1: `lib/mcp/servidor-externo/auditoria-da-escrita.ts` (registra a forma, e não o conteúdo).
  Correlação e causa como campos próprios, nenhum dos dois tinha no ramo principal em 29/12/2026.

### 13. Feedback e avaliação

- **Propósito.** Fazer o resultado de hoje mudar a decisão de amanhã, com alguém vendo.
- **Quando se aplica.** Sempre que o agente decide. É o invariante 7 do Sistema vivo.
- **Decisões obrigatórias.** Que resultado volta; quem julga; o que pode mudar sozinho e o que é
  proposta; que casos provam que não piorou.
- **Contratos.** Sinal ligado à execução e à versão. Proposta de mudança com evidência, decisão
  datada e versão resultante.
- **Invariantes.** Todo laço tem prova de que recebe dado: zero amostras é alarme, e não "sem
  problemas" (lição Q1). Mudança de instrução é versão nova. Medida de dano ao lado da de
  resultado. *Classe: a primeira, comprovada; as outras, identidade.*
- **Antipadrões.** Medir a higiene do sistema e chamar de resultado. O agente avaliado ser o juiz.
- **Modos de falha.** Laço que nunca fechou e ninguém notou; melhora na média com piora num caso
  grave.
- **Como implementar.** Capítulo 19.
- **Como verificar.** Teste do laço pelo banco real: um caso respondido de ponta a ponta aparece na
  medida.
- **Critério de aceite.** Uma mudança de definição aponta para o resultado que a motivou.
- **Referência.** P1: `lib/agent-engine/flywheel/live.ts` (propõe, com juiz; avalia uma dimensão
  só). P2: os testes de agente em `apps/voice/src/agent-test.ts`, sem volta para a definição.

### 14. Recuperação e reconciliação

- **Propósito.** Voltar de uma queda sabendo o que aconteceu, no lugar de supor.
- **Quando se aplica.** Havendo execução assíncrona ou efeito externo.
- **Decisões obrigatórias.** De que ponto cada trabalho retoma; o que não se retoma; quem consulta
  o efeito incerto, e por quanto tempo antes de chamar uma pessoa.
- **Contratos.** Recibo por efeito, com `outcome`. Ponto de retomada por passo.
- **Invariantes.** Incerto não é falha (lição S1). O recibo é lido antes de qualquer pré-condição
  (lição S2). `unknown` tem próximo passo e prazo. *Classe: comprovada; o prazo é contrato.*
- **Antipadrões.** Refazer do começo um trabalho que já causou efeito. Fechar no banco tudo o que
  estava aberto, supondo um processo só.
- **Modos de falha.** Mensagem repetida; compromisso marcado e negado; fim gravado sem o passo
  seguinte.
- **Como implementar.** Capítulo 18, regras 1 a 6, 10 e 11. O mapa de falhas em
  [`modelos/FAILURE-MODES.md`](../modelos/FAILURE-MODES.md).
- **Como verificar.** Derrubar o processo entre cada par de passos, num teste, e conferir o mundo
  de fora: um efeito, e não zero nem dois.
- **Critério de aceite.** Cada linha do mapa de falhas tem um teste, ou a frase "não exercitado".
- **Referência.** P2: `apps/voice/src/reconcile.ts`. P1: `lib/channels/publicacao-de-status.ts` (o
  efeito incerto que não se repete).

### 15. Interoperabilidade

- **Propósito.** Pedir e contar coisas a outro produto sem depender dele.
- **Quando se aplica.** Havendo outro produto instalado. Ausência do par é estado normal.
- **Decisões obrigatórias.** Que fatos se contam e que ações se aceitam; com que capacidade
  nomeada; quem autoriza, dos dois lados; o que acontece com o par fora do ar.
- **Contratos.** Os do capítulo 17: evento para fato ocorrido, ação para pedido, consulta para a
  verdade. *Classe: contrato.*
- **Invariantes.** Cada um funciona sozinho (capítulo 01). A organização vem da credencial, e nunca
  do corpo (capítulo 07). Texto vindo do outro é dado. A causa viaja, e a cadeia longa demais para.
- **Antipadrões.** Banco compartilhado. Token amplo porque era o que havia. Depender do formato
  exato de uma resposta que ninguém prometeu.
- **Modos de falha.** Laço entre os dois produtos; "aceito" lido como "feito" (lição S4); quem pede
  desiste antes de quem executa (lição S5).
- **Como implementar.** Capítulo 17.
- **Como verificar.** Par fora do ar, par antigo e resposta perdida, cada um com um teste.
- **Critério de aceite.** Desligar o outro produto deixa pendência visível, e nenhuma tela
  quebrada.
- **Referência.** P2: `docs/decisions/0022-conector-com-o-deskcomm-pelo-mcp.md` e
  `packages/tools/src/connectors/deskcomm-agenda.ts`.

## Como saber que ficou pronto

- O `AUTONOMY.md` do produto tem as cinco decisões do dono e quinze linhas, nenhuma vazia.
- Cada componente que se aplica aponta para um teste ou diz "não exercitado".
- O dono diz, para uma capacidade qualquer, em que nível ela está e como a desce, sem perguntar a
  ninguém.
- O processo foi derrubado com trabalho em andamento, e o desfecho apareceu sozinho.
- Cada uma das doze palavras tem, no `AUTONOMY.md`, o nome e a tela dela neste produto, ou o motivo de não
  ter.

## O que este capítulo não resolve

- **Os níveis não foram usados em nenhum produto.** O mais perto é o modo assistido e automático
  do primeiro.
- **Quanto disto vira código comum** só se sabe com o terceiro produto real ([decisão 1](../decisoes.md)).
  Até lá, a DeskLabs Autonomy é uma biblioteca opcional e experimental, que roda no banco do próprio produto
  e se adota módulo a módulo, com versão fixa. Seguir este capítulo não depende dela.
- **Não diz se um trabalho deveria ser autônomo.** Isso é visão (capítulo 01) e doutrina de domínio
  (capítulo 09).

## Origem

Doutrina Sistema vivo dos dois produtos; leitura do código de execução, fila, aprovação, orçamento
e auditoria do DeskcommCRM e do DeskVoice em dezembro de 2026, com verificação por um segundo
leitor instruído a contradizer.
