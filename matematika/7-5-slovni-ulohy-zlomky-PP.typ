#set page(paper: "a4", margin: (x: 1cm, y: 0.5cm), flipped: true)
#set text(size: 9.5pt, lang: "cs")
#set enum(numbering: "a)", spacing: 0.45cm)

#let max-body = 16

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
    Slovní úlohy řešte výpočtem. Zapište postup i odpověď. Výsledky zkraťte na základní tvar. Každá úloha je za 4 body.
    #set text(size: 10pt)

    + Knihovna dostala 360 knih. $2/5$ z nich jsou encyklopedie a $1/3$ jsou pohádky. Kolik knih tvoří tyto dvě skupiny dohromady?
      #v(1.7cm)
      *Odpověď:* #line(length: 75%, stroke: 0.5pt + gray)

    + Z plné nádrže se ráno spotřebovalo $2/7$ vody a odpoledne $1/3$ původního množství. Jaká část vody v nádrži zůstala?
      #v(1.7cm)
      *Odpověď:* #line(length: 75%, stroke: 0.5pt + gray)

    + Turisté ušli nejprve $3/8$ trasy. Potom ušli ještě $2/5$ zbytku. Jakou část celé trasy ušli ve druhém úseku?
      #v(1.7cm)
      *Odpověď:* #line(length: 75%, stroke: 0.5pt + gray)

    + Z 10 kg čerstvého ovoce zůstane po usušení $3/10$ původní hmotnosti. Usušené ovoce se rozdělí do 6 stejných sáčků. Kolik kilogramů ovoce bude v jednom sáčku?
      #v(1.7cm)
      *Odpověď:* #line(length: 75%, stroke: 0.5pt + gray)
  ]),

  variant-box(title: "Písemná práce – Varianta B", [
    Slovní úlohy řešte výpočtem. Zapište postup i odpověď. Výsledky zkraťte na základní tvar. Každá úloha je za 4 body.
    #set text(size: 10pt)

    + Škola objednala 420 sešitů. $2/7$ z nich jsou sešity na angličtinu a $1/5$ na matematiku. Kolik sešitů tvoří tyto dvě skupiny dohromady?
      #v(1.7cm)
      *Odpověď:* #line(length: 75%, stroke: 0.5pt + gray)

    + Z plného džbánu se dopoledne vypilo $3/10$ nápoje a odpoledne $1/4$ původního množství. Jaká část nápoje ve džbánu zůstala?
      #v(1.7cm)
      *Odpověď:* #line(length: 75%, stroke: 0.5pt + gray)

    + Cyklisté ujeli nejprve $5/12$ trasy. Ve druhém úseku ujeli $4/7$ zbývající části. Jakou část celé trasy ujeli ve druhém úseku?
      #v(1.7cm)
      *Odpověď:* #line(length: 75%, stroke: 0.5pt + gray)

    + Z 15 kg čerstvých bobulí zůstane po usušení $2/5$ původní hmotnosti. Usušené bobule se rozdělí do 8 stejných balíčků. Kolik kilogramů bobulí bude v jednom balíčku?
      #v(1.7cm)
      *Odpověď:* #line(length: 75%, stroke: 0.5pt + gray)
  ]),
)
