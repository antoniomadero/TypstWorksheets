#set page(paper: "a4", margin: (x: 1cm, y: 0.5cm), flipped: true)
#set text(size: 9.5pt, lang: "cs")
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

#let priklad(a, b, p1, p2, p3, vysledek) = pad(x: 5cm, table(
  columns: 1,
  align: right,
  inset: 0pt,
  stroke: (x, y) => if y == 3 or y == 10 {
    (bottom: 1pt)
  },

  [#text(size: 2em)[#a]],
  [#v(0.5em)],
  [#text(size: 2em)[· #b]],
  [#v(0.2cm)],
  [#v(0.2cm)],
  [#text(fill: red, size: 1.2em)[#p1]],
  [#v(0.2cm)],
  [#text(fill: red, size: 1.2em)[#p2]],
  [#v(0.2cm)],
  [#text(fill: red, size: 1.2em)[#p3]],
  [#v(0.2cm)],
  [#v(0.2cm)],
  [#text(fill: red, size: 1.2em)[#vysledek]],
))

#grid(
  columns: (1fr, 1fr),
  column-gutter: 1.5cm,

  variant-box(title: "Řešení – Varianta A", [
    Mezivýsledky i výsledky jsou červeně.
    #set text(size: 1.2em, tracking: 0.08em)

    #priklad("48 372", "216", "290 232", "483 720", "9 674 400", "10 448 352")
    #v(1fr)

    #priklad("275 416", "308", "2 203 328", "0", "82 624 800", "84 828 128")
  ]),
  variant-box(title: "Řešení – Varianta B", [
    Mezivýsledky i výsledky jsou červeně.
    #set text(size: 1.2em, tracking: 0.08em)

    #priklad("69 425", "307", "485 975", "0", "20 827 500", "21 313 475")
    #v(1fr)

    #priklad("538 219", "124", "2 152 876", "10 764 380", "53 821 900", "66 739 156")
  ]),
)
