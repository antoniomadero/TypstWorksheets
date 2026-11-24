#set page(paper: "a4", margin: (x: 1cm, y: 0.5cm), flipped: true)
#set text(size: 9.5pt, lang: "cs")
#set enum(numbering: "a)", spacing: 1.3cm)

#let max-body = 20

#let jednicka-od = calc.round(max-body * 0.91)
#let dvojka-od = calc.round(max-body * 0.75)
#let trojka-od = calc.round(max-body * 0.4)
#let ctyrka-od = calc.round(max-body * 0.25)

#let cviceni(priklady) = grid(
  columns: (1fr, 1fr),
  column-gutter: 5mm,
  row-gutter: 3em,
  ..priklady
    .enumerate()
    .map(((index, priklad)) => [
      #text(size: 14pt)[#numbering("a)", index + 1) #h(0.5em) #priklad #h(0.8em)]
    ]),
)

#let varianta(title, neprav, smiseny) = {
  block(
    width: 100%,
    inset: 10pt,
    radius: 5pt,
    fill: rgb("#e2e2e2"),
  )[
    *Jméno a příjmení:  #h(3fr) Body: #h(1fr) Známka: #h(1fr) *

    #align(center)[
      #text(weight: "bold", size: 12pt)[Písemná práce – #title]
    ]
  ]

  v(1em)
  [
    *1. Převeď nepravé zlomky na smíšená čísla (10 bodů)*
    #cviceni(neprav)
  ]

  v(1em)
  [
    *2. Převeď smíšená čísla na nepravé zlomky (10 bodů)*
    #cviceni(smiseny)
  ]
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
  varianta(
    "Varianta A",
    (
      $17/5 =$,
      $23/4 =$,
      $19/6 =$,
      $29/8 =$,
      $31/7 =$,
      $26/9 =$,
      $37/10 =$,
      $41/6 =$,
      $35/12 =$,
      $47/8 =$,
    ),
    (
      $2 3/5 =$,
      $4 1/3 =$,
      $3 5/8 =$,
      $5 2/7 =$,
      $6 4/9 =$,
      $2 7/10 =$,
      $7 3/4 =$,
      $3 5/12 =$,
      $8 5/6 =$,
      $4 7/11 =$,
    ),
  ),
  varianta(
    "Varianta B",
    (
      $20/3 =$,
      $25/6 =$,
      $34/5 =$,
      $37/8 =$,
      $43/9 =$,
      $29/4 =$,
      $53/10 =$,
      $47/6 =$,
      $31/12 =$,
      $59/8 =$,
    ),
    (
      $3 2/7 =$,
      $5 1/4 =$,
      $4 3/8 =$,
      $6 2/5 =$,
      $7 5/9 =$,
      $3 7/10 =$,
      $8 1/6 =$,
      $2 7/12 =$,
      $5 4/11 =$,
      $9 3/8 =$,
    ),
  ),
)
