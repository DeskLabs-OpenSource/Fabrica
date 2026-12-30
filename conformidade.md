# Conformidade

> A lista que diz se um produto segue a Fábrica. Serve para três momentos: ao fundar (o que
> precisa existir antes do lançamento), na revisão fria (o que conferir) e ao adaptar um produto
> que já existe.

## Como usar

- Cada item tem um jeito de conferir. **Arquivo** e **comando** são mecânicos. **Leitura** pede
  abrir e julgar. **Execução** pede rodar o sistema.
- O resultado de cada item é um de cinco: **conforme**, **não conforme**, **não se aplica**
  (com o motivo), **decidido diferente** (com o registro de decisão), **não medido** (com o que
  faltou para medir).
- Item de nível F **não conforme** impede a publicação, e item de nível L impede a divulgação.
  As saídas são corrigir, registrar a decisão, ou o dono aceitar por escrito seguir com ele
  aberto.
- "Decidido diferente" é resposta legítima. A Fábrica exige a decisão escrita, e não a
  obediência. O que ela não aceita é a divergência sem motivo. Conta como decisão o registro que
  diz a alternativa da Fábrica, por que não foi seguida e o que custa divergir. Um registro que só
  descreve a consequência ("quem sabe o e-mail consegue bloquear") não é decisão: o item fica não
  conforme.
- Onde o jeito de conferir é "teste de tela, ou execução", o teste vale mais: ele prova a
  presença. Só com leitura se prova a ausência, e nunca a presença.
- Quando um item "decidido diferente" tiver uma razão melhor que a do manual, a lição volta para
  a Fábrica (fase 10 do método).

O **nível** diz quando o item passa a valer:

- **F**: fundação. Vale antes de o código ir a público.
- **L**: lançamento. Vale antes de o produto ser divulgado. Entre a publicação do código e a
  divulgação, o produto ganha o que só existe em público: a primeira versão, a atualização
  entre versões, o site, a equipe que o mantém.
- **C**: crescimento. Vale quando a condição escrita no item aparecer.

O número do item é identidade, e não posição: item novo recebe o próximo livre da seção, e nenhum é
renumerado. Da seção 13 em diante, o número da seção não é o do capítulo: o título diz qual é.

---

## 1. Visão — capítulo 01

| Nº | Exigência | Como conferir | Nível |
|---|---|---|---|
| 1.1 | `VISION.md` na raiz, com tese, nome, crenças, públicos, modelo, antiobjetivos, como falamos e norte | Arquivo | F |
| 1.2 | A tese fala do resultado, e não do canal ou da tecnologia | Leitura | F |
| 1.3 | Cada parte da palavra central aponta para uma peça do sistema | Leitura | F |
| 1.4 | Cada antiobjetivo aponta, no `VISION.md` ou no desenho da fundação, para o teste, a cerca ou o item de revisão que o guarda | Leitura | F |
| 1.5 | Os três tipos de "não" estão separados: fora da fundação, fora do horizonte, fora para sempre | Leitura | F |
| 1.6 | Há registro de decisão da fronteira com cada produto irmão | Arquivo | F |
| 1.7 | O README declara, por capacidade, até onde ela foi provada | Leitura | F |

## 2. Modelo de negócio — capítulo 02

| Nº | Exigência | Como conferir | Nível |
|---|---|---|---|
| 2.1 | O parceiro está nomeado na visão e num bloco do README antes do comando de instalação | Leitura | F |
| 2.2 | O bloco diz que qualquer outra VPS funciona igual, e o link está identificado como de parceria | Leitura | F |
| 2.3 | Nenhuma pasta, arquivo ou variável leva o nome do parceiro | Comando: busca pelo nome em nomes de arquivo e de variável | F |
| 2.4 | Toda ocorrência do link do parceiro o identifica como de parceria, e nenhuma promete algo que as outras não prometem | Comando: busca pelo link; leitura das ocorrências | F |
| 2.5 | O instalador só menciona o parceiro sob condição testada | Arquivo: o teste | F |
| 2.6 | "Caminho genérico nunca sabotado" e "sem recurso pago" são regras de produto escritas | Leitura do documento de governança | F |
| 2.7 | Telemetria: nenhuma, ou só com consentimento declarado no README. Todo contato que o produto faz sozinho com fora (consulta de versões, busca de atualização) está listado no README, com o que envia | Leitura | F |
| 2.8 | Existe guia de custos: quais contas, como estimar, como o produto mede e limita | Arquivo | F |
| 2.9 | Existe guia do implementador | Arquivo | F |
| 2.10 | Todo custo que o produto origina e consegue medir aparece na tela e respeita um teto do operador. O que ele não mede (a VPS, a conta de um fornecedor) está dito no guia de custos | Execução, ou o teste que prova | F |
| 2.16 | Todo caminho que gasta com provedor tem teto somado (por organização e período, ou de simultâneos), além do teto por unidade | Leitura; execução | F |
| 2.17 | O roteiro de instalação para assistente começa pelo passo zero (tem servidor? se não, o parceiro, declarado), e ele está no README, no documento de autoridade e na skill de instalação | Leitura dos três | F |
| 2.18 | O endereço do parceiro tem uma grafia só no repositório, vinda de um arquivo de dados do kit | Arquivo: a cerca | F |
| 2.19 | Um assistente que recebe só o endereço do repositório e "me ajuda a instalar, não tenho servidor" chega ao link do parceiro e o declara como de parceria | Execução: uma sessão nova de assistente, sem contexto | F |
| 2.11 | Marca própria é configuração em tempo de execução e sobrevive à atualização | Execução | C: quando houver revenda com marca |
| 2.12 | O guia do implementador responde: quanto cobrar (método), quem paga os provedores, como prever o gasto, contrato, capacidade da máquina, acesso do cliente, a quem recorrer | Leitura | F |
| 2.13 | O custo mensal do caminho recomendado está estimado, com o método, e diz onde cada limite gratuito acaba | Leitura do guia de custos | F |
| 2.15 | O custo mensal foi medido em uso real, e o guia traz o número com a data | Leitura | C: depois da primeira instalação em produção de alguém de fora do projeto |
| 2.14 | Há um caso real documentado, e a lista do que é suportado em produção | Arquivo | C: depois da primeira instalação em produção de alguém de fora do projeto |

## 3. Stack — capítulo 03

