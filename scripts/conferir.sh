#!/usr/bin/env bash
# Confere o que a Fábrica afirma sobre si mesma: links, títulos e caminhos citados existem; lição e
# item da régua têm número único e são achados por quem os cita; todo capítulo está no README e na
# régua; nada que não se publica entrou. Sai com erro se algo falhar.
#
#   bash scripts/conferir.sh                 confere a própria Fábrica
#   bash scripts/conferir.sh ~/.desklabs/referencia   confere também os caminhos da referência
#
# Fora do alcance: caminho do primeiro produto citado no manual, e se a frase diz a verdade.
# Mudou uma conferência? Rode também scripts/sondas.sh, que prova que cada uma reprova.
set -euo pipefail
cd "$(dirname "$0")/.." || exit 1
REF="${1:-}"
python3 - "$REF" <<'PY'
import re, os, glob, sys, collections
ref = sys.argv[1]
falhas = 0
arquivos = [f for f in glob.glob('**/*.md', recursive=True) if not f.startswith('_privado')]

def falha(msg):
    global falhas
    falhas += 1
    print(msg)

def titulos(f):
    """As âncoras que o GitHub gera para os títulos de um arquivo (sem o sufixo dos repetidos)."""
    return {re.sub(r'[^\w\- ]', '', m.strip().lower()).replace(' ', '-')
            for m in re.findall(r'^#+ (.+)$', open(f, encoding='utf-8').read(), re.M)}

# 1. Links internos apontam para arquivo, e para título, que existem.
for f in arquivos:
    t = open(f, encoding='utf-8').read()
    for m in re.finditer(r'\]\(([^)\s]+)\)', t):
        p, _, ancora = m.group(1).partition('#')
        if p.startswith('http') or not (p or ancora):
            continue
        alvo = os.path.normpath(os.path.join(os.path.dirname(f), p)) if p else f
        if not os.path.exists(alvo):
            falhas += 1
            print(f'link quebrado: {f} -> {p}')
        elif ancora and alvo.endswith('.md') and ancora not in titulos(alvo):
            falhas += 1
            print(f'título que não existe: {f} -> {p}#{ancora}')

# 2. Nada de número interno, menção a pessoa ou valor em dinheiro nos arquivos públicos.
proibido = re.compile(r'#[0-9]{2,}\b|(?<![\w`/.-])@[a-z0-9_-]{3,}|R\$ ?[0-9]')
email = re.compile(r'[A-Za-z0-9._%+-]+@[A-Za-z0-9-]+\.[A-Za-z0-9.-]*[a-z]{2,}')
local = re.compile(r'/Users/|/home/[a-z]|/private/tmp')
# Este arquivo fica de fora: ele contém os próprios padrões que procura.
textos = arquivos + [f for f in glob.glob('**/*.sh', recursive=True)
                     if not f.startswith('_privado') and f != 'scripts/conferir.sh']
for f in textos:
    for n, linha in enumerate(open(f, encoding='utf-8'), 1):
        achou = email.search(linha) or local.search(linha)
        if not achou and f.endswith('.md') and not f.startswith('modelos/'):
            achou = proibido.search(linha)
        if achou and 'noreply@' not in linha:
            falhas += 1
            print(f'termo que não se publica: {f}:{n}: {linha.strip()[:80]}')

# 3. Caminhos citados da referência existem (só com a pasta dela informada).
if ref:
    vistos = 0
    for f in ('licoes.md', 'referencia.md'):
        for linha in open(f, encoding='utf-8'):
            if not linha.startswith('| '):
                continue
            for p in re.findall(r'`([^`<>]+)`', linha):
                p = p.split(',')[0].strip()
                if '/' not in p or p.startswith(('manual/', 'modelos/', 'skills/', '~', 'http')):
                    continue
                vistos += 1
                if not os.path.exists(os.path.join(os.path.expanduser(ref), p)):
                    falhas += 1
                    print(f'não existe na referência: {f}: {p}')
    print(f'caminhos da referência conferidos: {vistos}')
    # No manual, só as pastas que apenas a referência tem.
    for f in glob.glob('manual/*.md'):
        for p in re.findall(r'`((?:apps|packages|fences|install)/[^`<>*\s]+)`', open(f, encoding='utf-8').read()):
            if not os.path.exists(os.path.join(os.path.expanduser(ref), p)):
                falhas += 1
                print(f'não existe na referência: {f}: {p}')
    if vistos == 0:
        falhas += 1
        print('nenhum caminho conferido: a sonda está cega')

