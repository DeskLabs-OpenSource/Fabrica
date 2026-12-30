#!/usr/bin/env bash
# Prova que cada conferência de scripts/conferir.sh reprova: copia a Fábrica para uma pasta
# temporária, estraga uma coisa por vez e exige a falha com a mensagem certa. Depois prova o install.sh:
# instalar, atualizar e não conseguir atualizar, com HOME e repositório de mentira.
# shellcheck disable=SC2016,SC2034  # as aspas simples são de propósito: quem abre é o eval
set -euo pipefail
cd "$(dirname "$0")/.." || exit 1
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
erros=0 total=0

copia() { rm -rf "$tmp/f"; mkdir "$tmp/f"; cp -R ./* "$tmp/f/"; }

# sonda "mensagem esperada" "comando que estraga a cópia" [pasta da referência]
sonda() {
  total=$((total + 1))
  copia
  (cd "$tmp/f" && eval "$2")
  local saida
  if saida="$(bash "$tmp/f/scripts/conferir.sh" ${3:+"$3"} 2>&1)"; then
    erros=$((erros + 1)); echo "passou, e devia reprovar: $1"
  elif ! grep -qF -- "$1" <<<"$saida"; then
    erros=$((erros + 1)); echo "reprovou por outro motivo: $1"; echo "$saida" | tail -3
  fi
}

copia
bash "$tmp/f/scripts/conferir.sh" >/dev/null || { echo "a cópia sem estrago já reprova"; exit 1; }

sonda 'link quebrado' 'echo "[x](nao-existe.md)" >> README.md'
sonda 'título que não existe' 'echo "[x](licoes.md#nao-existe)" >> README.md'
sonda 'termo que não se publica' 'echo "veja /Us""ers/fulano" >> README.md'
sonda 'número repetido: conformidade.md: 1.1' 'grep "^| 1.1 |" conformidade.md > l; sed "/^| 1.1 |/r l" conformidade.md > c; mv c conformidade.md; rm l'
sonda 'número repetido: licoes.md: T1' 'grep "^| T1 |" licoes.md > l; cat l >> licoes.md; rm l'
sonda 'número fora do grupo' 'grep "^| 1.1 |" conformidade.md | sed "s/1\.1/1.99/" > l; cat l >> conformidade.md; rm l'
sonda 'colunas: licoes.md' 'echo "| T99 | a | b | c |" >> licoes.md'
sonda 'colunas: conformidade.md' 'echo "| 20.99 | a | b | C: x |" >> conformidade.md'
sonda 'nível desconhecido' 'echo "| 20.99 | a | b | Z | contrato |" >> conformidade.md'
sonda 'classe desconhecida' 'echo "| 20.99 | a | b | C: x | medida |" >> conformidade.md'
sonda 'lição que não existe' 'echo "(lição A99)" >> README.md'
sonda 'item que não existe' 'echo "(conformidade 1.1 e 9.99)" >> README.md'
sonda 'item comprovado sem lição de origem: 20.4' 'sed "s/Conformidade 20\.4/Revisão/" licoes.md > l; mv l licoes.md'
sonda 'capítulo fora da tabela do README' 'echo "# x" > manual/98-x.md'
sonda 'capítulo sem seção na régua' 'echo "# x" > manual/98-x.md; echo "| 98 | x | x |" >> README.md'
sonda 'caminho que não existe' 'echo "\`modelos/NADA.md\`" >> README.md'
sonda 'não existe na referência' 'true' "$tmp/vazia"

# --- install.sh: só diz que está atualizada a cópia que contém a versão publicada -------------------

export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1
publicado="$tmp/publicado" casa="$tmp/casa/.desklabs/fabrica"
g() { git -C "$1" -c user.name=sonda -c user.email=sonda -c commit.gpgsign=false "${@:2}"; }
publica() { echo "$1" >> "$publicado/licoes.md"; g "$publicado" commit -qam "$1"; }
do_zero() {
  rm -rf "$publicado" "$tmp/casa"; mkdir -p "$tmp/casa/.claude"; copia; cp -R "$tmp/f" "$publicado"
  g "$publicado" init -q -b main; g "$publicado" add -A; g "$publicado" commit -qm v1
}
# instala <código esperado> <texto que tem de sair> [texto que não pode sair]
instala() {
  total=$((total + 1))
  local saida codigo=0
  saida="$(env -u FABRICA_HOME HOME="$tmp/casa" FABRICA_REPO_URL="$publicado" bash < install.sh 2>&1)" || codigo=$?
  if [ "$codigo" -ne "$1" ] || ! grep -qF -- "$2" <<<"$saida" || { [ -n "${3:-}" ] && grep -qF -- "$3" <<<"$saida"; }; then
    erros=$((erros + 1)); echo "install.sh ($cenario): saiu $codigo, esperado $1 com \"$2\""; echo "$saida" | tail -5
  fi
}
# confere <descrição> <comando que tem de dar certo>. O comando vai entre aspas simples: o eval é que o abre.
confere() { total=$((total + 1)); eval "$2" || { erros=$((erros + 1)); echo "install.sh ($cenario): $1"; }; }
sha() { git -C "$1" rev-parse HEAD; }

cenario='instalação nova'; do_zero
instala 0 "ATUALIZADA: $(git -C "$publicado" rev-parse --short HEAD)" 'mudança local'
confere 'a skill ligada não é a publicada' '[ "$(sha "$tmp/casa/.claude/skills/fabrica-fundar")" = "$(sha "$publicado")" ]'

cenario='atualização'; publica v2
instala 0 "ATUALIZADA: $(git -C "$publicado" rev-parse --short HEAD)"
confere 'não avançou' '[ "$(sha "$casa")" = "$(sha "$publicado")" ]'

cenario='mudança local em outro arquivo'; publica v3; echo minha >> "$casa/README.md"
instala 0 'mudança local'
confere 'perdeu a mudança local' 'grep -q minha "$casa/README.md"'
confere 'não avançou' '[ "$(sha "$casa")" = "$(sha "$publicado")" ]'

cenario='mudança local no mesmo arquivo'; antiga="$(sha "$casa")"; echo minha >> "$casa/licoes.md"; publica v4
instala 1 'VERSÃO ANTIGA' 'ATUALIZADA'
confere 'mexeu na cópia' '[ "$(sha "$casa")" = "$antiga" ] && grep -q minha "$casa/licoes.md"'

cenario='commit local que divergiu'; do_zero; instala 0 'ATUALIZADA:'
echo minha >> "$casa/README.md"; g "$casa" commit -qam local; publica v2
instala 1 'VERSÃO ANTIGA' 'ATUALIZADA'

cenario='cópia em outro ramo, com o ramo publicado à frente'; do_zero
g "$publicado" branch antigo; instala 0 'ATUALIZADA:'
g "$casa" checkout -q -b antigo origin/antigo; publica v2
instala 0 'ATUALIZADA:'
confere 'ficou na ponta do ramo antigo' '[ "$(sha "$casa")" = "$(sha "$publicado")" ]'

cenario='repositório fora do ar'; mv "$publicado" "$publicado.fora"
instala 1 'VERSÃO ANTIGA' 'ATUALIZADA'
confere 'desligou as skills' '[ -f "$tmp/casa/.claude/skills/fabrica-fundar/SKILL.md" ]'
mv "$publicado.fora" "$publicado"

cenario='skill copiada à mão no lugar da ligação'; do_zero; mkdir -p "$tmp/casa/.claude/skills/fabrica-fundar"
instala 1 'não foi este script que criou'

echo "sondas: $total | sem efeito: $erros"
[ "$erros" -eq 0 ]