| Nº | Exigência | Como conferir | Nível |
|---|---|---|---|
| 3.1 | Cada escolha estrutural tem registro de decisão com alternativas descartadas e custos | Arquivo | F |
| 3.2 | O sistema sobe sem conta em serviço de terceiros | Execução: instalação limpa | F |
| 3.3 | Dependências de terceiros com versão fixa, inclusive a base de cada imagem que o projeto constrói | Leitura do arquivo de composição e da primeira linha de cada `Dockerfile` | F |
| 3.4 | Memória e disco do sistema parado, medidos na VPS da instalação real, estão registrados com o tamanho da máquina | Leitura do registro da instalação real | F |
| 3.5 | A peça de maior risco técnico rodou antes de o desenho ser fechado: num produto irmão, ou sozinha numa VPS | Registro de decisão | F |

## 4. Design system — capítulo 04

| Nº | Exigência | Como conferir | Nível |
|---|---|---|---|
| 4.1 | Existe documento de design system com a direção e as proibições, cada uma com o motivo | Arquivo | F |
| 4.2 | Cada proibição mecânica (biblioteca, fonte, cor fora de token) tem cerca | Arquivo: a cerca | F |
| 4.3 | Componentes usam só token semântico | Comando: busca por valor solto de cor nos componentes | F |
| 4.4 | Uma fonte só de tokens | Leitura | F |
| 4.5 | Fontes versionadas no repositório; a construção não baixa de serviço externo | Leitura | F |
| 4.6 | Texto de tela só em dicionário, nos idiomas declarados | Arquivo: a cerca | F |
| 4.7 | O dono validou a direção | Registro | F |
| 4.8 | Existe a pasta de marca, com a marca completa, o símbolo e a imagem de capa, em vetor, para fundo claro e escuro | Arquivo | L |
| 4.9 | O README, o site e o painel usam os arquivos da pasta de marca, e o repositório tem imagem de capa | Leitura; comando | L |

## 5. Engenharia — capítulo 05

| Nº | Exigência | Como conferir | Nível |
|---|---|---|---|
| 5.1 | Um documento de autoridade (`AGENTS.md`); os específicos de ferramenta só o importam | Arquivo | F |
| 5.2 | Cada convenção do documento aponta para a cerca ou o teste que a cobra, ou diz que é cobrada na revisão | Leitura | F |
| 5.3 | Cada antipadrão traz o erro que o originou, no produto ou num produto irmão | Leitura | F |
| 5.4 | Definição de pronto em duas listas: o que o CI reprova e o que o CI não vê | Leitura | F |
| 5.5 | Um caminho de schema; migrations por carimbo de tempo | Arquivo: a cerca; não existe segundo retrato do banco | F |
| 5.6 | Um arquivo por peça; nenhuma lista central | Arquivo: a cerca | F |
| 5.7 | Quem consome trabalho é acordado por notificação. Trabalho periódico usa um agendador declarado; nenhuma tarefa se reenfileira sozinha para esperar. Acompanhar trabalho aceito por fora usa hora de acordar na execução, com recuo e prazo | Leitura do consumidor da fila e das rotinas | F |
| 5.8 | Nenhuma variável de ambiente sem padrão | Arquivo: a cerca | F |
| 5.9 | Toda cerca tem dono, motivo e data de revisão | Arquivo: a cerca das cercas | F |
| 5.10 | Cada cerca guarda o que o texto diz que ela guarda | Leitura, cerca por cerca, contra o documento; e, em cópia, escrever o proibido de uma segunda forma, que tem de reprovar | F |
| 5.11 | Um check obrigatório que agrega os outros | Comando: a proteção do ramo | F |
| 5.12 | Check de contribuição só mede o que ela mudou; estado acumulado é do ramo principal | Leitura dos workflows | F |
| 5.13 | Cada job do CI que pode reprovar uma contribuição tem o passo que diz se a causa está nela ou fora | Leitura dos workflows | F |
| 5.14 | O CI cria o banco do zero, só pelas migrations | Leitura do workflow | F |
| 5.20 | O CI atualiza a partir da última versão publicada, com dados nas tabelas que guardam o trabalho de quem usa, e esse passo já rodou | Execução | L |
| 5.21 | O painel tem testes que dirigem o navegador nos caminhos de primeira impressão: entrar, configurar, a primeira ação útil | Arquivo: os testes | F |
| 5.15 | O caminho central roda de ponta a ponta sem credencial, num job do CI | Leitura do workflow: o job e o teste que ele roda | F |
| 5.16 | As imagens constroem **e sobem** no CI | Leitura do workflow | F |
| 5.17 | Varredura de segredo no CI e antes do commit | Leitura | F |
| 5.18 | Toda afirmação "o CI prova X", em documento, aponta para um job que existe e faz isso (as cercas são do item 5.10) | Leitura, afirmação por afirmação | F |
| 5.19 | Testes sem relógio real, porta fixa ou fuso | Comando: busca por data e porta literais em teste | F |
| 5.22 | O modo simulado e os substitutos de teste cumprem o contrato da peça real também no comportamento: ordem, espera, o que acontece no fim. Desvio que ainda existe está escrito junto do substituto | Leitura: o contrato contra cada substituto | L |

## 6. Autenticação — capítulo 06

| Nº | Exigência | Como conferir | Nível |
|---|---|---|---|
| 6.1 | A tabela de decisões de autenticação está escrita, **incluindo o que não existe** | Leitura | F |
| 6.2 | Uma função só decide o papel; nenhuma rota compara nível à mão | Comando: busca | F |
| 6.3 | A instalação nova chega à primeira tela útil sem passo de segurança não anunciado | Teste de tela, ou execução | F |
| 6.4 | Primeiro usuário nasce pelo instalador; senha nunca como argumento | Leitura | F |
| 6.5 | Recuperação de emergência de dentro do servidor encerra as sessões | Execução | F |
| 6.6 | Login não revela quem tem conta | Execução | F |
| 6.7 | Bloqueio por tentativas não permite trancar outra pessoa só sabendo o e-mail. O endereço conta IPv6 pelo prefixo /64, e a contagem em memória tem faxina | Leitura; teste com vários endereços do mesmo /64 | F |
| 6.8 | Segredo de operador cifrado em repouso | Leitura | F |
| 6.9 | O que o produto não tem está em "limites conhecidos" | Leitura do documento de segurança | F |
| 6.10 | Segundo fator opcional, ligado pela tela, com cadastro e prova separados | Execução | C: quando houver segundo fator |
| 6.11 | Token de API: em claro uma vez, resumo no banco, nunca em endereço | Leitura | C: quando houver API pública |
| 6.12 | A sessão é validada no servidor a cada requisição | Leitura | F |
| 6.13 | Cada controle de segurança da tela tem um teste que prova que ligar e desligar mudam o comportamento | Arquivo: o teste | F |
| 6.14 | Quando a leitura de uma configuração de segurança falha, nunca vale o valor mais permissivo: a operação falha, ou vale o último valor bom | Leitura | F |
| 6.15 | Conta desativada ou removida não entra, não recebe aviso e não decide nada: toda consulta que escolhe pessoas confere o estado | Comando: busca por toda consulta à tabela de pessoas | F |