# 4. Régua e lições: número único, no grupo certo, com as colunas do formato. Da seção 16 em diante, a
# régua tem a coluna da classe, que diz se o item impede a publicação.
CLASSES = {'comprovada', 'identidade', 'contrato', 'experimental'}
comprovados = set()
def linhas(f, cabecalho, item, colunas):
    grupo, vistos = None, []
    for n, linha in enumerate(open(f, encoding='utf-8'), 1):
        if m := re.match(cabecalho, linha):
            grupo = m.group(1)
        elif m := re.match(item, linha):
            vistos.append(m.group(1))
            celulas = [c.strip() for c in re.split(r'(?<!\\)\|', linha.strip())[1:-1]]
            if m.group(2) != grupo:
                falha(f'número fora do grupo: {f}:{n}: {m.group(1)} está em {grupo}')
            com_classe = f == 'conformidade.md' and int(m.group(2)) >= 16
            esperadas = colunas + com_classe
            if len(celulas) != esperadas or not all(celulas):
                falha(f'colunas: {f}:{n}: {m.group(1)} tem {len(celulas)}, esperadas {esperadas} preenchidas')
            elif f == 'conformidade.md' and not re.match(r'(F|L)\b|C: \S', celulas[3]):
                falha(f'nível desconhecido: {f}:{n}: {celulas[3][:40]}')
            elif com_classe and celulas[4] not in CLASSES:
                falha(f'classe desconhecida: {f}:{n}: {celulas[4][:40]}')
            if com_classe and celulas[-1] == 'comprovada':
                comprovados.add(m.group(1))
    for numero, vezes in collections.Counter(vistos).items():
        if vezes > 1:
            falha(f'número repetido: {f}: {numero}')
    if not vistos:
        falha(f'nenhum item lido em {f}: a sonda está cega')
    return set(vistos)

itens = linhas('conformidade.md', r'## (\d+)\. ', r'\| ((\d+)\.\d+) \|', 4)
licoes = linhas('licoes.md', r'## ([A-Z])\. ', r'\| (([A-Z])\d+) \|', 5)

# 5. Quem cita uma lição ou um item da régua cita um que existe. P1 e P2 são os produtos. E todo item de
# classe comprovada tem uma lição que o cita: sem erro de origem, a classe é outra.
cobrados = set()
for f in arquivos:
    for n, linha in enumerate(open(f, encoding='utf-8'), 1):
        prosa = re.sub(r'`[^`]*`', '', linha)
        for x in re.findall(r'(?<![\w-])[A-OQ-T]\d{1,2}(?![\w-])', prosa):
            if x not in licoes:
                falha(f'lição que não existe: {f}:{n}: {x}')
        for bloco in re.findall(r'(?:[Cc]onformidade|\bite(?:m|ns)) (\d+\.\d+(?:(?:, | e | a )\d+\.\d+)*)', prosa):
            for x in re.findall(r'\d+\.\d+', bloco):
                if f == 'licoes.md':
                    cobrados.add(x)
                if x not in itens:
                    falha(f'item que não existe: {f}:{n}: {x}')

for x in sorted(comprovados - cobrados):
    falha(f'item comprovado sem lição de origem: {x}')

# 6. Todo capítulo está na tabela do README e tem seção na régua. O 00 é o próprio método.
leiame, regua = (open(f, encoding='utf-8').read() for f in ('README.md', 'conformidade.md'))
for cap in sorted(glob.glob('manual/[0-9][0-9]-*.md')):
    nn = os.path.basename(cap)[:2]
    if not re.search(rf'^\| {nn} \|', leiame, re.M):
        falha(f'capítulo fora da tabela do README: {cap}')
    if nn != '00' and not re.search(rf'^## \d+\. .*\bcapítulos? (\d\d(, | e ))*{nn}\b', regua, re.M):
        falha(f'capítulo sem seção na régua: {cap}')

# 7. Caminho da própria Fábrica citado entre crases existe. `manual/03` vale pelo capítulo 03.
for f in arquivos:
    for n, linha in enumerate(open(f, encoding='utf-8'), 1):
        for p in re.findall(r'`((?:manual|modelos|skills|scripts)/[^`<>*\s]*)`', linha):
            if p.startswith('scripts/') and f in ('licoes.md', 'referencia.md'):
                continue  # nesses dois, scripts/ é da referência: a conferência 3 é que olha
            if not os.path.exists(p) and not (re.fullmatch(r'manual/\d\d', p) and glob.glob(p + '-*')):
                falha(f'caminho que não existe: {f}:{n}: {p}')

print(f'arquivos lidos: {len(arquivos)} | lições: {len(licoes)} | itens: {len(itens)} | falhas: {falhas}')
sys.exit(1 if falhas else 0)
PY
