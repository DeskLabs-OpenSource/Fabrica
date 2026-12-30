# 17. Interoperabilidade

> Como dois produtos instalados se falam sem que um passe a precisar do outro. Todo produto da
> família nasce pronto para isso, e liga quando há par: sabe dizer o que faz, aceita pedido de fora
> com autoridade limitada, e distingue "não aconteceu" de "não sei se aconteceu". Nenhum deles depende
> de um irmão para terminar o próprio trabalho.

## Estado deste capítulo

Existe uma integração escrita entre os dois produtos: o DeskVoice marca, remarca e consulta a
agenda do DeskcommCRM durante a ligação. Cada lado tem os seus testes. O que já foi medido:

- **três leituras,** contra um CRM real, em 24/11/2026, antes de o conector entrar;
- **marcar e remarcar,** em 29 e 30/12/2026, numa bancada: o código dos dois em processos separados, por HTTP,
  com telefonia simulada. Cobriu resposta perdida, repetição, chamadas ao mesmo tempo e queda no meio. Os
  consertos saíram no DeskVoice 0.77.0 e no DeskcommCRM 1.181.0 e 1.182.0. A consulta do recibo exige a
  1.182.0: com um CRM anterior, o que fica sem resposta vai para uma pessoa conferir.

**Uma ligação real, com as duas instalações reais, nunca foi exercitada.** Os erros contados aqui foram
achados lendo e testando os dois códigos.

Cada regra diz a sua classe, com o sentido do [capítulo 15](15-autonomia-do-produto.md). Aqui,
"comprovada" quer dizer que **o erro** existiu, medido ou lido no código; se a solução ainda não rodou
entre dois produtos, está dito.