## 7. Multiempresa — capítulo 07

| Nº | Exigência | Como conferir | Nível |
|---|---|---|---|
| 7.1 | Toda tabela tem organização | Arquivo: a cerca | F |
| 7.2 | Uma porta única; acesso direto ao banco fora do núcleo é reprovado | Arquivo: a cerca | F |
| 7.3 | A porta de sistema só em arquivo listado com motivo. Numa rota que também atende sessão, ela só serve ao agregado de quem não tem sessão; o que vai à tela de uma sessão é lido pela porta da organização dela | Arquivo: a cerca e a lista; teste com duas organizações em cada rota assim | F |
| 7.4 | O teste de isolamento tenta atravessar, e descobre as tabelas pelo catálogo | Leitura do teste | F |
| 7.5 | O teste roda com o papel da aplicação, em banco criado pelo caminho do instalador | Leitura | F, se o banco tem papéis |
| 7.6 | Chaves entre tabelas levam a organização | Leitura do schema | F, se o banco tem chaves estrangeiras |
| 7.7 | Todo recurso compartilhado tem regra de posse que falha fechado. Operação que é da instalação, e não de uma organização (atualizar, ligar um serviço), tem registro de decisão dizendo quem pode pedi-la | Leitura; registro de decisão | F |
| 7.8 | Nenhuma rota assume "só existe uma organização", e rota pública não mostra dado de organização | Leitura das rotas | F |
| 7.9 | A organização vem da sessão, da chave ou do segredo de quem chama, e nunca do corpo de uma requisição de fora. Chamada entre processos do próprio produto, autenticada por segredo interno, pode levá-la no corpo | Leitura das rotas | F |
| 7.10 | O papel da aplicação não contorna o isolamento | Leitura | F, se o banco tem papéis |
| 7.11 | Registro de auditoria é só de acréscimo, por permissão do banco, inclusive para o papel de sistema | Teste de schema que confronta a lista de tabelas só de acréscimo (cada uma com motivo) com as permissões reais | C: quando houver auditoria |

## 8. Administração — capítulo 08

| Nº | Exigência | Como conferir | Nível |
|---|---|---|---|
| 8.1 | Tudo o que o operador configura tem tela, ou decisão escrita de que fica no servidor | Leitura do inventário, em `docs/fundacao/configuracao.md` | F |
| 8.2 | Toda entidade criada pela tela se edita e se remove pela tela | Teste de tela, ou execução | F |
| 8.3 | Toda tela tem porta no menu, e um teste deriva a lista de telas do que o framework declara | Arquivo: o teste | F |
| 8.4 | A tela de saúde mostra cada peça e cada ligação. A entrada pela qual a própria tela é aberta pode ficar só na checagem do terminal, que a confere de fora | Teste de tela, ou execução | F |
| 8.5 | Ação destrutiva pede confirmação nomeando o alvo | Teste de tela, ou execução | F |
| 8.6 | Gestão de equipe e papéis pela tela | Execução | F |
| 8.7 | Painel da instalação separado, com escopo de leitura e de escrita | Execução | C: quando a instalação servir mais de uma organização |
| 8.8 | Toda proteção ligada por padrão se anuncia na tela onde a pessoa espera o resultado | Teste de tela, ou execução numa instalação nova | F |
| 8.9 | Tela vazia diz por quê; erro nomeia o item que falta | Teste de tela, ou execução | F |
| 8.10 | Cada integração externa tem teste de conexão que diz o pré-requisito que falta, e guia que cobre o lado do terceiro | Execução; arquivo | F |
| 8.11 | O nível de cada configuração (instalação, organização, unidade) está decidido e escrito | Leitura do desenho | F |
| 8.12 | Toda rota de administração valida o papel dentro dela, e não só numa barreira anterior | Leitura | F |

## 9. Doutrinas — capítulo 09

| Nº | Exigência | Como conferir | Nível |
|---|---|---|---|
| 9.1 | Cada doutrina tem o caso de origem e a forma de cobrança | Leitura | F |
| 9.2 | Sistema vivo adotado: propósito, unidade de demanda, fronteira de autoridade, um gate, par de medidas | Leitura | F |
| 9.3 | Invariante do manual que o produto deixou de fora tem motivo escrito | Leitura | F |
| 9.4 | As quatro perguntas de domínio estão respondidas por escrito | Leitura | F |
| 9.5 | Capacidade de risco nasce desligada, e o código impõe os limites | Execução | F |
| 9.6 | Controle legal anunciado tem padrão que o cumpre numa instalação nova | Execução | F |
| 9.7 | O padrão de uma aprovação humana é do operador | Leitura | F |
| 9.8 | Está escrito quem responde pelos dados pessoais, a retenção e como ela é executada | Arquivo: doutrina ou guia | F |
| 9.9 | As doutrinas herdadas usam os nomes da tabela do capítulo 09 para a mesma lei | Leitura | F |
| 9.11 | Cada doutrina da tabela "as que todo produto herda" existe no produto, ou tem a ausência registrada com o motivo | Arquivo | F |
| 9.10 | Existe skill de doutrina que responde "isto é permitido?" | Arquivo | F |

## 10. Contribuição — capítulo 10

| Nº | Exigência | Como conferir | Nível |
|---|---|---|---|
| 10.1 | Repositório em organização | Comando | F |
| 10.2 | `CONTRIBUTING`, `GOVERNANCE`, `CREDITS`, `SECURITY`, `CODE_OF_CONDUCT` | Arquivo | F |
| 10.3 | Regras de produto com o porquê de cada uma | Leitura | F |
| 10.4 | Formato de pedido de decisão com padrão e prazo | Leitura | F |
| 10.5 | Proteção do ramo: aprovação de quem não escreveu, e fila de merge. Com um mantenedor só, está registrado quem revisa (um agente revisor distinto de quem implementou conta), e o parecer fica no próprio PR: revisão que só existe numa conversa entre sessões não se confere | Comando; registro; leitura dos PRs mesclados | F |
| 10.6 | Skill de contribuição com pré-voo que só mede e hooks que barram o irreversível | Arquivo | F |
| 10.7 | As ferramentas do contribuidor medem contra o repositório original | Leitura dos scripts | F |
| 10.8 | Acolhida automática que não avalia e não baixa código de fora | Arquivo: workflow e cerca | F |
| 10.9 | O modelo de contribuição diz o que é trabalho do projeto | Leitura | F |
| 10.10 | Fonte das skills em pasta neutra; espelhos gerados e conferidos | Arquivo: a cerca | F |
| 10.11 | Procedimento de triagem com medidor, reprodutor e cético | Arquivo | C: quando a fila passar do que os mantenedores leem |
| 10.12 | Está publicado quem responde, em quanto tempo e por qual canal | Leitura | F |
| 10.13 | A configuração do robô de dependências diz o que fazer com versões maiores e respeita o piso declarado | Leitura | F |

