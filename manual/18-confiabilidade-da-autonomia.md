# 18. Confiabilidade da autonomia

> Um sistema que age sozinho erra de dois jeitos que uma tela não erra: faz duas vezes, ou diz que
> não fez o que fez. O código dos dois produtos permitia os dois jeitos, e num deles a repetição foi
> vista. Este capítulo diz como causar um efeito fora do banco, como lidar com o que não se sabe, como
> retomar depois de uma queda e como a aprovação e o orçamento seguram a ação de verdade.

## Estado deste capítulo

As regras 1 a 10 nasceram de erro achado nos produtos. **Boa parte foi achada na leitura do código e
não reproduzida**, e cada lição do grupo S diz qual. A 11 e a 13 são prática de um produto, e a 12 é
contrato; parte das três ganhou erro de origem numa fundação de ensaio (lições S13, S14 e S16), e a 12,
também no segundo produto (lição S20). Nenhum produto cumpre as treze. As classes são as do
[capítulo 15](15-autonomia-do-produto.md).

## Decisões a registrar

| Decisão | Ponto de partida |
|---|---|
| Que efeitos saem do banco? | Uma lista curta, cada um com alvo, chave e jeito de consultar |
| Que receptor respeita chave de repetição, e por quanto tempo? | O que ele declara, por operação. Sem declaração: não respeita |
| Quem resolve um efeito incerto, e em quanto tempo? | O sistema consulta; vencido o prazo, uma pessoa |
| Prazo da reserva e da batida | Medidos: acima da execução legítima mais longa que se observou |
| Quantas tentativas | Um número por produto, contado igual em toda fila |
| O que pede aprovação, e por quanto tempo ela vale | Efeito irreversível; minutos ou horas, e nunca sem prazo |

## O piso: quanto disto um efeito pede

*Classe: experimental: nenhum produto classificou os efeitos assim. Cai se um efeito dos três primeiros
tipos causar dano por ter saído duas vezes.*

O maquinário deste capítulo é para o efeito que compromete alguém. Os outros pedem menos:

| Tipo | Exemplo | O que se faz |
|---|---|---|
| **Passo local repetível** | Gravar ou refazer um arquivo no disco da instalação | Não é efeito externo. O nome vem do conteúdo, e a gravação é em temporário, com troca de nome no fim. Tem cota, limpeza de temporário órfão, prazo de guarda, e o backup diz se o leva |
| **Repetir é aceitável** | Reenviar um convite | Uma linha no mapa de falhas: "repetir é aceitável, porque...". Nada mais |
| **Só gasta** | Chamada paga a modelo, sem chave nem consulta | Repete, com limite curto. Cada tentativa sem resposta conta a reserva como gasta e fica registrada na execução. Não vira tarefa para uma pessoa. A tentativa seguinte é outra operação, com reserva própria. Falha local depois da resposta, como disco cheio, não é falta de resposta: guarda-se o que chegou, e não se paga de novo (lição S19). Confere-se o espaço antes de pagar; se mesmo assim não couber, a execução encerra em `failed`, sem nova chamada |
| **Compromete** | Mensagem a cliente, compromisso, pagamento, publicação, apagamento, gasto acima do que o dono aceita perder numa execução | Todas as regras abaixo |

Na dúvida entre dois tipos, vale o de baixo.

## A ordem de um efeito externo

É o resumo das regras. Cada passo existe porque o processo pode morrer entre ele e o seguinte.

1. **Procurar o efeito** pela operação, que é a execução mais o nome do passo. É assim que a retomada acha a
   chave que gravou antes de cair. Achou o recibo: devolve o que está lá, e termina. Achou a intenção sem
   recibo: se a tentativa que a gravou ainda está no prazo da chamada, outro está fazendo, e se espera. Se o
   prazo venceu, é `unknown`: segue pela regra 2, com a chave que está gravada.
2. **Conferir** permissão, teto e aprovação.
3. **Gravar a intenção, numa transação:** chave, alvo, resumo do corpo, vaga de orçamento reservada,
   aprovação consumida, se ainda não foi num passo anterior. Confirmar.
4. **Conferir que a reserva da tarefa ainda é sua.**
5. **Chamar,** com a chave e um prazo.
6. **Gravar o recibo e o próximo passo, numa transação,** conferindo o token da reserva.

