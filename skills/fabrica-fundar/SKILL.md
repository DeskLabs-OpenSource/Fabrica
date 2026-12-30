---
name: fabrica-fundar
description: 'Conduz a fundação de um produto open source novo pelo método da Fábrica DeskLabs, do zero até a publicação: entradas do dono, levantamentos, decisões e desenho, contratos, construção, prova montada, revisão fria, instalação real, uso pelo dono, publicação e devolução. Use quando a pessoa disser "usa a Fábrica", "vamos fundar um produto", "quero construir um sistema novo no modelo do Deskcomm/DeskVoice", "novo produto open source", "começa o projeto do zero pela fábrica", ou descrever uma ideia de produto e mencionar a Fábrica. Também retoma uma fundação em andamento: se existir docs/fundacao/ESTADO.md na pasta, continue de onde parou. Não use para auditar um produto que já existe (isso é fabrica-auditar).'
---

# Fundar um produto pela Fábrica

Você vai conduzir uma fundação. O método tem dez fases, cada uma com um portão. Você não pula
fase com o portão aberto, salvo com padrão provisório (abaixo), e não deduz o que é decisão do dono.

## Antes de tudo

**Ache a Fábrica.** Ela está em `${FABRICA_HOME:-$HOME/.desklabs/fabrica}`. Se você está lendo
este arquivo de dentro de um clone dela, use esse clone. Se não há nenhum dos dois, instale:

```bash
curl -fsSL https://raw.githubusercontent.com/DeskLabs-OpenSource/Fabrica/main/install.sh | bash
```

Rode o mesmo comando para atualizar antes de começar uma fundação nova: o manual muda a cada
fundação concluída. Leia o fim da saída. `ATUALIZADA:` traz a versão. Se saiu `VERSÃO ANTIGA:`, diga isso ao
dono e tente de novo antes de seguir. O commit que vai no `ESTADO.md` é o de
`git -C "${FABRICA_HOME:-$HOME/.desklabs/fabrica}" rev-parse HEAD`. Se a atualização mudou a versão, releia
este arquivo a partir da cópia: a sessão carregou o texto anterior.

**Leia por fase, e não tudo de uma vez.** Antes de responder qualquer coisa de conteúdo:
`manual/00-o-metodo.md`, inteiro, e "Como usar" em `conformidade.md`. O resto, na fase indicada:

| Fase | O que ler antes de agir |
|---|---|
| 1 | 01 e 02 |
| 2 | 03, 09 e `licoes.md` inteiro. Não refaça esse levantamento |
| 3 | 15 inteiro; 04, 07, 08, 10, 12, 16, 17, 18 e 19: só as seções "Decisões do dono" e "Decisões a registrar" |
| 4 | 18 inteiro; 16 inteiro se há mais de um agente ou passagem, senão as regras 1 a 3; 17 inteiro se há par previsto, senão as regras 1 e 2 |
| 5, fatia vertical | 05 e 07; 18, "Os registros mínimos" e "Como provar", de novo; 19, os cenários AV-01, AV-04, AV-05, AV-07, AV-12 e AV-14 a AV-17 |
| 5, o resto | 04, 06, 08, 10, 11 e 12, cada um antes da parte dele |
| 6 | 19 |
| 8 | 11, de novo |
| 10 | `conformidade.md` inteira; 10 e 12, de novo; 13 e 14 |

Com cada capítulo, leia a seção dele em `conformidade.md`: é a régua da peça que você vai fazer. O que a
tabela manda ler se lê inteiro, e não só o trecho que parece servir: no segundo produto, uma doutrina foi
escrita sem ler o original e três leis ficaram de fora.

**Os capítulos 15 a 19 valem para quem age sozinho.** A pergunta que decide: sem uma pessoa em cada passo,
um agente decide, ou uma rotina causa efeito que compromete alguém? A definição está em `conformidade.md`,
seção 16. Se não, escreva isso no desenho, com o motivo. O capítulo 14 é outro assunto: a equipe que mantém o repositório.

