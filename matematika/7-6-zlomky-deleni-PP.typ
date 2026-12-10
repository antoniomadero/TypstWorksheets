#set page(paper: "a4", margin: (x: 1cm, y: 0.5cm), flipped: true)
#set text(size: 9.5pt, lang: "cs")
#set enum(numbering: "a)", spacing: 0.18cm)

#let max-body = 16

#let jednicka-od = calc.round(max-body * 0.91)
#let dvojka-od = calc.round(max-body * 0.75)
#let trojka-od = calc.round(max-body * 0.4)
#let ctyrka-od = calc.round(max-body * 0.25)

#let answer = $quad/quad$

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

  v(0.5em)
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
    Vydělte zlomky. Výsledek uveďte v základním tvaru. Každá úloha je za 1 bod.
    #set text(size: 16pt, lang: "cs")
    #columns(2)[
      #set enum(spacing: 1.2cm)
      + $2/3 : 8/15 = #answer$
      + $3/5 : 6/25 = #answer$
      + $4/7 : 14/28 = #answer$
      + $5/6 : 1/2 = #answer$
      + $7/8 : 1/2 = #answer$
      + $3/4 : 1/3 = #answer$
      + $6/7 : 12/49 = #answer$
      + $8/9 : 32/27 = #answer$
      #colbreak()
      9. $9/10 : 36/50 = #answer$
      + $5/8 : 15/32 = #answer$
      + $4/9 : 5/9 = #answer$
      + $7/12 : 1/3 = #answer$
      + $8/15 : 8/9 = #answer$
      + $3/7 : 9/49 = #answer$
      + $10/21 : 5/6 = #answer$
      + $2/5 : 6/25 = #answer$
    ]
  ]),
  variant-box(title: "Písemná práce – Varianta B", [
    Vydělte zlomky. Výsledek uveďte v základním tvaru. Každá úloha je za 1 bod.
    #set text(size: 16pt, lang: "cs")
    #columns(2)[
      #set enum(spacing: 1.2cm)
      + $3/8 : 9/16 = #answer$
      + $5/14 : 4/7 = #answer$
      + $7/18 : 1/3 = #answer$
      + $9/16 : 5/16 = #answer$
      + $11/22 : 5/8 = #answer$
      + $12/27 : 4/5 = #answer$
      + $15/35 : 5/7 = #answer$
      + $6/25 : 3/5 = #answer$
      #colbreak()
      9. $7/9 : 1/3 = #answer$
      + $4/15 : 4/9 = #answer$
      + $5/12 : 5/14 = #answer$
      + $8/21 : 8/15 = #answer$
      + $10/27 : 2/9 = #answer$
      + $13/18 : 4/9 = #answer$
      + $14/25 : 21/50 = #answer$
      + $16/35 : 24/55 = #answer$
    ]
  ]),
)