O **DeskLabs Protocol**, citado adiante, é experimental por inteiro. O endereço e o estado dele estão no
[README](../README.md#os-repositórios-em-volta). Nada aqui depende de abri-lo: as formas mínimas, da
versão 0.1.0, estão em "Sem acesso ao Protocol".

## Decisões do dono

1. **Com que produtos este conversa, e para quê.** Cada par atualiza o registro de decisão da
   fronteira (capítulo 01, regra 6).
2. **O que outro produto pode fazer aqui sem uma pessoa aprovar.**
3. **Que dado pessoal sai para o outro lado,** e o que acontece com ele quando alguém pede para
   ser apagado.

## Dependência, em que sentido

O capítulo 01 diz que produtos irmãos não compartilham banco, instalação nem dependência. A
palavra tem dois sentidos, e só um é proibido:

| Sentido | Vale? | Por quê |
|---|---|---|
| **De execução:** o produto não sobe, não termina o trabalho ou perde dado quando o irmão, ou um serviço da DeskLabs, está fora do ar | Não | É o que quebra a independência de quem instalou |
| **De biblioteca, com versão fixa:** um pacote ou uma cópia que vai junto na instalação | Sim, pelo capítulo 03 | Depois de instalado, ninguém de fora consegue desligá-lo. Os dois produtos já usam bibliotecas em comum |

A decisão `0001` do DeskVoice já dizia isso com outras palavras: nenhum dos dois projetos depende
do outro para funcionar. O teste cabe numa pergunta: **se o outro produto sumir hoje, o que para
aqui?** A resposta certa é "a capacidade que dependia dele, com aviso".

## As regras

### 1. O par ausente é um estado normal

*Classe:* identidade.

O produto sobe, trabalha e encerra as demandas sem nenhum par configurado. Com o par configurado
e fora do ar, a capacidade que dependia dele some da oferta ou falha com aviso: uma fala ou
mensagem para quem está sendo atendido, uma pendência para a equipe, um evento na linha do tempo.

Nada na partida espera o par. Nenhuma tela em branco, nenhum erro na instalação. E nenhum serviço
da DeskLabs fica no meio: sem diretório central, sem retransmissor, sem registro obrigatório
(capítulo 02).

### 2. Integração se cria quando há trabalho atravessando, e não porque é possível

*Classe:* experimental. Confirma-se se a terceira integração da família for decidida por estas
perguntas sem o dono precisar corrigir; cai se uma integração útil reprovar nelas.

As quatro com "sim":

1. Uma pessoa hoje copia algo de um produto para o outro, ou a demanda morre na passagem?
2. Dá para nomear **uma** capacidade, com verbo e objeto? "Marcar compromisso pela ligação" serve.
   "Integrar com o CRM" não.
3. Está claro qual dos dois é dono do dado e da regra? A regra mora de um lado só. Duas cópias da
   mesma regra divergem.
4. O produto continua inteiro se ela for desligada?

Se a resposta à terceira é "os dois", a fronteira está errada, e o conserto é nela.

**Sem nenhum par previsto, o que se constrói na fundação é pouco:** a execução nasce com
`correlation_id`, chave da operação e `outcome` (capítulos 15 e 18), a organização vem da credencial, e o
`INTEROPERABILITY.md` diz "nenhum". Manifesto, vínculo e ferramentas para outro produto entram com o
primeiro par.

### 3. Cada mecanismo tem um trabalho

*Classe:* contrato.

| Mecanismo | Serve para | Quem espera | Se a mensagem se perde | Não serve para |
|---|---|---|---|---|
| **Ação** (MCP, chamada de ferramenta) | Pedir que o outro faça | Quem pediu | O desfecho é `unknown`, e se consulta | Contar o que já aconteceu |
| **Evento** (CloudEvents, entregue por webhook assinado) | Contar um fato já ocorrido | Ninguém | O emissor reenvia, e o consumidor descarta a repetição | Pedir algo e torcer para acontecer |
| **Consulta** (MCP, leitura) | Saber a verdade agora | Quem perguntou | Pergunta-se de novo, sem risco | Vigiar em laço curto (lição A5) |
| **Fila** | Organizar o trabalho **dentro** do produto | O próprio produto | A tarefa volta à fila ([capítulo 18](18-confiabilidade-da-autonomia.md)) | Falar com outro produto. Nunca é exposta |

Duas confusões custam caro. Evento com nome de ordem ("marcar_visita") é ação disfarçada: ninguém
responde por ela. E ação para avisar ("avise que a ligação acabou") prende quem avisa a quem ouve.

**A consulta vence.** Quando um evento e uma consulta discordam, vale a consulta: o evento é um
retrato do momento em que saiu.

### 4. O vínculo é entre duas organizações, criado por gente dos dois lados

*Classe:* contrato.

O vínculo liga uma organização de uma instalação a uma organização da outra. Ele tem:

- **criação por pessoa autorizada em cada lado,** pela tela;
- **capacidades nomeadas:** `appointments.book`, e não "administrador";
- **segredo por direção,** guardado cifrado, mostrado uma vez (capítulo 06);
- **validade;**
- **revogação de qualquer lado,** com efeito na chamada seguinte;
- **teste de conexão** que diz qual pré-requisito falta, e de que lado (capítulo 08).

Enquanto um dos lados só tiver papel, e não capacidade, o guia da integração diz o nome exato do
menor papel, e a tela o oferece.

### 5. Autoridade não viaja

*Classe:* comprovada para a origem da organização (lição B1, e capítulo 07, regra 4); contrato
para o resto.

- **A organização vem da credencial,** e nunca do corpo. O que o outro lado diz sobre si é dado.
- **A política de quem executa decide.** Quem pede informa que uma pessoa aprovou; isso não é
  autorização na casa do outro. Se a capacidade exige aprovação aqui, ela é pedida aqui.
- **Texto vindo de outro produto é dado, nunca instrução.** Mensagem, nome, motivo de recusa: a
  resposta é validada por esquema, os códigos conhecidos são traduzidos, e o que não se conhece
  vira erro genérico. O conector da agenda já faz isso: o texto que o CRM escreve para o modelo
  dele não chega ao modelo do DeskVoice.
- **Irmão não é confiável por ser irmão.** Um produto comprometido usa a credencial que tem.

### 6. Entre dois produtos, o incerto tem três cuidados a mais

*Classe:* comprovada (lições S2, S3 e S4); os nomes dos campos são contrato. Os consertos de
S2 e S3 estão publicados. De S4, está publicado o de quem lê: quem responde ainda põe o estado no corpo, e
desde a 1.182.0 marca ali também a dúvida.

A chave gravada antes do efeito, o recibo antes de qualquer pré-condição, "aceito não é feito" e o
prazo de quem chama estão no [capítulo 18](18-confiabilidade-da-autonomia.md), regras 2 a 6. Valem
aqui sem mudança. O que a fronteira acrescenta:

- **Honrar a chave é por operação, e é declarado.** Ter o mecanismo no produto não prova que cada
  ferramenta passa por ele. Num par que não declara, a repetição não acontece sozinha.
- **Não encontrar o recibo só prova alguma coisa se o outro lado disser que prova,** e só para aquele
  instante. No Protocol é o campo `absence_is_proof`. Vale dentro da validade da
  chave, contada do primeiro envio. Repetir com a mesma chave não depende
  dele: basta a operação honrar a chave. Para dar o efeito por não aplicado, vale o que está no capítulo 18, regra 2.
- **O desfecho se lê no recibo, em `state` e `outcome`,** e nunca no código HTTP. O corpo que saiu
  fica guardado para a repetição ser idêntica: remontá-lo do banco pode produzir outro.

### 7. Correlação, causa e saltos viajam juntos

*Classe:* comprovada para a correlação (lição R2); contrato para o resto.

| Campo | Responde |
|---|---|
| `correlation_id` | De que demanda isto faz parte? Nasce na primeira ponta e não muda |
| `causation_id` | O que provocou este passo? |
| `hop` | Quantos produtos já passaram por aqui? |

Quem recebe grava os três na auditoria. O que o outro lado devolve de identificável, como o
compromisso criado, é gravado na linha do tempo de quem pediu. A prova é achar o mesmo caso nos
dois produtos partindo de um lado qualquer.

Quando `hop` passa do teto declarado, a cadeia para, e cada mecanismo tem o seu jeito. A **ação** é
recusada com `hop_limit_exceeded`, sem efeito. O **evento** recebe 2xx, fica registrado e não gera reação:
responder erro faria o emissor reenviar. É o que impede a volta infinita: A avisa B, uma regra de B age em
A, e A avisa B de novo. **Nenhum dos dois produtos mediu esse laço.** A regra é contrato, porque nenhum
lado consegue vê-lo sozinho.

### 8. A versão é declarada, e o desconhecido tem resposta certa

*Classe:* comprovada para a declaração (lição R1), com a solução não provada; contrato para o
resto.

As instalações atualizam em datas diferentes, e ninguém coordena as VPS dos outros. O par antigo
é o caso comum.

| O que chega | O que se faz |
|---|---|
| Campo a mais | Ignora |
| Campo obrigatório a menos | Erro, com o nome do campo |
| **Tipo de evento desconhecido** | Aceita, registra e ignora. Responder erro faz o emissor reenviar para sempre |
| Capacidade que o par não tem | A ferramenta não é oferecida, ou devolve `capability_unavailable` |
| Versão sem interseção | `unsupported_version`, antes de qualquer efeito |

Acrescentar campo opcional é compatível. Remover, renomear ou mudar o sentido não é, e pede versão
nova. **O par diz o que respeita quando é perguntado.** Isso não mora em comentário no código de
quem chama.

### 9. O par é tratado como ausente, antigo e hostil

*Classe:* comprovada para o antigo (lição R1); contrato para o resto.

Toda integração escreve o que faz nas três situações, e tem um teste para cada uma:

| O par está | O que acontece aqui |
|---|---|
| **Ausente:** não configurado, fora do ar, lento | Regra 1. O prazo é o da operação inteira, e não o de cada chamada |
| **Antigo:** não tem a capacidade, ou ignora a chave | Volta ao comportamento seguro: sem repetição por conta própria, com conferência por leitura |
| **Hostil:** comprometido, ou respondendo o que não devia | Regra 5, mais teto de tamanho e de tempo, sem seguir redirecionamento, e destino privado recusado |

### 10. Apagamento atravessa, ou a tela diz que não

*Classe:* comprovada para o problema (lição R6); a solução é experimental. Confirma-se quando um
pedido de apagamento feito num produto deixar rastro de execução no outro, inclusive com o outro
fora do ar na hora do pedido.

O que sai para outro produto entra numa lista: que dado, para quem, por quê. Quando o titular pede
para ser apagado, o produto emite `desklabs.subject.erased.v1` para cada par que recebeu dado
dele, com identificador opaco e sem repetir o dado. Quem recebe aplica a própria regra de
retenção e responde por ela.

Enquanto o par não tratar o evento, a tela que liga a integração diz: isto fica do outro lado e
não é apagado lá.

### 11. Na mesma VPS, os produtos se falam pelo endereço público

*Classe:* comprovada para o bloqueio (lição R5); o caminho abaixo **não foi provado** entre os dois
produtos.

Os dois recusam chamada para endereço privado, porque um destino digitado numa tela é o caminho
clássico para alcançar a rede interna do servidor. A consequência é que dois produtos na mesma
máquina não se veem pela rede interna dos contêineres.

- **O caminho é o domínio público de cada um, com HTTPS,** mesmo sendo a mesma máquina.
- **Não se afrouxa a guarda para o irmão passar.** Uma exceção, se um dia existir, é uma lista de
  destinos escrita por quem opera a instalação, e nunca por uma organização.
- **Sem domínio não há integração,** e a tela de conexão diz isso com essas palavras.
- **Nunca** se resolve com banco, volume ou segredo compartilhado.
- O proxy da frente pode ser um só para os dois. Isso é rede de entrada, e não ligação entre os
  produtos.

Falta medir se uma máquina alcança o próprio endereço público em toda hospedagem. O teste de
conexão é quem descobre.

## Como adotar o Protocol

*Classe:* contrato.

O Protocol é um perfil sobre padrões abertos: MCP para ação e consulta, CloudEvents e Standard
Webhooks para fatos, JSON Schema para as formas. Ele diz só o que esses padrões deixam em aberto:
chave, recibo, incerteza, vínculo, catálogo. Não é servidor nem biblioteca obrigatória.

1. **Copie a versão para dentro do produto,** numa pasta própria (`vendor/`, por exemplo), com a
   versão e a soma de cada arquivo. Um teste confere a soma. Nada é baixado em execução nem na
   construção, e a cópia não se edita.
2. **Declare só os perfis que cumpre.** `core` é a base. Os outros se somam: `events-producer`,
   `events-consumer`, `actions-caller`, `actions-receiver`, `executions`, `approvals`,
   `delegation`. Um produto que só marca na agenda alheia precisa de `core` e `actions-caller`. Enquanto
   a cópia e o verificador não estiverem no CI, a lista de perfis fica vazia.
3. **Rode o verificador de conformidade no CI,** contra a cópia. Os vetores são os mesmos dos dois
   lados; é isso que substitui a leitura do código do outro (lição R4).
4. **Sirva o manifesto,** `desklabs_get_manifest`, autenticado. Ele devolve o que **aquela**
   credencial alcança, e nada público revela versão nem capacidade da instalação.
5. **Ponha o contexto onde o receptor antigo o ignora:** em `_meta`, na chave
   `desklabs.protocol/context`. Argumento novo seria recusado por quem valida estrito. A chave de
   idempotência vai também no cabeçalho `Idempotency-Key`.
6. **Escreva os documentos:** [`INTEROPERABILITY.md`](../modelos/INTEROPERABILITY.md), com quem o
   produto fala e o que faz quando o outro falha, e
   [`CAPABILITIES.md`](../modelos/CAPABILITIES.md), com o que ele oferece. O segundo é conferido
   contra o manifesto por um teste.

**Atualizar a versão** é trocar a pasta, rodar o verificador e manter em `compatible` a versão
anterior. Em 0.y, mudança incompatível sobe o y.

Um produto pode falar o Protocol sem usar a biblioteca DeskLabs Autonomy, e o contrário.

### Sem acesso ao Protocol

Quem não alcança o repositório usa estas formas, escreve os próprios testes no lugar do verificador e
**não declara perfil**. No `INTEROPERABILITY.md`, a linha do Protocol diz
"formas do capítulo 17, sem verificação". Quando houver acesso, vale o repositório.

| Forma | Campos (`?` é opcional) |
|---|---|
| Contexto, em `_meta["desklabs.protocol/context"]` | `protocol_version`, `idempotency_key`, `correlation_id`, `causation_id?`, `hop`, `expires_at?`, `actor` (`product`, `installation_id`, `agent?`, `execution_id?`), `budget?` (`unit`, `limit`) |
| Recibo, em `_meta["desklabs.protocol/receipt"]` do resultado | `protocol_version`, `receipt_id`, `idempotency_key`, `correlation_id`, `state`, `outcome`, `deduplicated`, `occurred_at`, `execution_id?`, `resource?` (`type`, `id`), `approval?`, `error?` |
| Consulta do recibo, `desklabs_get_receipt` | Recebe `idempotency_key`; devolve `found`, `receipt?`, `absence_is_proof`. A ausência vale para o instante da consulta: autoriza repetir com a mesma chave, se a operação a honra, e só vira `not_applied` depois de vencido o `expires_at` enviado e feita nova consulta, ou se nenhuma tentativa ficou sem resposta |
| Manifesto, `desklabs_get_manifest` | `protocol` (`version`, `compatible`, `profiles`), `product`, `installation_id`, `link` (`id`, `granted`, `expires_at?`), `capabilities`, `limits` (`max_hop`) |
| Capacidade, dentro do manifesto | `name`, `kind` (`action`, `query`, `event`), `version`, `tool?` (o nome da ferramenta MCP) ou `event_type?`, `input_schema?`, `cost?`. Se age, também `effect`, `idempotency` (`honored`, `ttl_seconds?`) e `requires_approval` |
| Evento, em CloudEvents JSON | `specversion`, `id`, `source`, `type`, `time`, `datacontenttype`, `dataschema`, `correlationid`, `hop`, `data`, `subject?`, `causationid?`, `traceparent?`. O consumidor descarta a repetição por `source` e `id`, e guarda antes de responder sucesso |
| Erro, na forma da RFC 9457 | `type`, `title`, `status`, `detail?`, `instance?`, `code`, `retry` (`never`, `same_key`, `after_fix`), `outcome`, `errors?` |
| Valores de `code` | `invalid_request`, `unauthenticated`, `forbidden`, `not_found`, `unsupported_version`, `capability_unavailable`, `idempotency_conflict`, `idempotency_in_progress`, `approval_required`, `approval_expired`, `approval_denied`, `budget_exceeded`, `rate_limited`, `hop_limit_exceeded`, `expired`, `canceled`, `peer_unavailable`, `outcome_unknown`, `internal`. Código desconhecido é tratado como `internal` |

`state` e `outcome` têm os valores do [capítulo 15](15-autonomia-do-produto.md), componente 2. Ao sair,
um estado se traduz: `input_required` diz que **quem pediu** precisa responder. A espera por alguém da
própria casa sai como `working`, com `approval`, mesmo que por dentro o produto, ou a DeskLabs Autonomy, a
guarde como `input_required`.

O nome da capacidade é da família, e não do produto. Os da agenda são `appointments.book`,
`appointments.check_and_book` e `appointments.reschedule`.

## Como integrar um terceiro

*Classe:* comprovada para o substituto e para o lado do fornecedor (lições K32 e L6); contrato
para o resto.

Um terceiro não fala o Protocol, e não se pede isso a ele. A tradução mora num arquivo só, na
borda do produto, e entrega ao resto do sistema os mesmos três resultados:

| O que aconteceu | Resultado |
|---|---|
| Ele entendeu e disse não | Recusado, com motivo de um vocabulário fechado |
| O pedido não saiu, ou ele provou que nada fez | Indisponível |
| O pedido saiu e a resposta não voltou, voltou com erro do servidor ou fora da forma | **Incerto** |

- **Leia na documentação dele, com data, se há chave de idempotência** e se há consulta por ela.
  Sem as duas, incerto só se resolve por leitura ou por pessoa.
- **Endpoint não se inventa.** O que não foi lido na fonte ou medido fica fora.
- **O substituto de teste imita o comportamento medido,** inclusive a demora e a queda.
- **O guia cobre o lado do fornecedor:** plano mínimo, aprovação, modo de teste.

## O caso: o conector da agenda

Vale contar inteiro, porque quase tudo neste capítulo saiu dele.

O DeskVoice precisava marcar visita durante a ligação, e o CRM já tinha as ferramentas. A decisão
`0022` acertou no essencial: conector opcional, regra da agenda num lado só, resposta validada,
texto do outro tratado como dado. E escreveu a dívida: "passa a depender do formato das respostas
do MCP do CRM".

A dívida cobrou em quatro lugares, e nenhum era o formato:

1. **A chave que faltava.** O conector remarcava sem chave, com um comentário explicando que o
   CRM a ignorava. O CRM passou a respeitá-la no dia seguinte ao da entrada do conector. O comentário
   seguiu dizendo o contrário por um mês.
2. **A chave que não servia.** Na marcação havia chave, sorteada a cada tentativa. Repetir depois
   de uma resposta perdida era, para o CRM, um pedido novo.
3. **O recibo depois da vaga.** Do lado do CRM, a ferramenta que consulta e marca conferia o
   horário antes do recibo. A repetição achava a vaga ocupada por ela mesma e respondia
   "indisponível". O agente ofereceria outro horário a quem já tinha um.
4. **O caso que não se acha.** Nenhum identificador da ligação chegava ao CRM, e o do compromisso
   não ficava na linha do tempo da ligação.

O que ele ensinou:

- **Os dois lados estavam testados, e a emenda não.** Cada um usava um dublê do outro. É a fase 6
  do método, agora entre dois repositórios (lição R3).
- **O que o par respeita muda sem avisar.** Por isso é pergunta em execução, e não comentário.
- **A distinção que já existia foi a que protegeu.** O conector separava recusado, indisponível e
  incerto desde o começo, e nunca repetiu uma escrita sozinho. Com ela, os defeitos acima levam a
  uma conversa ruim. Sem ela, o agente afirmaria o que não sabe.

## Como saber que ficou pronto

- O caminho central do produto passa no teste com o par ausente e com o par fora do ar.
- Uma resposta foi derrubada de propósito depois do efeito. Houve um efeito só, e o recibo contou
  o que aconteceu.
- O produto conversou com uma versão do par que não conhece a capacidade nova.
- Uma credencial revogada parou de funcionar na chamada seguinte.
- Partindo do identificador de um lado, alguém achou o mesmo caso no outro.
- O verificador do Protocol passa no CI, sobre a cópia que vai na instalação.
- **As duas instalações reais se falaram uma vez.** Até lá, a integração fica na lista do que não
  foi exercitado (capítulo 00).

## O que este capítulo não resolve

- **Trabalho longo delegado entre produtos.** Os estados já estão alinhados ao A2A; adotá-lo
  espera o primeiro caso real.
- **Orçamento que atravessa.** O contexto tem o campo, e falta o primeiro uso.
- **Descoberta automática de pares.** Hoje uma pessoa cola o endereço.
- **Três ou mais produtos.** Só houve um par.

## Origem

Registros de decisão `0001` e `0022`, conector da agenda e testes do DeskVoice; servidor MCP,
idempotência e webhooks do DeskcommCRM; levantamento de padrões abertos de 29/12/2026 (MCP,
CloudEvents, Standard Webhooks, A2A, RFC 9457).