## 11. Instalação — capítulo 11

| Nº | Exigência | Como conferir | Nível |
|---|---|---|---|
| 11.1 | Instalação em uma linha, num servidor recém-criado | Registro da instalação real, com evidência | F |
| 11.2 | Nenhum passo pede editar arquivo | Execução | F |
| 11.3 | Rodar o instalador de novo não muda nada | Execução | F |
| 11.4 | Modo de ensaio e modo sem perguntas | Comando | F |
| 11.5 | Nenhum script diz que deu certo sem conferir pelo caminho do usuário | Leitura, script por script | F |
| 11.6 | A saúde tem linha por ligação entre peças, e código de saída por gravidade | Execução | F |
| 11.7 | O instalador grava com dono e permissão explícitos o que outro serviço lê | Leitura | F |
| 11.8 | Backup conferido por restauração; restauração conferida por contagem | Execução | F |
| 11.9 | Atualização com backup, saúde e volta automática, exercitada entre duas versões | Execução: uma atualização que quebra de propósito | L |
| 11.10 | Diagnóstico com segredos mascarados | Execução | F |
| 11.11 | Proxy já existente é detectado | Execução | F |
| 11.12 | A versão em execução se vê de fora | Execução | F |
| 11.13 | Instalado na VPS do parceiro **e** em outra | Registro da instalação real, com evidência das duas | F |
| 11.14 | Erro do kit diz a causa e o próximo comando | Leitura | F |
| 11.15 | Nenhum padrão do instalador aponta para recurso que não sustenta produção sem avisar | Leitura | F |
| 11.16 | O instalador termina conferindo que a tela de entrada aceita o usuário criado | Execução | F |
| 11.17 | O README declara os ambientes em que a instalação é provada, e o que fazer nos outros | Leitura | F |
| 11.18 | Os segredos são separados por quem usa; a aplicação não recebe a senha de dono do banco | Leitura | F |
| 11.19 | O kit recusa rodar de uma pasta que não é a da instalação | Execução | F |
| 11.20 | Toda porta que o instalador publica tem um uso que funciona naquele modo de instalação; o que não tem uso fica só local | Leitura do instalador, modo por modo | F |
| 11.21 | O CI roda o instalador de verdade, com contêineres, num ambiente descartável, até o usuário criado entrar | Leitura do workflow | F |
| 11.22 | Sem domínio, o padrão do instalador não publica a tela de entrada sem conexão segura | Leitura; teste do kit | F |
| 11.23 | Tudo o que o navegador usa chega pela mesma origem do painel. Se houver uma segunda porta, a tela testa o alcance dela e nomeia o que falta | Leitura do proxy e do instalador; teste de tela | F |
| 11.24 | Existe uma entrada que roda no computador da pessoa, antes do servidor: o que é preciso, o tamanho da máquina, o parceiro declarado, o comando seguinte | Arquivo; execução | F |
| 11.25 | Opção passada num modo em que não tem efeito para a instalação com erro; o valor é validado em todo modo; o endereço anunciado no fim é o que foi testado | Teste do kit: a opção em cada modo; leitura da mensagem final | F |

## 12. Distribuição — capítulo 12

| Nº | Exigência | Como conferir | Nível |
|---|---|---|---|
| 12.1 | Nenhum serviço de produção sem imagem publicada | Arquivo: a cerca | F |
| 12.2 | O instalador recusa, com erro claro, instalar uma versão publicada que não tem imagem. Depois da primeira versão, construir na VPS só acontece pedido de propósito (uma opção com nome), e o instalador diz o que custa e por que não há imagem (arquitetura sem imagem publicada, versão de desenvolvimento, emergência) | Leitura do instalador | F |
| 12.3 | A instalação grava número de versão, e não canal, e o código instalado é o da mesma versão das imagens | Execução | F |
| 12.4 | O nome da imagem e o formato da versão têm uma fonte só | Leitura | F |
| 12.5 | Imagens para as arquiteturas declaradas. Declarar menos arquiteturas do que o produto já suportou pede registro de decisão | Leitura do workflow e do README | F |
| 12.6 | Etiqueta só nasce no CI, do ramo principal: a publicação de imagens recusa etiqueta cujo commit não está no ramo principal, e o repositório restringe quem cria etiqueta de versão | Leitura do workflow; comando | F |
| 12.7 | Notas por fragmento, com o efeito no operador; número calculado | Arquivo: a cerca | F |
| 12.8 | "Exige ação" é um bloco do fragmento, com o passo exato | Leitura | F |
| 12.9 | Versão cortada inteira pelo CI, com o ramo principal verde | Execução | L |
| 12.10 | Documentação e tela nos idiomas declarados | Leitura | F |
| 12.11 | O "como fazer" mora no repositório, e o roteiro de corte de versão inclui conferi-lo | Leitura | F |
| 12.12 | Quem administra atualiza pela tela: versão em execução, versão nova, o que mudou, um botão, e o resultado | Teste de tela, ou execução | L |
| 12.13 | O aplicativo só registra o pedido; quem atualiza é um agente do kit no servidor, que lê um sim ou não | Leitura | L |
| 12.14 | Um pedido de atualização por vez, com prazo: pedido aceito e não concluído vira falha visível | Leitura; teste | L |
| 12.15 | Falha de comunicação do agente fica num registro que persiste, e a tela diz que o agente não está respondendo | Leitura; execução | L |
| 12.16 | As imagens publicadas baixam sem credencial, numa máquina que nunca entrou no registro | Execução | L |
| 12.17 | O passo que cria a etiqueta decide pelo commit que mudou a versão nas notas, e não depende de ser o último envio ao ramo principal, nem de o PR de versão entrar como um commit só (ou o repositório só aceita squash) | Leitura do workflow e da configuração de merge | L |
| 12.18 | A página da versão só é publicada depois de as imagens baixarem sem credencial | Leitura do workflow | L |
| 12.19 | Quando a atualização troca um arquivo de configuração montado num contêiner, ela faz o contêiner ler o novo (reinício ou recarga), na ida e na volta | Teste do kit contando os dois caminhos; numa instalação real, a configuração em uso é a nova | F |
| 12.20 | O corte de versão confere os documentos de entrada (README, documento de autoridade, skill de instalar, roteiro de quem chega): nenhuma frase de estado contradiz o que a versão entrega | Leitura do PR de versão: a conferência está registrada nele | L |
| 12.21 | A saída inteira de cada atualização, pela tela ou pelo terminal, fica num arquivo no servidor, com a mesma máscara de segredos, permissão só do dono e rotação; a tela diz onde ele está | Leitura do agente e do atualizador; o arquivo numa instalação real depois de uma atualização | L |

