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

    + Truhlář měl prkno dlouhé $4 1/4$ m. Odřízl z něj kus dlouhý $1 5/6$ m na polici. Jak dlouhý kus prkna mu zbyl?
      #v(1.7cm)
      *Odpověď:* #line(length: 75%, stroke: 0.5pt + gray)

    + V kanystru je $6 3/4$ litru sirupu. Kolik lahví o objemu $3/8$ litru z něj můžeme naplnit?
      #v(1.7cm)
      *Odpověď:* #line(length: 75%, stroke: 0.5pt + gray)

    + Kniha má 180 stran. Eva přečetla první týden $2/9$ celé knihy a druhý týden $3/7$ *ze zbytku* stran. Kolik stran jí ještě zbývá přečíst?
      #v(1.7cm)
      *Odpověď:* #line(length: 75%, stroke: 0.5pt + gray)

    + Babička smíchala $2 1/3$ kg sušených hrušek a $2 1/6$ kg sušených švestek. Celou směs rozdělila do sáčků po $3/8$ kg. Kolik sáčků naplnila?
      #v(1.7cm)
      *Odpověď:* #line(length: 75%, stroke: 0.5pt + gray)
  ]),

  variant-box(title: "Písemná práce – Varianta B", [
    Slovní úlohy řešte výpočtem. Zapište postup i odpověď. Výsledky zkraťte na základní tvar. Každá úloha je za 4 body.
    #set text(size: 10pt)

    + Švadlena měla kus stuhy dlouhý $5 1/3$ m. Odstřihla z něj $2 3/4$ m na ozdobu. Jak dlouhý kus stuhy jí zbyl?
      #v(1.7cm)
      *Odpověď:* #line(length: 75%, stroke: 0.5pt + gray)

    + V obchodě mají bochník sýra o hmotnosti $7 1/2$ kg. Kolik stejných balíčků po $3/10$ kg z něj mohou nakrájet?
      #v(1.7cm)
      *Odpověď:* #line(length: 75%, stroke: 0.5pt + gray)

    + V nádrži auta bylo 60 litrů benzínu. Na první cestu řidič spotřeboval $1/4$ celého množství a na druhou cestu $2/5$ *ze zbytku*. Kolik litrů benzínu v nádrži zůstalo?
      #v(1.7cm)
      *Odpověď:* #line(length: 75%, stroke: 0.5pt + gray)

    + Prodavačka smíchala $2 3/4$ kg lískových ořechů a $2 1/2$ kg mandlí. Celou směs rozdělila do sáčků po $3/8$ kg. Kolik sáčků naplnila?
      #v(1.7cm)
      *Odpověď:* #line(length: 75%, stroke: 0.5pt + gray)
  ]),
)
