#set page(paper: "a4", margin: (x: 1cm, y: 0.5cm), flipped: true)
#set text(size: 9.5pt, lang: "cs")
#show strong: set text(size: 13pt)
#set enum(numbering: "a)", spacing: 1.3cm)

#let max-body = 10

#let jednicka-od = calc.round(max-body * 0.91)
#let dvojka-od = calc.round(max-body * 0.75)
#let trojka-od = calc.round(max-body * 0.4)
#let ctyrka-od = calc.round(max-body * 0.25)

#let answer(a, b) = text(fill: rgb("#c00000"))[$frac(#text(str(a)), #text(str(b)))$]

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

  variant-box(title: "Řešení – Varianta A", [
    Krácení křížem je zapsáno před násobením. Výsledky jsou červeně.
    #v(0.4cm)
    #text(size: 12pt)[
      #grid(
        columns: (1fr, 1fr),
        column-gutter: 0.6cm,
        align: top,
        [
          #strong[a)] $frac(2,3) dot frac(9,10) = frac(1,1) dot frac(3,5) =$ #answer(3,5)
          #v(0.7cm)
          #strong[b)] $frac(3,4) dot frac(8,9) = frac(1,1) dot frac(2,3) =$ #answer(2,3)
          #v(0.7cm)
          #strong[c)] $frac(5,6) dot frac(9,20) = frac(1,4) dot frac(3,2) =$ #answer(3,8)
          #v(0.7cm)
          #strong[d)] $frac(7,12) dot frac(8,21) = frac(1,3) dot frac(2,3) =$ #answer(2,9)
          #v(0.7cm)
          #strong[e)] $frac(4,15) dot frac(25,32) = frac(1,3) dot frac(5,8) =$ #answer(5,24)
        ],
        [
          #strong[f)] $frac(9,14) dot frac(7,18) = frac(1,2) dot frac(1,2) =$ #answer(1,4)
          #v(0.7cm)
          #strong[g)] $frac(11,16) dot frac(8,33) = frac(1,2) dot frac(1,3) =$ #answer(1,6)
          #v(0.7cm)
          #strong[h)] $frac(10,21) dot frac(14,25) = frac(2,3) dot frac(2,5) =$ #answer(4,15)
          #v(0.7cm)
          #strong[i)] $frac(12,35) dot frac(14,18) = frac(2,5) dot frac(2,3) =$ #answer(4,15)
          #v(0.7cm)
          #strong[j)] $frac(15,22) dot frac(11,30) = frac(1,2) dot frac(1,2) =$ #answer(1,4)
        ],
      )
    ]
  ]),
  variant-box(title: "Řešení – Varianta B", [
    Krácení křížem je zapsáno před násobením. Výsledky jsou červeně.
    #v(0.4cm)
    #text(size: 12pt)[
      #grid(
        columns: (1fr, 1fr),
        column-gutter: 0.6cm,
        align: top,
        [
          #strong[a)] $frac(3,5) dot frac(10,21) = frac(1,7) dot frac(2,1) =$ #answer(2,7)
          #v(0.7cm)
          #strong[b)] $frac(4,9) dot frac(27,32) = frac(1,8) dot frac(3,1) =$ #answer(3,8)
          #v(0.7cm)
          #strong[c)] $frac(5,8) dot frac(12,25) = frac(1,5) dot frac(3,2) =$ #answer(3,10)
          #v(0.7cm)
          #strong[d)] $frac(7,10) dot frac(15,28) = frac(1,4) dot frac(3,2) =$ #answer(3,8)
          #v(0.7cm)
          #strong[e)] $frac(6,13) dot frac(26,9) = frac(2,3) dot frac(2,1) =$ #answer(4,3)
        ],
        [
          #strong[f)] $frac(8,15) dot frac(25,32) = frac(1,4) dot frac(5,3) =$ #answer(5,12)
          #v(0.7cm)
          #strong[g)] $frac(9,20) dot frac(10,27) = frac(1,3) dot frac(1,2) =$ #answer(1,6)
          #v(0.7cm)
          #strong[h)] $frac(14,25) dot frac(15,42) = frac(1,3) dot frac(3,5) =$ #answer(1,5)
          #v(0.7cm)
          #strong[i)] $frac(16,21) dot frac(7,24) = frac(2,3) dot frac(1,3) =$ #answer(2,9)
          #v(0.7cm)
          #strong[j)] $frac(18,35) dot frac(14,27) = frac(2,3) dot frac(2,5) =$ #answer(4,15)
        ],
      )
    ]
  ]),
)