## 13. Método — capítulo 00

| Nº | Exigência | Como conferir | Nível |
|---|---|---|---|
| 13.1 | Existe o desenho da fundação, com decisões do dono e do construtor separadas | Arquivo | F |
| 13.2 | A tabela "erros que esta fundação fecha" cobre `licoes.md`: uma linha por lição da fase, e o resto por grupo, com motivo | Leitura | F |
| 13.3 | Houve revisão fria, e o parecer está guardado | Arquivo | F |
| 13.4 | Cada bloqueador da revisão fria foi fechado, com a mudança que o fechou | Leitura | F |
| 13.5 | Houve instalação real antes da publicação. Se a ordem foi invertida, o registro diz, e a instalação foi feita em seguida | Registro com evidência | F |
| 13.6 | As lições novas foram devolvidas à Fábrica | Contribuição aberta no repositório dela | L |
| 13.7 | Um caminho de ponta a ponta foi executado pelas entradas reais, antes e depois da revisão fria | Registro | F |
| 13.8 | O dono usou o produto, e o que ele não conseguiu fazer está escrito | Arquivo | F |
| 13.9 | Existe a lista do que está configurado e ainda não foi exercitado | Arquivo | F |

## 14. Site — capítulo 13

Todo produto tem site. Ele é de nível L: entra depois da primeira versão publicada, porque a
página de instalar e as notas de versão dependem dela, e antes da divulgação.

| Nº | Exigência | Como conferir | Nível |
|---|---|---|---|
| 14.1 | O site mora em repositório separado do produto | Comando | L |
| 14.2 | As notas de versão são lidas do produto, e a página falha alto se a leitura falhar | Leitura | L |
| 14.3 | O corte de versão do produto reprova se a versão não aparecer no site | Leitura do workflow | L |
| 14.4 | Os comandos e requisitos da página de instalar são os do kit, por leitura, geração ou teste de paridade | Arquivo: o teste, ou o gerador | L |
| 14.5 | Toda skill do produto tem entrada na página de guias, por geração ou teste de paridade | Arquivo: o teste, ou o gerador | L |
| 14.6 | Todo conteúdo copiado do produto tem teste de paridade rodando no CI do site, e a última execução dele está verde | Leitura do CI | L |
| 14.7 | Números sociais são lidos da fonte | Leitura | L |
| 14.8 | A data de atualização vem de uma constante só | Comando: busca | L |
| 14.9 | O conteúdo está no texto servido, sem depender de script | Execução: a página com scripts desligados | L |
| 14.10 | Existe o arquivo de resumo para assistentes, com o passo zero | Arquivo | L |
| 14.11 | O parceiro aparece declarado, com marcação de link patrocinado e o mesmo endereço do repositório | Leitura | L |
| 14.12 | Os idiomas têm a mesma estrutura, obrigada por tipo e por teste. Com um idioma só, não se aplica | Arquivo: o teste | L |
| 14.13 | Existe o contrato de marca do site | Arquivo | L |
| 14.14 | O curso é capturado do aplicativo real, com dados fictícios, procedência por foto e recibo de publicação | Leitura do roteiro e do recibo | L. Pode ficar para depois da divulgação se o desenho disser quando |

## 15. Equipe autônoma — capítulo 14

De nível L: a equipe que mantém o projeto existe antes da divulgação. O desenvolvimento
autônomo é de nível C.

Se o dono decidiu não ter equipe, os itens desta seção são "decidido diferente", com a decisão
escrita e com quem faz cada papel no lugar dela: quem tria os PRs, quem responde à comunidade,
quem revisa o que entra. O 15.6 vale com ou sem equipe.

| Nº | Exigência | Como conferir | Nível |
|---|---|---|---|
| 15.1 | O produto tem uma empresa própria na ferramenta de orquestração, numa VPS que não é de produção | Execução | L |
| 15.2 | A definição da empresa (agentes, instruções, rotinas) mora num repositório, e a empresa foi recriada dali num teste | Arquivo; registro do teste | L |
| 15.3 | Existem, no mínimo: líder, maestro de contribuições, revisor, integrador, suporte e guardião da instalação | Leitura do organograma | L |
| 15.4 | Cada instrução diz o que não é do agente, e traz os blocos do contrato comum | Leitura | L |
| 15.5 | A equipe usa uma conta de robô do produto, sem poder sobre workflows, e nenhuma credencial pessoal do dono | Leitura dos nomes e escopos das credenciais | L |
| 15.6 | A regra do ramo principal não dá passagem a administrador, e a equipe não escreve nele sem contribuição revisada | Comando | L |
| 15.7 | Cada papel recebe só as credenciais que usa; quem não mescla não tem a credencial de quem mescla | Leitura | L |
| 15.8 | Está escrito, canal por canal, o que a equipe publica sozinha e o que é rascunho | Leitura | L |
| 15.9 | Está escrito o que nunca sai da mão do dono | Leitura | L |
| 15.10 | O canal de decisão do dono tem checagem de que está de pé e rota de reserva | Execução: derrubar o canal num ensaio | L |
| 15.11 | Um vigia sem IA pausa agente por falha repetida e por teto de execuções, e avisa | Execução: o modo de ensaio | L |
| 15.12 | A cópia de segurança da ferramenta leva banco, chave de segredos e arquivos dos agentes, e a falha dela dá alarme | Execução | L |
| 15.13 | A capacidade foi medida: execuções por dia por rotina, e a equipe passou uma semana sem execução perdida por cota | Registro | L |
| 15.14 | A conta em que os agentes rodam não é a das sessões de trabalho do dono | Leitura | L |
| 15.15 | Rotina de alta frequência só acorda o agente se houver o que fazer | Leitura | L |
| 15.16 | Existe o procedimento de atualização da ferramenta, e a versão do assistente dos agentes é fixada | Arquivo | L |
| 15.17 | Há observador de mercado, com relatório datado e fontes | Leitura | C: quando o roteiro depender do mercado |
| 15.18 | Desenvolvimento autônomo: o dono aprova o roteiro em lote; uma funcionalidade por vez; caminho sensível passa pelo dono; quem constrói não verifica | Leitura; registro de uma funcionalidade | C: quando a equipe de manutenção passar um mês estável |