| Morreu entre | O que se sabe | O que a retomada faz |
|---|---|---|
| 2 e 3 | Nada saiu | Começa de novo |
| 3 e 5 | Pode ter saído: quem retoma não distingue | Trata como `unknown` |
| 5 e 6 | Pode ter saído | Trata como `unknown` |
| depois do 6 | Tudo | Segue do próximo passo |

### Os registros mínimos

*Classe: experimental, como lista: é o menor conjunto que cobre as treze regras, e nenhum produto a seguiu
ainda. Os nomes de estado e de desfecho são contrato.* Todo registro leva a organização (capítulo 07). Os
nomes de tabela são livres.

| Registro | O que guarda | O que o banco recusa |
|---|---|---|
| **Execução** | Objetivo, agente e versão, `state`, `outcome`, próximo passo e hora de acordar, tentativas e máximo, token e prazo da reserva, até quando a batida renova, prazo da execução, pedido de cancelamento, chave da demanda, `correlation_id`, `causation_id` | Duas com a mesma chave da demanda; aberta, fora de `working`, sem hora de acordar; em `working` sem reserva; sair de terminal; `completed` com `outcome` em `unknown` |
| **Passo** | Execução, nome do passo, resultado | O mesmo passo gravado duas vezes |
| **Efeito** | Operação (execução e passo), chave, alvo, corpo e resumo dele, `expires_at`, `outcome` (nasce `unknown`), prazo da tentativa em curso, quantas tentativas estão sem resposta (soma antes de chamar; só a desconta uma resposta clara daquela tentativa, ou a prova de que ela não saiu. Resposta clara é `applied`, `not_applied` com `state` terminal, ou recusa; erro interno do outro lado, resposta fora da forma e "ainda em andamento" não descontam), hora da próxima consulta enquanto `unknown`, recibo, como se soube | Dois efeitos para a mesma operação; mudar o que já é `applied` ou `not_applied` |
| **Aprovação** | Ação, conteúdo inteiro e resumo dele, quem pediu, prazo, `state`, quem decidiu, quando e por quê, `consumed_at` | Mudar o conteúdo; decidir duas vezes, mesmo que igual; consumir a que não está `approved`, ou a já consumida |
| **Orçamento** | Unidade, alcance (a execução, ou a janela somada), reservado, gasto | Reservar acima do limite |
| **Reserva de orçamento** | Orçamento, operação, valor, estado: reservada, acertada com o custo real, devolvida | Duas para a mesma operação no mesmo orçamento |
| **Pendência** | Execução, motivo, dono, prazo, o que a pessoa resolveu | — |
| **Evento** | O fato, a hora, o agente e a versão, `correlation_id`, `causation_id` | Alterar e apagar, para o papel da aplicação |

A linha da execução pode guardar a própria reserva, sem tabela de tarefas, se roda um trabalho por vez e
não é podada. O limite do orçamento se lê da configuração no ato de reservar, e não de uma cópia: a cópia
ignora o teto que o operador acabou de baixar (lição S14).

## As regras

### 1. O estado do trabalho e o efeito no mundo são dois campos

`state` diz em que pé está a execução. `outcome` diz o que aconteceu lá fora: `applied`,
`not_applied`, `unknown`. Uma execução pode falhar com o efeito aplicado, e quem lê só o estado
conclui o contrário.

*O erro:* nos dois produtos, "falhou" queria dizer às vezes "desistimos por regra", às vezes
"acabaram as tentativas" e às vezes "não sei" (lições Q5 e S1). *Classe: comprovada; os nomes são
contrato.*

### 2. Incerto não é falha

Depois que o pedido saiu, tudo o que não é uma resposta clara é `unknown`.

| O que aconteceu | `outcome` | Repetir? |
|---|---|---|
| Recusado antes de sair: validação, endereço, conexão recusada | `not_applied` | Sim, se a causa passar |
| O outro lado recusou e disse por quê | `not_applied` | Não, sem mudar o pedido |
| Confirmado | `applied` | Não |
| Prazo vencido, conexão caída, erro interno do outro lado, resposta fora da forma | `unknown` | **Só pelas saídas abaixo** |

