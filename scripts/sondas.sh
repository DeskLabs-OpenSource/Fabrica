#!/usr/bin/env bash
# Prova que cada conferência de scripts/conferir.sh reprova: copia a Fábrica para uma pasta
# temporária, estraga uma coisa por vez e exige a falha com a mensagem certa.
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
sonda 'capítulo fora da tabela do README' 'echo "# x" > manual/98-x.md'
sonda 'capítulo sem seção na régua' 'echo "# x" > manual/98-x.md; echo "| 98 | x | x |" >> README.md'
# shellcheck disable=SC2016
sonda 'caminho que não existe' 'echo "\`modelos/NADA.md\`" >> README.md'
sonda 'não existe na referência' 'true' "$tmp/vazia"

echo "sondas: $total | sem efeito: $erros"
[ "$erros" -eq 0 ]