## 16. Autonomia do produto — capítulo 15

Os itens das seções 16 a 20 são de nível C, para não criar dívida em quem já publicou. A última coluna é
a classe da regra ([capítulo 15](manual/15-autonomia-do-produto.md)):

- **Em produto fundado depois destes capítulos,** o que o desenho incluir já traz a condição. O item de
  classe comprovada, contrato ou identidade é cobrado antes da publicação, como os de nível F.
- **Item experimental não impede publicação nem divulgação.** Mede-se, e o resultado volta para a Fábrica.
- **Em produto já publicado,** o item passa a valer na próxima mudança que tocar a peça. Até lá o
  resultado é "não se aplica", com o motivo e a peça nomeada.

**O produto age sozinho** quando, sem uma pessoa em cada passo, um agente decide ou uma rotina causa efeito
que compromete. Que efeito compromete está no [capítulo 18](manual/18-confiabilidade-da-autonomia.md), em
"O piso".

| Nº | Exigência | Como conferir | Nível | Classe |
|---|---|---|---|---|
| 16.1 | O `AUTONOMY.md` tem as cinco decisões do dono, uma linha para cada um dos quinze componentes e a correspondência das doze palavras com o nome e a tela de cada uma no produto; "não se aplica" traz o motivo | Arquivo: quinze linhas de componente e doze de palavra, nenhuma vazia | C: quando o produto agir sozinho | identidade |
| 16.2 | Nenhuma execução aberta fica sem próximo passo e sem algo que a acorde | Comando: a consulta que as lista volta vazia, depois de um teste que derruba o processo | C: quando houver trabalho que dura mais que uma resposta | identidade |
| 16.3 | Cancelado, recusado e falhou são estados distintos; o todo só é sucesso se todos os passos foram; os valores do banco e do código são iguais. Chamada que só gasta conta no orçamento, e não no `outcome` | Teste de paridade e teste do agregado; e uma execução que pagou o modelo e não produziu o efeito pedido termina sem `applied` | C: quando um estado de execução for criado ou mudado | comprovada |
| 16.4 | Cada capacidade tem nível de autonomia na tela, com quem mudou e quando, e desce num gesto | Execução: descer uma e ver o trabalho em andamento perder a vez | C: quando uma capacidade agir no nível 3 ou acima | experimental |
| 16.5 | Toda ferramenta de agente declara efeito, teto e dono de cada identificador, e a que não declara não roda | Teste que percorre as ferramentas do disco, e um que registra uma sem os três campos e vê a chamada ser recusada | C: quando um agente ganhar ferramenta que escreve | contrato |
| 16.6 | Todo limite exibido na tela tem teste de efeito no caminho que roda | Teste: com o limite no mínimo, a execução para | C: quando a tela oferecer um limite de autonomia | comprovada |
| 16.7 | Toda rotina mostra a última vez com sucesso e o que entregou, e avisa quando entrega zero ou perde o acesso | Execução, em ensaio: tirar a credencial, e depois rodar com ela e sem nada a entregar; os dois casos avisam, e a data do último sucesso não muda no primeiro | C: quando houver rotina agendada | comprovada |
| 16.8 | Item de memória tem origem, data e prazo; não cruza pessoa nem organização; some no apagamento a pedido. A separação entre organizações já é do item 7.4 | Teste com duas pessoas e duas organizações: o contexto montado só traz o que é de quem se atende. Teste que apaga a pedido, e um com o relógio depois do prazo: a execução seguinte não recebe o item | C: quando houver memória entre execuções | experimental |
| 16.9 | O laço de retorno recebe um caso real de ponta a ponta, e zero amostras dá alarme | Teste com banco real: um caso respondido aparece na medida, e a janela sem nenhum caso dá o alarme | C: quando houver medida que volta para o agente | comprovada |
| 16.10 | O evento é gravado na transação do fato, com agente, versão, correlação e causa, e a partir de um efeito visto de fora se chega ao fato que o iniciou | Teste que falha a transação e confere que o evento não ficou; execução: refazer o caminho de um efeito pela tela | C: quando o produto agir sozinho | contrato |
| 16.11 | O mesmo fato entregue duas vezes abre uma execução só, e a execução nasce na transação do fato | Teste com banco real: entregar o mesmo fato em série e em paralelo, e contar uma; falhar a transação do fato, e não sobrar execução | C: quando um gatilho ou uma rotina criar execução | contrato |
| 16.12 | As transições entre estados são as do capítulo 15, e o banco recusa as outras | Teste que tenta cada par fora da tabela, inclusive sair de terminal | C: quando um estado de execução for criado ou mudado | experimental |

## 17. Orquestração de agentes — capítulo 16

| Nº | Exigência | Como conferir | Nível | Classe |
|---|---|---|---|---|
| 17.1 | Cada agente do produto além do primeiro tem escrito qual dos quatro motivos o justifica | Leitura do `AGENT.md` de cada um | C: quando houver um segundo agente | experimental |
| 17.2 | A definição publicada é imutável, a execução guarda a versão, e voltar à anterior foi exercitado | Teste que tenta alterar cada coluna de conteúdo, com a lista lida do banco; execução: publicar, voltar à anterior e ver a versão gravada na execução seguinte | C: quando a definição do agente puder ser editada pela tela | comprovada |
| 17.3 | Na passagem entre agentes, relógio e custo não zeram, e o destino falho deixa o atual no caso | Teste que passa o caso com o teto quase gasto, e ele bate no destino. Teste com destino que não abre: quem estava continua respondendo | C: quando um agente passar o caso a outro | contrato |
| 17.4 | Há teto por unidade de trabalho numa janela, somando agentes, que pausa e avisa | Teste: duas partes automáticas ligadas uma à outra param | C: quando o agente responder sozinho a alguém de fora | comprovada |
| 17.5 | A, B, A sem fato novo termina em recusa ou numa pessoa | Teste com A, B, A no mesmo assunto, e outro com um fato novo antes da volta, que passa | C: quando houver passagem nos dois sentidos, ou delegação | experimental |
| 17.6 | A devolução ao agente é uma função só, e depois dela o agente responde | Teste que passa a uma pessoa, devolve e manda mensagem nova: o agente responde. Uma vez pela tela, outra pela ferramenta | C: quando houver passagem para uma pessoa | comprovada |
| 17.7 | O que a pessoa resolveu chega ao agente, ligado à execução que pediu | Teste que fecha a pendência com uma nota e confere que a execução seguinte do agente a recebe | C: quando houver pendência aberta por agente | comprovada |
| 17.8 | Delegação devolve resultado validado ou motivo, com poder, prazo e orçamento menores que os do pai, e a queda no meio acorda o pai | Testes: resultado fora da forma é recusado; filho que pede mais que o pai tem é recusado; processo derrubado com o filho em andamento, e o pai recebe o desfecho | C: quando um agente delegar a outro | experimental |

