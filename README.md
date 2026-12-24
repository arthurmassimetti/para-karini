# 🎄 Para Karini

> Feliz Natal, meu amor.
> Este é o nosso primeiro Natal juntos, e eu quis te dar 2026 inteiro de presente:
> cada dia nosso virou uma bolinha na árvore. É só abrir com calma e acender.
>
> Que venham todos os outros Natais. Te amo muito. De dedinho.
>
> — Arthur

## O que é

Um cartão de Natal em forma de site, feito para abrir no celular:

1. uma caixa de presente para tocar e abrir;
2. uma fita que atravessa a nossa história de março a dezembro;
3. uma árvore de Natal com 24 bolinhas, cada uma guardando um dia;
4. um último presente embaixo da árvore, que aparece depois de acender.

Toca *Noite Feliz* em caixinha de música (dá para silenciar no botão do canto).

## Como funciona

Site estático, sem nenhuma dependência nem etapa de build.

| Arquivo | Para que serve |
|---|---|
| `index.html` | a página inteira: estilos, desenhos em SVG e o script |
| `momentos.js` | as 24 histórias da árvore (`titulo`, `texto`, `fotos`) |
| `fotos/` | as fotos (`b-*.jpg` são as miniaturas das bolinhas) |
| `fontes/` | Shrikhand e Alegreya Sans |

Para ver no computador: `python -m http.server` nesta pasta e abrir `http://localhost:8000`.

## Publicação

Cada mudança mesclada na `main` é conferida e publicada no GitHub Pages pelo
GitHub Actions (`.github/workflows/pages.yml`).