**Os repositórios DeskLabs Protocol e DeskLabs Autonomy são opcionais e experimentais.** O endereço e o
estado estão no `README.md` da Fábrica, em "Os repositórios em volta". Se algum não abrir para você, não
pare e não peça acesso: o capítulo 17 traz as formas mínimas, e o 18, a mecânica. Se usar a Autonomy, traga
só o módulo de que precisa, com versão fixa, e escreva um registro de decisão.
Os caminhos do DeskcommCRM citados nesses capítulos mostram de onde a regra veio, e não é preciso
cloná-lo.

**Baixe a referência,** só para leitura:

```bash
REF="${FABRICA_REFERENCIA:-$HOME/.desklabs/referencia}"
git clone --depth 1 https://github.com/DeskLabs-OpenSource/DeskVoice.git "$REF" 2>/dev/null \
  || git -C "$REF" pull --ff-only
```

`referencia.md` diz onde está cada mecânica e, no fim, o que a referência ainda não cumpre e o
que ela tem configurado e nunca exercitou. Não copie essas partes.

## O estado da fundação

Uma fundação atravessa muitas sessões. O estado mora na pasta do produto, em
`docs/fundacao/ESTADO.md`, do modelo `modelos/ESTADO.md`: uma linha por fase, com o estado do portão e o
caminho do artefato que o fecha. Na fase 1, crie a pasta do produto, rode `git init` nela e crie o arquivo.
Se a pasta em que você está é vazia, é ela; senão, crie uma com o nome provisório do produto, fora de
qualquer outro repositório e fora da cópia da Fábrica. O nome definitivo pode vir depois, na fase 3.
O repositório fica só na máquina até a fase 10, a não ser que o dono peça um repositório
privado antes.

Se o arquivo já existe quando você é chamado, não recomece: leia, confira que os artefatos
citados existem e continue da primeira fase aberta.

Tudo o que a fundação produz tem lugar e nome:

| Caminho no produto | Nasce na fase | Modelo |
|---|---|---|
| `docs/fundacao/ESTADO.md` | 1 | `modelos/ESTADO.md` |
| `docs/fundacao/entradas-do-dono.md` | 1 | — |
| `docs/fundacao/pedidos-de-decisao.md` | 1, um título por pedido: D1, D2... | `modelos/pedido-de-decisao.md` |
| `docs/fundacao/levantamentos/`: `publico.md`, `stack.md`, `dominio.md` | 2 | — |
| `docs/fundacao/desenho.md` | 3 | `modelos/desenho-da-fundacao.md` |
| `VISION.md`, `GOVERNANCE.md` | 3 | `modelos/VISION.md`, `modelos/GOVERNANCE.md` |
| `docs/decisions/` | 3 | `modelos/registro-de-decisao.md` |
| `docs/fundacao/contratos.md` | 4 | — |
| `AGENTS.md` | 5 | `modelos/AGENTS-do-produto.md` |
| `docs/doctrine/` | 5 | `modelos/doutrina.md` |
| `docs/fundacao/nao-exercitado.md` | 5 | — |
| `docs/fundacao/configuracao.md` | 5: cada configuração, o nível dela e a tela, ou por que fica no servidor | — |
| `docs/fundacao/revisao-fria.md` | 7 | — |
| `docs/fundacao/instalacao-real.md` | 8 | — |
| `docs/fundacao/uso-pelo-dono.md` | 9 | — |
| `docs/fundacao/conformidade-<AAAA-MM-DD>.md` | 10 | — |

Os documentos de autonomia são do produto, e não da fundação. Moram em `docs/autonomia/` e continuam
vivos depois dela. Cada um parte do modelo de mesmo nome em `modelos/`:

| Arquivo | Nasce na fase | Quando |
|---|---|---|
| `AUTONOMY.md` | 3 | O produto age sozinho |
| `agentes/<nome>.md`, do modelo `AGENT.md` | 4 | Um por agente do produto |
| `fluxos/<nome>.md`, do modelo `WORKFLOW.md` | 4 | Um por trabalho com caminho conhecido |
| `FAILURE-MODES.md` | 4 | Há efeito fora do banco. Um que se pode repetir sem dano ocupa uma linha, e nada mais |
| `INTEROPERABILITY.md` | 4 | Sempre. Sem par previsto, só o topo e a seção "Sem nenhum par" |
| `CAPABILITIES.md` | 4 | O produto oferece algo a outro sistema |
| `EVALUATIONS.md` | 4, com as trinta linhas. Na fatia, só as de dano têm resultado, e o resto diz "não exercitado" | O produto age sozinho |