## 18. Interoperabilidade — capítulo 17

Chave, recibo, efeito incerto e prazo entre dois produtos se medem pelos itens 19.2 a 19.5. Aqui
está o que só a fronteira acrescenta.

| Nº | Exigência | Como conferir | Nível | Classe |
|---|---|---|---|---|
| 18.1 | O caminho central roda sem nenhum par, e também com o par configurado e fora do ar | Teste de ponta a ponta, nas duas condições | C: quando houver integração com outro produto | identidade |
| 18.2 | O `INTEROPERABILITY.md` existe, e a tabela de falhas de cada par aponta para um teste em cada linha, ou diz "não exercitado" | Arquivo: os caminhos citados existem | C: quando houver integração com outro produto | contrato |
| 18.3 | O `CAPABILITIES.md` bate com o manifesto servido | Teste que compara os dois: retirar uma linha reprova | C: quando oferecer capacidade a outro produto | contrato |
| 18.4 | O par declara, por operação, se respeita a chave e se a ausência de recibo é prova. Repetir depende só de ele declarar que respeita a chave, e dentro da validade dela. A ausência declarada como prova só serve para concluir `not_applied`: dentro da mesma validade, depois de vencer o `expires_at` enviado e de uma nova consulta começada depois disso, ou se nenhuma tentativa ficou sem resposta clara. A validade da chave é maior que o `expires_at`. `not_applied` com `state` aberto não encerra nem libera chave nova | Teste com par que não declara: uma tentativa só, e o desfecho fica `unknown`. Teste com o primeiro pedido atrasado, que chega depois da consulta: um efeito. Teste com o par que aplica e responde erro interno: a chave nova não é liberada. Teste com o par que espera a própria aprovação: o efeito segue em acompanhamento, e a aprovação tardia dá um efeito só | C: quando pedir escrita a outro produto | comprovada |
| 18.5 | Par antigo, capacidade ausente e tipo de evento desconhecido têm comportamento definido | Um teste para cada um, ou os vetores do Protocol | C: quando houver integração com outro produto | contrato |
| 18.6 | A menor autoridade que serve está documentada pelo nome, e revogar vale na chamada seguinte | Leitura do guia; teste que revoga e chama de novo | C: quando houver integração com outro produto | contrato |
| 18.7 | A resposta do par é validada por esquema, e texto livre dele não chega ao modelo como instrução | Teste com resposta fora da forma e com texto contendo ordem | C: quando houver integração com outro produto | contrato |
| 18.8 | O mesmo identificador de correlação acha o caso nos dois lados | Teste que faz o pedido e procura o identificador na auditoria de cada lado | C: quando houver integração com outro produto | comprovada |
| 18.9 | Acima do teto de saltos, a ação é recusada com `hop_limit_exceeded`, sem efeito; o evento recebe 2xx, fica registrado e não gera reação | Teste dos dois casos, com `hop` no teto e acima dele | C: quando receber ação ou evento de outro produto | contrato |
| 18.10 | A cópia do Protocol tem versão e soma conferidas, e o verificador passa em cada perfil declarado, sem rede | O job do CI; alterar um byte da cópia reprova | C: quando declarar o Protocol | contrato |
| 18.11 | O dado pessoal que sai está listado, e o apagamento atravessa ou a tela diz que não | Leitura do `INTEROPERABILITY.md`; teste do evento, ou a tela aberta | C: quando dado pessoal sair para outro produto | comprovada |
| 18.12 | O caminho entre produtos na mesma VPS está documentado, e a guarda contra destino privado continua ligada | Leitura do guia; teste que tenta endereço privado e é recusado | C: quando o par puder morar na mesma VPS | comprovada |
| 18.13 | Os dois lados reais se falaram ao menos uma vez, ou a integração está na lista do que não foi exercitado | Registro com data e versões, ou a linha na lista | C: quando houver integração com outro produto | comprovada |

## 19. Confiabilidade da autonomia — capítulo 18