**`not_applied` com `state` aberto não encerra o efeito.** É o recibo de quem ainda espera, por exemplo, a
aprovação da própria casa: a ação pode sair depois. Aqui o efeito segue `unknown`, sem chave nova, e se
consulta até o recibo fechar.

Conexão recusada não encerra o efeito: enquanto se tenta de novo, ele segue aberto, com a mesma chave e a
mesma licença. `not_applied` se grava na desistência.

*O erro:* nos dois produtos, a mensagem cujo envio passou do prazo era tratada como não enviada. Num,
a fila trocava a chave e tentava de novo; no outro, a rotina repetia sem chave, e o agente dizia a
quem ligou que não tinha conseguido (lição S1).

`unknown` tem três saídas, e nenhuma é repetir às cegas:

1. **Consultar** o recibo ou o estado no outro lado. Não achar o recibo vale para aquele instante, e só
   se o receptor declarar que a ausência é prova: o primeiro pedido ainda pode estar a caminho. A
   ausência autoriza repetir com a **mesma** chave, se o receptor a respeita; se não respeita, espera-se
   vencer o `expires_at` e consulta-se de novo, ou vai para uma pessoa. Passada a validade da chave, contada
   do primeiro envio, o recibo pode ter sido apagado: a ausência não prova mais nada, e vai para uma pessoa.
   Dentro dela, a ausência só vira `not_applied` definitivo, que libera chave
   nova, em dois casos: venceu o `expires_at` que foi no pedido e uma consulta começada **depois** disso também não achou (lição S18); ou
   nenhuma tentativa ficou sem resposta clara. Por isso a validade da chave é maior que o `expires_at`, com
   folga para essa consulta: com as duas iguais, a ausência não conclui nada. Se o destino não aceita `expires_at`, ela nunca
   prova, e o tempo limite da chamada não o substitui. Chave nova é operação nova: outro nome de passo na mesma execução,
   com licença e reserva próprias.
2. **Repetir com a mesma chave e o mesmo corpo,** num receptor que declara respeitá-la e dentro da
   validade dela. Do lado do receptor, só isso basta: `absence_is_proof` serve apenas para concluir
   `not_applied`. Do seu lado, a capacidade ainda tem de estar ligada (regra 12).
3. **Uma pessoa.** Vira pendência, com o que conferir e onde. O que ela conferiu grava o `outcome` do efeito
   e acerta a verba, com quem e quando; fechar só a pendência deixa a reserva presa (lição S13).

**Prazo, cancelamento e capacidade desligada não atropelam a dúvida.** Antes de obedecer a um deles, consulta-se uma vez o
efeito incerto, se o destino permite, venha o pedido de onde vier. Sem prova, a execução encerra com `outcome` em `unknown` e
pendência, e a reconciliação continua atrás dele (lição S13).

Recusa ou conexão recusada na repetição de um pedido incerto não prova que o primeiro falhou: "horário
ocupado" pode ser a própria marcação.

Enquanto isso, o agente diz o que sabe: "pedi, e ainda não tenho a confirmação". *Classe:
comprovada.*

**A melhor prova pode já estar chegando.** Se o canal devolve um eco do que foi enviado, é ele que
fecha a dúvida. O estado precisa existir para o eco ter onde encaixar.

### 3. A chave é da operação, e nasce antes do efeito

- **Uma por intenção,** em formato de identificador aleatório. O resumo dos argumentos não serve:
  marcar em A, mudar para B, voltar para A e ir de novo para B são quatro intenções, e as repetidas
  têm os mesmos argumentos.
- **Se quem emite o identificador é o receptor,** como a sessão de um envio retomável, são dois passos: abrir a
  sessão e gravar o identificador dela; só então enviar. Sessão expirada não prova que nada saiu. *Classe:
  experimental: nenhum produto a usou.*
- **Gravada antes de sair,** no banco. Chave em memória some na queda, que é quando faz falta.
- **Igual em toda repetição** enquanto o efeito estiver incerto. Pedido diferente leva chave nova.
- **Ao lado dela, o resumo do corpo.** Mesma chave com corpo diferente é conflito, e o receptor
  recusa.

*O erro:* no segundo produto, repetir a mesma marcação gerava chave nova, e a remarcação não levava
nenhuma. O receptor sabia deduplicar e não tinha com o quê (lição S3). *Classe: comprovada; o
formato é contrato.*