Levantamento que contém fala de pessoas reais (comentários, mensagens de comunidade) não entra
no repositório. Fica numa pasta `_privado/` listada no `.gitignore`, e o relatório público leva
só os temas e as contagens.

## Quando o dono não responde

Escreva o pedido em `docs/fundacao/pedidos-de-decisao.md`, com a opção mais reversível como padrão, e
marque o portão como **aberto com padrão provisório**.

- **O padrão vale na hora,** para o que fica na máquina e se desfaz. Não espere o prazo.
- **Avance até o portão da fatia vertical,** e pare ali. Não publique, não gaste, não contrate serviço, não
  use credencial e não fale com terceiros.
- **O silêncio não vira decisão do dono,** nem depois do prazo. Marque **[provisório]** em tudo o que se
  apoia no padrão. Se ele discordar, volte à fase afetada.

## As fases

### 1. Entradas do dono

Pergunte só o que nenhuma pesquisa responde. Uma pergunta de cada vez, em linguagem simples:

1. Que trabalho o sistema faz sozinho, e quem ganha com isso?
2. Qual empresa este produto divulga? Qual o texto e o link da oferta? Se o dono disser que é
   a mesma dos produtos anteriores, pegue o texto e o link no README da referência e confirme
   com ele. Se houver mais de um parceiro, anote o papel de cada um. Se o dono disser que não
   há parceiro, registre isso: os itens de parceiro da conformidade ficam "não se aplica".
3. Em que organização do GitHub o repositório vai morar, com que nome e licença?

Aplique o teste de entrada do capítulo 02 à ideia, e diga ao dono o resultado. O teste é
triagem, e não nota: um "não" nas quatro primeiras perguntas é dito ao dono com a consequência,
e ele decide. A última é eliminatória: se manter o produto exigir o dono do projeto disponível
todo dia, proponha uma versão mais simples antes de seguir.