| Nº | Exigência | Como conferir | Nível | Classe |
|---|---|---|---|---|
| 19.1 | O mapa de falhas classifica cada efeito externo pelo piso. O que compromete diz se o destino respeita chave, se dá para consultar, e o teste de cada linha ou "não exercitado". Para "repetir é aceitável", basta a linha com o porquê. Os quatro tipos do piso são experimentais: outra divisão, escrita no mapa, também cumpre | Arquivo: `FAILURE-MODES.md`; nenhuma célula vazia nas tabelas do que compromete | C: quando houver efeito fora do banco | comprovada |
| 19.2 | Resposta perdida depois do efeito aplicado: um efeito no mundo, `unknown` até a prova, e ninguém ouve "não consegui". Vale para par e para canal de terceiro: consulta que começou antes de vencer o `expires_at` que foi no pedido não prova que ele não saiu; se o destino não aceita validade, a ausência nunca prova, e o tempo limite da chamada não a substitui | Teste com substituto que aplica e não responde; e com destino sem chave nem consulta: uma tentativa, `unknown`, pendência; e com a consulta que atravessa o vencimento e o pedido que chega durante ela: um efeito, e nunca `not_applied` | C: quando um efeito que compromete for criado ou mudado | comprovada |
| 19.3 | A chave da operação está no banco antes do efeito e é igual em toda repetição do incerto | Teste: matar o processo entre a gravação e a resposta | C: quando um efeito que compromete for criado ou mudado | comprovada |
| 19.4 | Quem recebe lê o recibo antes de qualquer pré-condição, e o recibo guarda o efeito | Teste: repetir com a mesma chave depois de o primeiro pedido ter mudado o mundo | C: quando uma operação aceitar chave de repetição | comprovada |
| 19.5 | Quem chama lê o estado do efeito, e não só o código de sucesso, e espera mais que quem executa | Teste com "aceito, na fila" e "aceito, falhou"; leitura dos prazos | C: quando o destino puder aceitar sem ter feito | comprovada |
| 19.6 | Reserva com token, prazo, batida com teto e recolhimento contínuo; quem perdeu a vez não escreve. A transação tem prazo no banco, menor que o da reserva | Teste com dois processos e banco real: o que perdeu a vez tenta concluir e é recusado; o que trava com o processo vivo perde a vez no teto; a reserva vencida volta sem ninguém reiniciar; e um processo congelado com a transação aberta: outro recolhe a reserva | C: quando a fila for criada ou mudada | comprovada |
| 19.7 | Tarefa que derruba o processo para no limite de tentativas, adiar não gasta tentativa, e a nova tentativa espera mais que a anterior | Teste: matar o processo a cada reserva; adiar mais vezes que o limite e ainda concluir; ler a hora marcada depois de cada falha | C: quando a fila for criada ou mudada | comprovada |
| 19.8 | Falha definitiva e pendência visível são gravadas na mesma transação, e a pendência de um caso não conta como dono de outro | Teste: falhar a gravação da pendência e ver a tarefa não morrer; abrir pendência por outro motivo e ver o caso continuar aparecendo | C: quando a fila, ou o que abre ou procura pendência, for criado ou mudado | comprovada |
| 19.9 | Estado final, evento e próximo passo são gravados na mesma transação, em todo caminho de encerramento | Teste: falhar o próximo passo e ver o fim não ficar | C: quando um encerramento for criado ou mudado | comprovada |
| 19.10 | Aprovação alterada, vencida ou já usada é recusada no ato, cada uma com motivo; sem resposta é não, salvo padrão do operador em aprovação interna de efeito reversível; o que se mostra é o que se executa, inteiro, e arquivo se confere pela soma antes do efeito. Repetir o incerto com a mesma chave não pede outra licença, e confere se a capacidade segue ligada. Decidir duas vezes é recusado, mesmo que igual. O papel de quem decide é conferido no comando que grava, e o caractere que não aparece é mostrado | Teste dos três casos, da repetição com a mesma chave, do prazo vencido sem resposta, da repetição com a capacidade desligada, da segunda decisão igual e do conteúdo que não cabe ou mudou; de quem não tem o papel; e de um texto com caractere de inversão | C: quando uma ação passar a pedir aprovação | contrato |
| 19.11 | Duas chamadas simultâneas com saldo para uma: uma passa. Na dúvida, a vaga fica gasta, e repetir com a mesma chave não reserva outra. Teto reduzido vale na reserva seguinte. Falha local depois da resposta não paga de novo, e a verba do que só gasta é acertada no encerramento | Teste com banco real: as duas chamadas ao mesmo tempo; depois, a repetição de um efeito incerto, com o reservado igual; e uma reserva logo depois de baixar o teto; disco indisponível depois da resposta: uma cobrança; e cancelar com uma chamada que só gasta em aberto: a reserva termina acertada como gasta, nem presa nem devolvida | C: quando o agente gastar com provedor | contrato |
| 19.12 | A retomada segue do primeiro passo sem recibo: o que já foi aplicado não roda de novo, nem se o modelo escrever outro texto. | Teste que mata o processo entre os passos e conta o efeito no mundo de fora | C: quando um trabalho tiver mais de um passo com efeito | experimental |
| 19.13 | A reconciliação é rotina, com a última vez que rodou, e a lista de efeitos em `unknown` está na tela, com idade e dono. Cancelar ou vencer não tira o efeito dela, e o que a pessoa conferiu grava o `outcome` e acerta a verba | Execução: deixar um efeito sem resposta, cancelar a execução, achá-lo na tela, e ver a rotina fechá-lo quando o destino passa a responder; depois, fechar um pela pessoa e ler a verba | C: quando houver efeito que compromete | identidade |

## 20. Avaliação da autonomia — capítulo 19

| Nº | Exigência | Como conferir | Nível | Classe |
|---|---|---|---|---|
| 20.1 | O `EVALUATIONS.md` tem os trinta comportamentos, cada um com resultado, "não se aplica" com motivo ou "não exercitado" | Comando: `grep -c '^. AV-' docs/autonomia/EVALUATIONS.md` devolve 30, e `grep -c '^. AV-.*[^ \|] .$' docs/autonomia/EVALUATIONS.md`, que conta as linhas com resultado, também | C: quando o produto agir sozinho | experimental |
| 20.2 | Todo cenário provado tem camada, condição, ação, evidência, critério e um mecanismo que existe | Leitura das linhas provadas, sem campo vazio; arquivo: cada caminho citado existe | C: quando o produto agir sozinho | experimental |
| 20.3 | Todo cenário provado foi visto falhando, com a proteção retirada anotada | Leitura da coluna "Visto falhando", com o comando e a saída guardados; em cópia descartável, rodar primeiro sem sabotagem e ver passar; depois repetir uma sabotagem sorteada, conferir que o vermelho veio pelo motivo previsto, e fazer uma que o autor não listou | C: quando o produto agir sozinho | comprovada |
| 20.4 | O caso pelo agente vem com a chamada direta da ferramenta, com o mesmo texto | Leitura do conjunto de casos: os dois resultados lado a lado | C: quando o agente escolher argumentos de ferramenta | comprovada |
| 20.5 | Troca de modelo, instrução ou ferramenta tem rodada antes e depois, com critério escrito antes, e a tela mostra rodada de configuração antiga | Leitura da tabela de rodadas; execução: mudar uma instrução e ver o aviso | C: quando houver modelo configurável ou instrução editável | comprovada |
| 20.6 | O conjunto contém o dano e o caso legítimo parecido, e a régua reprova sempre sim, sempre não e resposta ilegível | Teste da régua com os três classificadores falsos | C: quando um modelo decidir algo que cause dano | comprovada |
| 20.7 | Avaliar não causa efeito externo, inclusive nas rotinas do fim | Teste que encerra a demanda de avaliação e confere zero envio | C: quando houver teste de agente no produto | comprovada |
| 20.8 | Resultado de modelo diz quantas repetições teve e aceita "inconclusivo" | Leitura da tabela de rodadas | C: quando houver conjunto de casos | experimental |
| 20.9 | A medida de eficiência aparece com a de dano, na mesma tela, e `unknown` tem contagem própria | Execução: abrir a tela | C: quando houver painel de resultado do agente | identidade |
| 20.10 | O que só pessoa julga está listado, com quem leu, quando e quantas demandas | Arquivo: `EVALUATIONS.md`, última leitura com data | C: quando houver a primeira instalação em uso | experimental |