### 4. O recibo vem antes de qualquer pré-condição

Quem recebe procura o recibo da chave **antes** de olhar o mundo.

*O erro:* no primeiro produto, a ferramenta que acha um horário e marca conferia a vaga primeiro. A
repetição com a mesma chave encontrava o horário ocupado pela própria marcação e respondia que não
estava livre (lição S2). O mecanismo de chave existia e estava certo; a ordem o anulava.

E o recibo guarda o `outcome`, não só a resposta. Um recibo que congela "falhou" para algo que pode
ter saído transforma a dúvida em mentira pela validade dele (lição S12). `unknown` pode virar
`applied` ou `not_applied`; os outros dois não mudam. *Classe: comprovada.*

### 5. Aceito não é feito

*O erro:* o primeiro produto respondia que a mensagem fora criada mesmo quando ela ficava na fila ou
falhava, com o estado no corpo da resposta. O segundo lia só o código de sucesso e dizia "enviada"
(lição S4).

Quem responde separa "recebi" de "fiz". Quem lê procura o estado do efeito, e nunca o deduz do
transporte. *Classe: comprovada.*

### 6. Quem chama espera mais do que quem executa

*O erro:* o segundo produto desistia antes do prazo que o primeiro dava ao provedor de mensagem.
Bastava o provedor ser lento para um efeito certo virar dúvida (lição S5).

O prazo de fora é maior que a soma dos de dentro. Quando não dá para garantir, a resposta é "aceito,
consulte", com o identificador da execução. *Classe: comprovada.*

### 7. Reserva tem token, prazo e batida

*Os erros:* no segundo produto, a tarefa em execução quando o processo caía só voltava à fila numa
partida posterior, e ninguém a via: a tela de saúde não olhava esse estado (lição S6). No primeiro,
sem batida, um trabalho longo e saudável era dado por morto, e duas execuções responderam à mesma
pessoa (lição S7).

- **Token** novo a cada reserva. Toda escrita final confere o token; quem perdeu a vez não escreve.
- **Prazo** no banco, com o relógio do banco. A transação também tem prazo, configurado no banco e menor que o da reserva: processo
  congelado com a linha travada impede o recolhimento (lição S15).
- **Batida** renova o prazo enquanto o trabalho anda, **com teto**. Processo vivo não é trabalho
  andando: sem teto, um trabalho travado segura a vez para sempre.
- **Recolhimento contínuo.** Quem recolhe reserva vencida roda sempre, e não só quando o processo
  sobe.
- **O token protege o banco, e não o mundo.** Entre conferir e chamar, a vez pode mudar. Por isso o
  efeito externo tem a própria chave.

*Classe: comprovada.*

### 8. Tentativa conta na reserva; espera não conta

*Os erros:* no primeiro produto, só quem falhava com educação somava tentativa. Um evento que
derrubava o processo voltava sempre com o contador em zero, e o derrubou centenas de vezes (lição
S8). E uma tarefa que só esperava a hora certa gastava as tentativas esperando, e podia morrer sem ter
falhado (lição S9).

- Reservar soma um, e quem reserva confere o máximo.
- Adiar é um desfecho próprio: devolve a tentativa e marca a hora. Espera por janela ou por
  pessoa é adiar. Falta de saldo só é adiar quando o teto é de uma janela que renova antes do prazo da
  execução; fora disso, encerra (capítulo 15).
- Recuo cresce entre tentativas, com teto e variação.
- Erro que não vai mudar é falha de vez, na primeira.
- A regra é uma só em todas as filas. No primeiro produto, o mesmo número máximo dava contagens
  diferentes em duas filas.

*Classe: comprovada.*

### 9. Quem morre avisa, na mesma transação

*Os erros:* no primeiro produto, a nova tentativa vinha sem espera, e um limite passageiro do
provedor matou uma leva inteira de tarefas em segundos. No segundo, a tarefa que esgota as tentativas
fica marcada na fila, o que viria depois dela não acontece, e quase nenhuma abre pendência (lição
S10).

A falha definitiva e a pendência visível são gravadas juntas. Não existe tarefa morta sem linha na
tela. Uma pendência resolve o caso que a abriu, e não esconde outro da mesma conversa (lição S21).
Avisos iguais se juntam num só, com contagem, para o alarme não virar ruído (lição O14), e a pendência
oferece refazer, que cria tentativa nova com o histórico da antiga. *Classe: comprovada; o botão de
refazer é experimental.*

