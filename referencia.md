# Implementação de referência

> Onde ver cada mecânica funcionando. A Fábrica não guarda código: ela aponta para o
> repositório do [DeskVoice](https://github.com/DeskLabs-OpenSource/DeskVoice), que é o produto
> fundado por este método.

## Como usar

Ao fundar um produto, clone o repositório de referência numa pasta só de leitura e leia a peça
antes de escrever a sua. O que você trouxer entra no arquivo de créditos do produto novo.

```bash
git clone --depth 1 https://github.com/DeskLabs-OpenSource/DeskVoice.git "${FABRICA_REFERENCIA:-$HOME/.desklabs/referencia}"
```

Três avisos:

- **É um produto, e não um template.** Cada peça carrega o domínio dele. A coluna "O que muda"
  diz o que é do domínio.
- **A referência também tem dívidas.** O que ela ainda não cumpre da própria Fábrica está
  medido no relatório de auditoria dela; o fim deste arquivo diz onde. Não copie essas partes.
- **Se a stack do produto novo for outra,** as peças valem como desenho, e não como código.

## Documentos

| Peça | Caminho na referência | O que muda |
|---|---|---|
| Documento de autoridade | `AGENTS.md`, `CLAUDE.md` | Stack, mapa de pastas, convenções de domínio |
| Visão | `VISION.md` | Tudo, menos a estrutura |
| Desenho da fundação | `docs/specs/` | Tudo, menos a estrutura |
| Governança | `GOVERNANCE.md` | A regra de produto sobre o abuso do domínio |
| Contribuição | `CONTRIBUTING.md` | Comandos |
| Segurança, com limites conhecidos | `SECURITY.md` | Os limites |
| Créditos | `CREDITS.md` | Tudo |
| Roteiro | `ROADMAP.md` | Tudo |
| Registros de decisão | `docs/decisions/` | Tudo, menos a forma |
| Doutrinas | `docs/doctrine/` | As de domínio |
| Guia de custos e guia do implementador | `docs/guides/` | Os números e o público |

## Cercas

Pasta `fences/`. Cada arquivo abre com dono, motivo e data de revisão.

| Cerca | Vale para qualquer produto? |
|---|---|
| `fences-have-owner-and-review-date` | Sim |
| `every-table-has-organization-id` | Sim, se houver banco |
| `migrations-are-timestamped-and-unique` | Sim, se houver banco |
| `env-vars-have-defaults`, com a lista `env-allowlist` | Sim |
| `no-raw-sql-outside-core` | Sim, ajustando o que conta como acesso direto |
| `system-access-is-allowlisted`, com a lista | Sim |
| `one-file-per-piece` | Sim, trocando as pastas de peças |
| `ui-text-lives-in-dictionaries` | Sim |
| `no-conflict-markers` | Sim |
| `docs-point-to-existing-files` | Sim |
| `workflows-declare-permissions` | Sim |
| `workflows-cancel-superseded-runs` | Sim |
| `welcome-does-not-checkout` | Sim |
| `release-fragments-are-valid` | Sim |
| `skills-mirror-is-in-sync` | Sim |
| `fonts-are-vendored` | Sim, se houver painel |
| `third-party-images-are-pinned` | Sim |
| `secret-columns-are-encrypted` | Sim, trocando a lista de colunas |
| `queue-consumers-listen` | Sim, se a fila for por notificação |
| `tests-do-not-read-the-real-clock` | Sim |
| `tests-do-not-pin-the-port` | Sim |

A pasta tem outras, quase todas do domínio. Abra-a antes de escrever a sua: a lista acima envelhece.

## Núcleo

| Peça | Caminho na referência | O que muda |
|---|---|---|
| Porta única por organização e porta de sistema | `packages/core/src/with-org.ts` | Nada na ideia |
| Teste de isolamento gerado do catálogo | `packages/core/test/isolation.db.test.ts` | As fábricas de linha por tabela |
| Teste de isolamento pelas rotas | `apps/panel/src/app/api/v1/isolation.db.test.ts` | As rotas |
| Executor de migrations com resumo de cada arquivo | `packages/core` | Nada |
| Registro de eventos com vocabulário fechado | `packages/core` | O vocabulário |
| Fila por notificação | `packages/core` | Os tipos de tarefa |
| Cifra de segredos | `packages/core` | Nada |
| Contexto de sessão e papéis | `apps/panel/src/server/context.ts` | Os papéis |

## Autonomia e conectores

A referência não cumpre os capítulos 15 a 19 inteiros: ela é anterior a eles. A última coluna
anota o que falta, e não é completa: antes de trazer uma peça, meça-a pelo item da régua.

| Peça | Caminho na referência | O que falta |
|---|---|---|
| Vaga reservada antes do efeito, por ferramenta | `packages/tools/src/run-tool.ts` | A conta mora na memória do processo e vale para um processo só. Para dinheiro, a reserva é no banco (item 19.11) |
| Os três resultados de uma ferramenta | `packages/tools/src/types.ts` | — |
| Passagem entre agentes | `packages/tools/src/handoff.ts` | Reconhecer a volta sem fato novo |
| Fila, com tentativa contada na reserva e recuo crescente | `packages/core/src/queue.ts`, `apps/routines/src/runner.ts` | Reserva com token, prazo e batida (lição S6); pendência junto da falha definitiva (lição S10) |
| Fechamento do que ficou aberto depois de uma queda | `apps/voice/src/reconcile.ts` | Roda na partida, e supõe um processo só; não retoma, porque uma ligação não volta |
| Memória entre ligações, com prazo | `packages/core/src/caller-memory.ts` | — |
| Testes do agente, com resumo da configuração | `apps/voice/src/agent-test.ts` | Versão da definição (lição Q4) |
| Conector com outro produto da família | `packages/tools/src/connectors/deskcomm-agenda.ts`, `docs/decisions/0022-conector-com-o-deskcomm-pelo-mcp.md` | A ligação real, com as duas instalações (lição R3) |
| Chamada de saída que recusa destino privado | `packages/tools/src/net/safe-fetch.ts` | — |
| Servidor MCP só de leitura | `apps/panel/src/app/api/mcp/route.ts` | Porta de escrita, com recibo |

## CI e versões

| Peça | Caminho na referência | O que muda |
|---|---|---|
| Verificação com check agregador, instalador de verdade e testes de tela no navegador | `.github/workflows/ci.yml`, `apps/panel/test/e2e/` | Os jobs de domínio |
| Mensagem que diz de quem é a culpa | `.github/actions/explain-failure/` | Nada |
| Acolhida | `.github/workflows/welcome.yml` | O texto e o prazo medido |
| Publicação de imagens | `.github/workflows/publish-image.yml` | Os nomes das imagens |
| Corte de versão | `.github/workflows/release.yml`, `scripts/release/`, `scripts/release.ts` | O nome do repositório |
| Fragmentos | `.changes/README.md` | Nada |
| Proteção do ramo | `scripts/github/apply-ruleset.sh` | O nome do check, e a passagem de administrador, que sai |

## Skills

| Peça | Caminho na referência | O que muda |
|---|---|---|
| Fonte e espelho | `.agents/skills/`, `scripts/sync-skills.ts` | Nada |
| Roteamento situação → skill | `.agents/rules/` | Os nomes |
| Contribuir: quem sou, pré-voo, hooks | `.agents/skills/deskvoice-contribuir/` | O que o pré-voo mede |
| Doutrina em forma de lista | `.agents/skills/deskvoice-doutrina/` | As regras |
| Instalar e operar | `.agents/skills/deskvoice-instalar/`, `.agents/skills/deskvoice-operar/` | Os passos |
| Uma skill por tipo de peça plugável | `.agents/skills/deskvoice-ferramenta/`, `.agents/skills/deskvoice-motor-de-voz/` | As peças do domínio |

## Instalação

Pasta `install/`.

| Peça | Arquivo | O que muda |
|---|---|---|
| Entrada de uma linha | `get.sh` | O endereço |
| Instalador | `install.sh` | As perguntas e os serviços |
| Funções comuns, permissões explícitas, detecção de proxy, condição do parceiro | `_common.sh` | Os serviços |
| Saúde por peça e por ligação | `healthcheck.sh` | As peças |
| Backup e restauração conferidos | `backup.sh`, `restore.sh` | O que entra no backup |
| Atualização com volta automática | `update.sh` | As peças essenciais |
| Diagnóstico mascarado | `diagnose.sh` | O que coleta |
| Recuperação de senha | `reset-password.sh` | Nada |
| Testes do kit | `install/test/` | Os casos |
| Composição e proxy | `deploy/docker-compose.yml` | Os serviços |

## O que a referência ainda não cumpre, e o que nunca exercitou

Essas duas listas moram no próprio produto, num lugar só, na pasta de fundação dele, e são
atualizadas a cada auditoria:

- a lista do que está configurado e nunca rodou de verdade (arquivo `nao-exercitado.md`);
- o resultado de cada item de [`conformidade.md`](conformidade.md), no relatório mais recente
  (arquivo `conformidade-<data>.md`).

**Estado conferido em 30/12/2026,** na versão 0.77.0: os dois arquivos estão no ramo principal, em
`docs/fundacao/`. A última auditoria é de 12/11/2026, e a referência mudou muito desde então: **o relatório
dela diz menos do que o código faz hoje.** Confira a peça, e não só a linha.

Antes de trazer uma peça, procure o item dela no relatório. Peça de item não conforme vale
como aviso do que não fazer.

O que continuava aberto naquela data, para ninguém copiar por engano:

- o script que aplica a regra do ramo dá passagem ao administrador da organização;
- a auditoria deixou itens de nível F não conformes, sem o aceite escrito do dono: a publicação veio
  antes, fora da ordem do método;
- nenhuma instalação, num servidor recém-criado, terminou pela linha única sem intervenção;
- a conversa com outro produto da família não foi exercitada numa ligação real. O que já foi medido está no
  [capítulo 17](manual/17-interoperabilidade.md).

O que a primeira auditoria apontou e **já foi corrigido**: a instalação grava o número da versão, e não um
canal; sem domínio, o padrão é o painel só local; as fontes estão no repositório; o CI roda o instalador de
verdade e dirige o navegador; há rotina que executa a retenção de transcrições e gravações.
