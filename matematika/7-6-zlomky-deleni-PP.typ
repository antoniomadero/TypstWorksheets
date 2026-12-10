#set page(paper: "a4", margin: (x: 1cm, y: 0.5cm), flipped: true)
#set text(size: 9.5pt, lang: "cs")
#set enum(numbering: "a)", spacing: 0.18cm)

#let max-body = 16

#let jednicka-od = calc.round(max-body * 0.91)
#let dvojka-od = calc.round(max-body * 0.75)
#let trojka-od = calc.round(max-body * 0.4)
#let ctyrka-od = calc.round(max-body * 0.25)

#let answer = $frac(quad, quad)$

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
      + $frac(2,3) : frac(4,9) = #answer$
      + $frac(3,5) : frac(6,25) = #answer$
      + $frac(4,7) : frac(14,28) = #answer$
      + $frac(5,6) : frac(15,18) = #answer$
      + $frac(7,8) : frac(21,32) = #answer$
      + $frac(3,4) : frac(9,16) = #answer$
      + $frac(6,7) : frac(12,49) = #answer$
      + $frac(8,9) : frac(32,27) = #answer$
      #colbreak()
      9. $frac(9,10) : frac(36,50) = #answer$
      + $frac(5,8) : frac(15,32) = #answer$
      + $frac(4,9) : frac(12,27) = #answer$
      + $frac(7,12) : frac(21,36) = #answer$
      + $frac(8,15) : frac(16,45) = #answer$
      + $frac(3,7) : frac(9,49) = #answer$
      + $frac(10,21) : frac(20,63) = #answer$
      + $frac(2,5) : frac(6,25) = #answer$
    ]
  ]),
  variant-box(title: "Písemná práce – Varianta B", [
    Vydělte zlomky. Výsledek uveďte v základním tvaru. Každá úloha je za 1 bod.
    #set text(size: 16pt, lang: "cs")
    #columns(2)[
      #set enum(spacing: 1.2cm)
      + $frac(3,8) : frac(9,16) = #answer$
      + $frac(5,14) : frac(15,28) = #answer$
      + $frac(7,18) : frac(21,54) = #answer$
      + $frac(9,16) : frac(27,48) = #answer$
      + $frac(11,22) : frac(33,44) = #answer$
      + $frac(12,27) : frac(24,81) = #answer$
      + $frac(15,35) : frac(45,105) = #answer$
      + $frac(6,25) : frac(18,75) = #answer$
      #colbreak()
      9. $frac(7,9) : frac(14,27) = #answer$
      + $frac(4,15) : frac(12,45) = #answer$
      + $frac(5,12) : frac(25,36) = #answer$
      + $frac(8,21) : frac(16,63) = #answer$
      + $frac(10,27) : frac(20,81) = #answer$
      + $frac(13,18) : frac(39,54) = #answer$
      + $frac(14,25) : frac(21,50) = #answer$
      + $frac(16,35) : frac(24,55) = #answer$
    ]
  ]),
)