### 10. O fim e o próximo passo são gravados juntos

*O erro:* no segundo produto, o encerramento da ligação gravava o estado final e, em seguida, em
outra transação, enfileirava o resumo e a revisão. Uma falha entre as duas deixa a ligação encerrada
sem o que vem depois, e nada a procura, porque ela parece pronta (lição S11). Os outros
encerramentos do mesmo produto fazem tudo junto: o defeito era de um caminho só.

Mudança de estado, evento, recibo e próxima tarefa entram na mesma transação. Onde isso não for
possível, uma varredura procura o par que falta. *Classe: comprovada.*

### 11. Retoma-se do último passo provado

- Cada passo que causa efeito grava o recibo dele. A retomada lê os recibos e segue do primeiro que
  falta.
- Passo já aplicado não roda de novo, **mesmo que o modelo agora escreva outro texto**. Refazer o
  raciocínio é permitido; refazer o efeito, não.
- Se o mundo mudou enquanto se esperava (mensagem nova, outra pessoa assumiu), a execução confere a
  revisão do alvo e desiste, com motivo.
- **Reconciliação é rotina,** com agenda e última vez que rodou: efeitos em `unknown`, reservas
  vencidas, execuções abertas sem próximo passo, reservas de orçamento sem acerto.
- O que não se retoma é dito. Uma conversa por voz interrompida não volta: ela fecha com motivo, e
  a continuação é outra execução.

*Classe: experimental no conjunto, salvo a reconciliação: dar próximo passo e lugar na tela ao que ficou em
`unknown` é identidade (Sistema vivo, 3, 4 e 8). No primeiro produto, a retomada por passo existe num caso só; a
regra geral dele é refazer ou dar por feito.*

### 12. A aprovação amarra a ação exata

- **O que se aprova** é a ferramenta, o alvo e os argumentos inteiros, com o resumo criptográfico
  deles. Mudou um caractere, é outro pedido (lição S20).
- **O que se vê é o que se executa.** Texto que não cabe na tela é recusado, e não cortado.
- **Arquivo se aprova pela soma criptográfica.** A pessoa abre o arquivo por essa soma, e ela é
  recalculada do disco antes do efeito.
- **O prazo é conferido no ato** de decidir e no ato de executar. A varredura só arruma a lista.
  Licença aprovada e não usada no prazo vira `expired`.
- **Uso único.** `consumed_at` é gravado antes do efeito, de forma durável: na transação da intenção, ou
  num passo anterior da mesma execução, que a retomada lê. O perfil `approvals` do Protocol pede a
  primeira forma.
- **A licença é da operação, e não da tentativa.** Repetir o incerto com a mesma chave não pede outra: é a
  mesma ação. Chave nova, depois de `not_applied` provado, pede licença nova.
- **Repetir confere se a capacidade segue ligada.** Desligada, só se consulta: quem desligou não espera ver
  mais nada sair (lição S17).
- **Enquanto espera, a execução fica em `input_required`,** sem reserva e sem gastar tentativa, e acorda na
  decisão ou no prazo. Processo parado à espera de uma pessoa cai junto com a primeira queda.
- **Quem decide tem o papel, e vê tudo.** O papel é conferido no mesmo comando que grava a decisão, e vale
  também para quem resolve pendência. Caractere que não aparece na tela é mostrado pelo código dele: sem
  isso, a pessoa aprova um texto e sai outro (lição S16). Texto de fora não quebra a linha do rótulo que o
  apresenta, nem alarga a tela a ponto de esconder o resto.
- **Sem resposta é não.** O operador só pode escolher outro padrão em aprovação interna de efeito
  reversível, e nunca no perfil `approvals`.
- **A decisão guarda** quem, quando e o motivo da recusa.
- **O modelo não recebe a aprovação como texto.** Quem libera a execução é a linha no banco.

*Classe: contrato.*

### 13. O orçamento se reserva antes

O gasto registrado chega tarde: duas chamadas simultâneas leem o mesmo saldo e passam as duas.

- **Reservar** o pior caso antes do efeito, numa operação atômica; **acertar** com o custo real
  depois.
