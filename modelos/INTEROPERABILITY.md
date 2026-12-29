# Interoperabilidade do <produto>

> Com quem este produto conversa, com que autoridade, e o que acontece quando o outro lado falha.
> O que ele oferece está em [`CAPABILITIES.md`](CAPABILITIES.md).
>
> Protocol: <versão da cópia, ou "não usa"> em `<pasta da cópia>`. Perfis declarados: <core, ...>.
> Verificador: `<comando>`, no job `<job do CI>`.

## Sem nenhum par

<O que o produto faz sozinho, em uma frase. Se algo aqui depende de outro produto, a fronteira
está errada.> Provado por `<caminho do teste>`.

## Pares

| Par | Para quê, em uma frase | Direção | Estado |
|---|---|---|---|
| <produto ou terceiro> | <verbo e objeto> | <nós pedimos / ele pede / os dois> | <em produção / testado com substituto / especificado> |

<Repita a seção abaixo para cada par. Apague as que não existem: produto sem par fica só com a
tabela vazia e a frase "nenhum".>

## <Par>

**Registro de decisão da fronteira:** `<caminho>`

**Dono do dado e da regra:** <qual dos dois, e de quê>

### O que atravessa

| Capacidade ou evento | Mecanismo | Quem começa | Efeito | Chave de operação | Aprovação |
|---|---|---|---|---|---|
| <`appointments.book`> | <ação / evento / consulta> | <lado> | <none / reversible / irreversible> | <honrada, por quanto tempo / não há> | <de quem, ou "não pede"> |

### Vínculo e autoridade

- **Quem cria, em cada lado, e em que tela:** <...>
- **Menor autoridade que serve:** <nomes exatos das capacidades; se o outro lado só tem papel, o
  nome exato do papel>
- **Validade e revogação:** <...>
- **O que ele não pode fazer aqui, mesmo pedindo:** <...>

### Quando o par falha

| O par está | O que quem está sendo atendido percebe | O que a equipe vê | Teste |
|---|---|---|---|
| Ausente ou fora do ar | | | `<caminho>` |
| Lento: o prazo vence antes da resposta | | | `<caminho>` |
| Antigo: sem a capacidade, ou ignora a chave | | | `<caminho>` |
| Hostil: resposta fora da forma, texto com instrução | | | `<caminho>` |
| Fez, e a resposta se perdeu | | | `<caminho>` |

### Dado pessoal que sai

| Dado | Por que precisa sair | O que acontece no pedido de apagamento |
|---|---|---|
| | | <evento enviado / fica lá, e a tela avisa> |

### Rede

<Por qual endereço se alcançam, inclusive na mesma VPS. O que fazer sem domínio.>

### Versões

| Lado | Aceita | Provado com |
|---|---|---|
| Nós | <versões do contrato> | |
| O par | <versões do produto a partir da qual funciona, e o que se perde abaixo dela> | |

### Ainda não exercitado

<O que está escrito e nunca rodou contra o par real. Com a data da última conferência.>
