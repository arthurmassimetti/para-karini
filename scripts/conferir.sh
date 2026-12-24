#!/usr/bin/env bash
# Confere que toda foto e fonte citada no site existe. Falha (exit 1) se faltar alguma.
set -u
falta=0
checa() { [ -f "$1" ] || { echo "FALTA: $1"; falta=1; }; }
for f in $(grep -oE "(fotos|fontes)/[0-9a-z-]+\.(jpg|woff2)" index.html | sort -u); do checa "$f"; done
for n in $(grep -oE "'[0-9]{3}'" momentos.js | tr -d "'" | sort -u); do checa "fotos/$n.jpg"; done
for n in $(grep -oE "capa:'[0-9]{3}'" momentos.js | grep -oE "[0-9]{3}"); do checa "fotos/b-$n.jpg"; done
total=$(grep -c "^{id:" momentos.js)
[ "$total" -eq 24 ] || { echo "Esperava 24 momentos na árvore, achei $total"; falta=1; }
node --check momentos.js || falta=1
[ "$falta" -eq 0 ] && echo "Tudo certo: $total momentos, nenhuma foto ou fonte faltando."
exit $falta