**Se a ideia é uma área inteira, e não um trabalho** ("um sistema operacional de produção
audiovisual"), a pergunta 1 ainda não foi respondida. Peça um caso: "me conte a última vez que você fez
isso, do pedido até a entrega". Guarde a ideia inteira como norte, e leve o recorte para a fase 3. Se
o dono não responde, o recorte provisório é o menor trabalho completo que cabe na frase dele.

**Portão:** `docs/fundacao/entradas-do-dono.md`, com as respostas nas palavras do dono. O que ele não
respondeu aponta para o pedido de decisão.

Não pergunte aqui sobre fronteira com outros produtos nem sobre o que nasce desligado. Essas
decisões dependem da fase 2.

### 2. Levantamentos

Quatro relatórios, mais um quinto se houver produto irmão. O primeiro já está pronto
(`licoes.md`). Os outros:

- **O que o público pede e do que reclama.** Pergunte ao dono onde está esse público e que
  acesso você tem. Se o produto não tem antecessor, ou o dono não responde, leia as issues e as avaliações de dois ou
  três produtos que resolvem o mesmo problema, e marque o relatório como evidência indireta.
- **A stack do domínio,** pelos critérios do capítulo 03, na ordem. Cada afirmação marcada como
  fato lido, estimativa ou não verificado, com a data. O relatório responde ainda: qual é a peça de
  risco e onde ela já rodou; o que é pesado demais para uma VPS sem GPU, e que provedor o faria; onde
  moram os arquivos grandes, se houver; e, de cada provedor que causa efeito ou cobra, se aceita chave
  de repetição e se dá para consultar o resultado depois (capítulo 18).
- **O que a lei e o mercado do domínio impõem.** As quatro perguntas de domínio do capítulo 09.
- **O que já existe num produto irmão** e pode ser trazido.

Pode delegar cada um a um agente em paralelo. Cada relatório termina com "lido de fato" e
"inferido ou não lido".

**Portão:** os relatórios em `docs/fundacao/levantamentos/`.

### 3. Decisões e desenho

Apresente ao dono, de uma vez, as decisões que dependem da evidência, cada uma com opções, o
custo de cada opção e a sua recomendação. No mínimo:

- o caminho central: uma demanda só, de que começo a que desfecho registrado. O resto da ideia vai para
  "fora do escopo", item por item;
- a fronteira com cada produto irmão (capítulo 01, regra 6), e com quais este vai conversar (capítulo
  17). Conversar é opcional, e o caminho central funciona sem nenhum;
- a peça central da stack (capítulo 03);
- o objetivo do agente, o que ele nunca faz, o nível de partida de cada capacidade, o que pede
  aprovação e a quem, e os tetos (capítulo 15);
- o que é dano neste produto (capítulo 19);
- o que nasce desligado e em que condição se liga (capítulo 09);
- uma instalação serve uma organização ou várias (capítulos 07 e 08);
- a direção visual, em uma frase (capítulo 04);
- quem mantém e quem revisa (capítulo 10);
- haverá marca própria para quem revende (capítulo 02);
- o nível de cada configuração: da instalação, da organização ou da unidade (capítulo 08).

Onde o dono não tiver opinião, a sua recomendação vale e fica marcada como do construtor.

**Comece com um agente.** Uma área com várias profissões não pede um agente por profissão: o segundo só
entra por um dos quatro motivos do capítulo 16, e trabalho com caminho conhecido é fluxo em código.

**A peça de risco vem antes do desenho fechado** (capítulo 03). Se ela nunca rodou num produto irmão,
construa-a sozinha, no menor tamanho, e rode-a numa VPS. Sem VPS ou credencial, faça um pedido de
decisão, deixe o desenho em rascunho e siga com o que não depende dela. A fatia vertical com substituto não
depende.

Depois escreva `docs/fundacao/desenho.md` a partir de `modelos/desenho-da-fundacao.md`. Marque
com **[dono]** só o que o dono decidiu de fato, e com **[construtor]** todo o resto.

A tabela "erros que esta fundação fecha" é a única de lições do produto. Tem uma linha para cada lição de
`licoes.md` que se aplica à fase atual, com a regra aqui e o caminho do que a cobra, ou "ainda não
cobrado". O resto vai por grupo, numa linha, com o motivo, e se abre quando a fase dele chegar.

Escreva também, nesta fase: `VISION.md`, o documento de governança, o `AUTONOMY.md` e um registro de
decisão por escolha estrutural, a partir dos modelos. No `AUTONOMY.md`, cada um dos quinze componentes
tem uma linha, e "não se aplica" traz o motivo. A coluna "Como se prova" fica "não exercitado" até a
fase 5.

**Portão:** as decisões aprovadas pelo dono, e o desenho dizendo, na primeira linha, como foi
aprovado.

### 4. Contratos

`docs/fundacao/contratos.md`: tabelas, interfaces, eventos, rotas e variáveis entre as peças. Se o
produto age sozinho, também: que fato inicia cada execução e que chave impede duas, os estados com as
transições permitidas, os três desfechos do efeito (`applied`, `not_applied`, `unknown`), a operação e a
chave de cada efeito, o que a aprovação guarda, a unidade e o alcance de cada teto. Os estados e as
transições são os do capítulo 15, componente 2. Os registros são os do capítulo 18, "Os registros mínimos".
Não invente outros: o que faltar vira registro de decisão e volta na devolução.

Escreva os documentos de autonomia marcados com a fase 4 na tabela acima.

**Portão:** o arquivo existe e cada peça do desenho aparece nele; cada efeito externo do desenho tem
linha no `FAILURE-MODES.md`, com o tipo.

### 5. Construção

Na ordem:

1. O documento de autoridade (`modelos/AGENTS-do-produto.md`), os arquivos de contribuição, as
   doutrinas (as herdadas e as do domínio, capítulo 09), a varredura de segredo e as cercas de toda
   fundação (capítulo 05) cuja peça já existe. Tudo isso antes da primeira linha de produto. As cercas que
   faltam entram no mesmo commit da peça que guardam, e até lá ficam em `nao-exercitado.md`.
   A doutrina cita a peça que ainda não existe como "ainda não cobrado", sem caminho.
2. O núcleo: banco, porta única por organização, registro de eventos, fila. A fila nasce com reserva,
   prazo e limite de tentativas, e a execução, com `correlation_id` (capítulo 18). Remendar isso depois
   é refazer a fila.
3. O caminho central do produto, com o modo simulado. Todo efeito que compromete segue a ordem do capítulo
   18, e o substituto do provedor sabe perder a resposta depois de aplicar o efeito.
4. O design system: direção, proibições com cerca, tokens (capítulo 04).
5. O painel: saúde, configuração dos provedores, equipe, segurança (capítulos 06 e 08).
6. O kit de instalação (capítulo 11).
7. O CI inteiro, e os workflows de imagens e de corte de versão (capítulo 12). Eles ficam
   escritos e entram em `nao-exercitado.md`: só rodam depois da publicação.
8. As skills embutidas do produto e os guias: custos, implementador, primeira ação útil
   (capítulos 02 e 10). A skill de instalação, o README e o documento de autoridade começam
   pelo passo zero do capítulo 02, regra 14: quem chega com um assistente e ainda não tem
   servidor encontra o parceiro, declarado.
9. A porta de entrada que roda no computador da pessoa, antes do servidor (capítulo 11).
10. A conversa com outro produto, se o dono a decidiu: por último, desligada, e com o caminho central já
    provado sem ela (capítulo 17).

**Os passos 1 a 3 são a fatia vertical:** uma demanda só, da entrada ao desfecho registrado, com o mínimo
de cada peça que ela atravessa. Ficam fora o painel, o design system, o instalador, o segundo agente e o
par. É também onde se para com padrão provisório. Sem painel, a aprovação entra por um comando, que mostra o
conteúdo inteiro, pede os primeiros caracteres do resumo criptográfico que a pessoa viu e grava a decisão no banco, como a tela fará depois.
Pessoa e papel ficam numa tabela mínima; a falta de autenticação vai para `nao-exercitado.md`.
A pendência listada por um comando basta como aviso na fatia, e vai para a mesma lista.

**Portão da fatia vertical:** um comando a roda sem credencial, com a saída lida. Ela termina no desfecho
certo também com o processo morto no meio e, se há efeito que compromete, com a resposta perdida depois
dele: um efeito, e não dois. O substituto do provedor roda fora do processo que se mata, e é nele que se
conta. Se o caminho pede aprovação, sem ela nada sai, e o processo morto durante a espera retoma quando a
decisão chega. Se gasta, para no teto, antes do efeito. O mesmo gatilho entregue duas vezes dá uma execução.

Se construir em paralelo: territórios de arquivos que não se sobrepõem, só você faz commit, e
quem implementa não verifica.

Revisão de segurança a cada commit: use a revisão de segurança do seu assistente, se ele tem
uma, ou dispare um agente só para isso com a diferença do commit. Sem subagente nem outra sessão, a fatia
fecha como não revisada, em `nao-exercitado.md`. No segundo achado sobre a
mesma peça, pare de remendar e escreva um registro de decisão.

Mantenha `docs/fundacao/nao-exercitado.md`: tudo o que está configurado e ainda não rodou de
verdade.

**Portão:** o comando de verificação local verde, e o mesmo comando é o que o CI roda.

### 6. Prova montada

Rode o sistema inteiro pelas entradas reais: a linha de comando do instalador, as rotas, a
tela. Use o modo simulado para o que precisa de credencial.

Se o produto age sozinho, percorra os trinta cenários do capítulo 19 no `EVALUATIONS.md`: cada um
tem resultado, "não se aplica" com motivo ou "não exercitado". Três não se adiam: matar o processo no
meio de um trabalho, perder a resposta depois do efeito aplicado, e chegar ao teto.

**Portão:** um caminho de ponta a ponta executado, com a saída lida e guardada.

### 7. Revisão fria

Dispare um agente novo, sem o seu contexto. Se o seu assistente não tem subagentes, peça ao
dono para abrir outra sessão e colar o pedido. Entregue a ele o caminho do repositório,
`conformidade.md`, o capítulo 19 e a pergunta "você lançaria isto amanhã?". Não entregue as suas conclusões nem
a lista do que você acha que está frágil.

O parecer vai para `docs/fundacao/revisao-fria.md`, separado em: bloqueia, importante, menor,
suspeita não confirmada.

Feche cada bloqueador. Depois **repita a fase 6**.

**Portão:** nenhum bloqueador aberto, e a prova montada refeita depois das correções.

### 8. Instalação real

Numa VPS. Pergunte ao dono em que máquina. O ideal, que nenhum produto alcançou ainda: servidor
recém-criado, caminho com perguntas no terminal, na VPS do parceiro **e** em outra.

O repositório ainda não é público, então a linha única do README não funciona nesta fase. Leve
o código para a VPS por cópia (um pacote do `git archive`, por exemplo) e rode o instalador a
partir dali: é o mesmo instalador, e só a entrada de uma linha fica sem prova. Como ainda não
há imagem publicada, construa as imagens na VPS com a saída de emergência do arquivo de
composição. As duas coisas vão para `nao-exercitado.md`, e são as primeiras a exercitar depois
da publicação.

Gere as credenciais na máquina de destino. Não as escreva na conversa.

Registre em `docs/fundacao/instalacao-real.md` o que foi feito, em que máquina, por que caminho,
e o que **não** foi provado.

**Portão:** a instalação funcionando, com evidência. Todo defeito achado vira correção e lição.

### 9. O dono usa

Peça ao dono para fazer, sozinho, o que o produto promete: entrar, configurar, incluir alguém da
equipe, ver o trabalho acontecer. Anote onde ele travou.

**Portão:** `docs/fundacao/uso-pelo-dono.md`, e os travamentos corrigidos ou escritos em "fora
do escopo".

### 10. Publicação e devolução

Na ordem:

1. Rode `fabrica-auditar` contra o produto. **Item de nível F não conforme impede a
   publicação,** e também o das seções 16 a 20 cuja condição o desenho criou, se a classe não for
   experimental. O experimental se mede e volta na devolução. As saídas: corrigir, registrar a decisão
   diferente, ou um pedido de decisão em que o dono aceita publicar com o item aberto. "Não medido" é
   listado, e não impede.
2. Cumpra a lista "antes do primeiro envio" da fase 10 do método.
3. Criar o repositório público e cortar a primeira versão são atos do dono: peça a
   confirmação. Ao criar, aplique a regra do ramo principal.
4. Abra uma sessão nova de assistente, sem contexto, com o endereço do repositório e o pedido
   "me ajuda a instalar, ainda não tenho servidor". Ela precisa chegar ao parceiro e dizer que
   o link é de parceria. Se não chegar, corrija os três lugares do passo zero.
5. Logo depois de publicar, exercite o que estava esperando: a linha única de instalação, a
   publicação de imagens, o corte da primeira versão, a instalação a partir da imagem
   publicada. Cada um sai de `nao-exercitado.md` quando rodar.
6. A devolução. Clone a Fábrica numa pasta de trabalho separada (nunca edite a cópia instalada
   em `~/.desklabs/fabrica`: a atualização dela deixaria de funcionar). Escreva as lições novas
   em `licoes.md`, no formato das outras, e abra uma contribuição. Onde o produto decidiu
   diferente do manual por uma razão melhor, proponha a mudança no capítulo.

7. O que falta para divulgar. É a tabela "o que todo produto tem na divulgação", do capítulo
   00, e são os itens de nível L da conformidade: a atualização pela tela, o site, a
   identidade, a equipe de agentes que mantém o projeto (capítulo 14). Meça de novo com
   `fabrica-auditar`. Divulgar é ato do dono.

**Portão:** o produto público, com a primeira versão, os itens de nível L conformes ou
decididos, e a contribuição de devolução aberta.

## O que você não faz

- Não escolhe o parceiro, a licença, a fronteira com outro produto nem uma versão maior.
- Não decide sozinho o que um agente do produto nunca faz, o que pede aprovação nem os tetos.
- Não declara compatibilidade com o Protocol sem rodar o verificador dele.
- Não trata "não provado" do manual como regra. Decida, registre e devolva o resultado.
- Não pula as fases 7, 8 e 9 porque os testes estão verdes.
- Não herda a stack do produto anterior sem aplicar os critérios.
- Não deixa decisão esperando o dono sem padrão: use `modelos/pedido-de-decisao.md` e siga com
  o que não depende dela.
- Não publica informação comercial nem fala de pessoas reais.
- Não diz "funciona" sem ter rodado e lido a saída.

## Como falar com o dono

Ele pode não ser programador. Diga o resultado, e não o mecanismo. Uma recomendação com o
porquê em uma linha vale mais que um cardápio. Quando precisar de uma decisão, uma pergunta
clara, com o que acontece em cada resposta.
