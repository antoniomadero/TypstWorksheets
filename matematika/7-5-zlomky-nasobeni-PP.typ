#set page(paper: "a4", margin: (x: 1cm, y: 0.5cm), flipped: true)
#set text(size: 9.5pt, lang: "cs")
#show strong: set text(size: 13pt)
#set enum(numbering: "a)", spacing: 1.3cm)

#let max-body = 10

#let jednicka-od = calc.round(max-body * 0.91)
#let dvojka-od = calc.round(max-body * 0.75)
#let trojka-od = calc.round(max-body * 0.4)
#let ctyrka-od = calc.round(max-body * 0.25)

#let variant-box(title: "Varianta A", body) = {
  block(
    width: 100%,
    inset: 10pt,
    radius: 5pt,
    fill: rgb("#e2e2e2"),
  )[
    *Jméno a příjmení:  #h(3fr) Body: #h(1fr) Známka: #h(1fr) *

    #align(center)[
      #text(weight: "bold", size: 12pt)[#title]
    ]
  ]

  v(1em)
  body
  v(1fr)
  block(
    radius: 5pt,
    clip: true,
    stroke: 1pt + gray,
    fill: rgb("#eeeeee"),
  )[
    #text(size: 6pt)[
      #table(
        columns: 6,
        align: center,
        stroke: 0.5pt,

        [Známka], [1], [2], [3], [4], [5],
        [Body],
        [#max-body–#jednicka-od],
        [#(jednicka-od - 1)–#dvojka-od],
        [#(dvojka-od - 1)–#trojka-od],
        [#(trojka-od - 1)–#ctyrka-od],
        [#(ctyrka-od - 1)–0],
      )
    ]
  ]
}

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1.5cm,

  variant-box(title: "Písemná práce – Varianta A", [
    Násobte zlomky. Před násobením krátte křížem, výsledek uveďte v základním tvaru. Každá úloha je za 1 bod.
    #v(0.4cm)
    #text(size: 16pt)[
      #grid(
        columns: (1fr, 1fr),
        column-gutter: 0.6cm,
        align: top,
        [
          #strong[a)] $2/3 dot 9/10$ = #h(0.8cm)
          #v(0.7cm)
          #strong[b)] $3/4 dot 8/9$ = #h(0.8cm)
          #v(0.7cm)
          #strong[c)] $5/6 dot 9/20$ = #h(0.8cm)
          #v(0.7cm)
          #strong[d)] $7/12 dot 8/21$ = #h(0.8cm)
          #v(0.7cm)
          #strong[e)] $4/15 dot 25/32$ = #h(0.8cm)
        ],
        [
          #strong[f)] $9/14 dot 7/18$ = #h(0.8cm)
          #v(0.7cm)
          #strong[g)] $11/16 dot 8/33$ = #h(0.8cm)
          #v(0.7cm)
          #strong[h)] $10/21 dot 14/25$ = #h(0.8cm)
          #v(0.7cm)
          #strong[i)] $12/35 dot 14/18$ = #h(0.8cm)
          #v(0.7cm)
          #strong[j)] $15/22 dot 11/30$ = #h(0.8cm)
        ],
      )
    ]
  ]),
  variant-box(title: "Písemná práce – Varianta B", [
    Násobte zlomky. Před násobením krátte křížem, výsledek uveďte v základním tvaru. Každá úloha je za 1 bod.
    #v(0.4cm)
    #text(size: 16pt)[
      #grid(
        columns: (1fr, 1fr),
        column-gutter: 0.6cm,
        align: top,
        [
          #strong[a)] $3/5 dot 10/21$ = #h(0.8cm)
          #v(0.7cm)
          #strong[b)] $4/9 dot 27/32$ = #h(0.8cm)
          #v(0.7cm)
          #strong[c)] $5/8 dot 12/25$ = #h(0.8cm)
          #v(0.7cm)
          #strong[d)] $7/10 dot 15/28$ = #h(0.8cm)
          #v(0.7cm)
          #strong[e)] $6/13 dot 26/9$ = #h(0.8cm)
        ],
        [
          #strong[f)] $8/15 dot 25/32$ = #h(0.8cm)
          #v(0.7cm)
          #strong[g)] $9/20 dot 10/27$ = #h(0.8cm)
          #v(0.7cm)
          #strong[h)] $14/25 dot 15/42$ = #h(0.8cm)
          #v(0.7cm)
          #strong[i)] $16/21 dot 7/24$ = #h(0.8cm)
          #v(0.7cm)
          #strong[j)] $18/35 dot 14/27$ = #h(0.8cm)
        ],
      )
    ]
  ]),
)