- **A reserva é da operação.** A repetição com a mesma chave usa a que já existe. Efeito em `unknown` mantém a
  dele, que conta no teto até a prova.
- **Na dúvida, gastou.** Só devolve a vaga quem prova que recusou antes de qualquer efeito.
- **Preço desconhecido** fica marcado como desconhecido, e não como zero.
- **Dois tetos,** por execução e somado (lição K15), e a fatia do filho sai do pai (capítulo 16).
- **Reserva abandonada** é acertada pela reconciliação, e nunca devolvida sem olhar o efeito. A do que só
  gasta e ficou sem resposta é acertada como gasta no próprio encerramento da execução.
- **O que protege não para por orçamento:** o aviso a uma pessoa e o encerramento educado têm lugar
  garantido.

*Classe: contrato. O segundo produto reserva assim a vaga de cada ferramenta, em
`packages/tools/src/run-tool.ts`, com a conta na memória do processo: serve a um processo só, e não a
dinheiro.*

## O mapa de falhas

Classifique cada efeito externo pelo piso, em
[`modelos/FAILURE-MODES.md`](../modelos/FAILURE-MODES.md). Para o que compromete, preencha a tabela: o que pode dar errado, como se percebe,
que `outcome` fica gravado, quem resolve e que teste prova. O mapa vale mais que o desenho do caminho
feliz: foi nele que faltou linha em todos os casos acima. *Classe: comprovada para ter a linha (lição S1); os
tipos do piso são experimentais.*

## Como provar

- **O substituto do outro lado falha de propósito** em quatro pontos: antes de aplicar, depois de
  aplicar e sem responder, respondendo fora da forma, e aplicando só depois da consulta (o pedido atrasado). Sem o segundo, o teste não vê o defeito mais
  caro. É a lição K32: o substituto cumpre também o comportamento.
- **O processo é morto, e não encerrado.** Encerrar com educação exercita outro caminho. Para parar num
  ponto exato sem código de teste no produto, trave a tabela que o passo seguinte usa, ou segure a resposta
  no substituto.
- **O substituto vive fora do processo que se mata,** e grava o que aplicou num arquivo ou noutro processo.
  Se ele cai junto, a prova não distingue um efeito de nenhum.
- **Conta-se no mundo de fora.** A pergunta é quantos compromissos existem, e não o que o banco diz.
- **Banco real.** Reserva, exclusão e transação não se provam com substituto do banco.
- **Relógio injetado** para prazo e recuo (lição D1). No banco, uma função de hora única, que a conexão de
  teste desloca.

## Como saber que ficou pronto

- Resposta perdida depois do efeito aplicado: o mundo tem um efeito, a execução termina com
  `applied`, e ninguém ouviu "não consegui".
- Duas execuções da mesma tarefa: a que perdeu a reserva não escreveu nada.
- Tarefa que derruba o processo: parou no limite de tentativas, com pendência na tela.
- Aprovação vencida, alterada ou já usada: as três recusadas, cada uma com o seu motivo.
- Duas chamadas simultâneas com saldo para uma: uma passou.
- A lista de efeitos em `unknown` está na tela, com idade e dono.

## O que este capítulo não resolve

- **Efeito que compromete, em receptor sem chave nem consulta.** Aí não há como garantir "uma vez".
  Depois que um pedido pode ter saído, não se repete: o efeito pode faltar, e a dúvida vai para uma pessoa. Se repetir é aceitável, o
  efeito é do outro tipo do piso, com o porquê escrito.
- **Desfazer.** Compensar um efeito é outro efeito, com chave, recibo e, às vezes, aprovação. Nenhum
  produto tem isso como peça geral.
- **O pacote pronto.** A DeskLabs Autonomy se propõe a implementar estas regras no Postgres do próprio
  produto. É opcional e experimental, e se adota módulo a módulo, com versão fixa
  ([decisão 2](../decisoes.md)). As regras valem sem ela.

## Origem

Fila, dreno de eventos, livro de envios, idempotência e resposta revisada do DeskcommCRM; cliente de
agenda, fila de tarefas, encerramento, aprovação e teto de ferramenta do DeskVoice; leitura cruzada
dos dois em dezembro de 2026, com verificação por um segundo leitor instruído a contradizer.
