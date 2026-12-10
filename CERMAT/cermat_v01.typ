#import "@preview/cetz:0.5.3"

#set page(
  paper: "a4",
  margin: (top: 18mm, bottom: 18mm, left: 16mm, right: 16mm),
  footer: context [
    #set text(size: 8.5pt, fill: luma(80))
    #line(length: 100%, stroke: 0.4pt + luma(150))
    #v(2pt)
    #grid(
      columns: (1fr, auto, 1fr),
      align(left)[Cvičný didaktický test – Matematika 9],
      align(center)[*#counter(page).display("1 / 1", both: true)*],
      align(right)[Kód testu: M9CVI26C0T01],
    )
  ],
)

#set text(font: ("Myriad Pro", "Calibri"), size: 10pt, lang: "cs")
#set par(leading: 0.65em, justify: false)

// Pomocné funkce pro styl CERMAT
#let vychozi(nazev, obsah) = {
  v(6pt)
  block(
    width: 100%,
    stroke: (top: 0.8pt + black, bottom: 0.8pt + black),
    fill: luma(245),
    inset: (x: 6pt, y: 5pt),
    [
      #text(weight: "bold", size: 9pt)[#nazev]
      #v(3pt)
      #obsah
    ],
  )
  v(4pt)
}

#let uloha(cislo, body, zadani, postup: false, poznamka: none) = {
  v(6pt)
  block(breakable: false, width: 100%)[
    #grid(
      columns: (24pt, 1fr, auto),
      gutter: 6pt,
      align(top + left)[#box(fill: luma(230), inset: (x: 5pt, y: 3pt), radius: 2pt)[*#cislo*]],
      align(top + left)[#zadani],
      align(top + right)[#text(weight: "bold", size: 9pt)[#body]],
    )
    #if poznamka != none [
      #v(2pt)
      #pad(left: 30pt)[#text(size: 8.5pt, style: "italic")[#poznamka]]
    ]
    #if postup [
      #v(3pt)
      #pad(left: 30pt)[#text(size: 8.5pt)[*V záznamovém archu* uveďte celý *postup řešení*.]]
    ]
  ]
  v(4pt)
  line(length: 100%, stroke: 0.4pt + luma(180))
}

#let ramecek = box(width: 24pt, height: 12pt, stroke: 0.7pt + black, baseline: 2pt)

// ==================== TITULNÍ HLAVIČKA ====================
#grid(
  columns: (1fr, auto),
  gutter: 12pt,
  [
    #text(size: 11pt, weight: "bold")[PŘIJÍMACÍ ZKOUŠKY – CVIČNÝ TEST] \
    #text(size: 18pt, weight: "bold")[MATEMATIKA 9] \
    #text(size: 11pt)[DIDAKTICKÝ TEST]
  ],
  box(stroke: 1pt + black, inset: 8pt, width: 65mm)[
    #text(size: 8.5pt)[Kód testu:] \
    *M9CVI26C0T01* \
    #v(4pt)
    #line(length: 100%, stroke: 0.5pt)
    #v(2pt)
    #text(size: 8pt, fill: luma(80))[Jméno a příjmení uchazeče]
    #v(10pt)
  ],
)

#v(6pt)
#box(width: 100%, fill: luma(235), stroke: 0.8pt + black, inset: 8pt)[
  #grid(
    columns: (1fr, 1fr, 1fr),
    [*Počet úloh: 16*], [*Maximální bodové hodnocení: 50 bodů*], [*Časový limit: 70 minut*],
  )
  #v(3pt)
  *Povolené pomůcky:* pouze psací a rýsovací potřeby (kalkulačka a matematicko-fyzikální tabulky nejsou povoleny).
]

#v(6pt)
#grid(
  columns: (1fr, 1fr),
  gutter: 12pt,
  [
    *1 Základní informace k zadání zkoušky*
    - Za neuvedené řešení úlohy či za nesprávné řešení úlohy jako celku *se neudělují záporné body*.
    - Didaktický test obsahuje *otevřené* a *uzavřené úlohy*. U uzavřených úloh je vždy *právě jedna* odpověď správná.
    - Poznámky si můžete dělat do testového sešitu, nebudou však předmětem hodnocení.
  ],
  [
    *2 Pokyny k řešení úloh*
    - V úlohách *1, 2, 4.1, 4.2, 6, 7, 8 a 16* uveďte pouze *výsledky*.
    - V úlohách *3, 4.3, 5* uveďte celý *postup řešení*.
    - V konstrukčních úlohách *9 a 10* rýsujte nejprve tužkou a následně vše obtáhněte propisovací tužkou.
  ],
)
#v(6pt)
#line(length: 100%, stroke: 1.2pt + black)

// ==================== ÚLOHY 1–5 ====================

#uloha("1", "1 b.", [
  Vypočtěte, kolik minut chybí do 2 hodin, uplynulo-li již $5/6$ z $1,8$ hodiny.
])

#uloha("2", "max. 3 b.", [
  Doplňte číslo do rámečku tak, aby platila rovnost:
  #v(4pt)
  *2.1* $quad 0,45 "m"^3 + #ramecek "dm"^3 = 620 "litrů"$
  #v(4pt)
  *2.2* $quad 3,5 "km" - 850 "m" = #ramecek "cm"$
])

#uloha(
  "3",
  "max. 4 b.",
  [
    Vypočtěte a výsledek uveďte v základním tvaru:
    #v(4pt)
    *3.1* $quad (2/3 - 5/6) : (-3/4) =$
    #v(6pt)
    *3.2* $quad (1 2/5 - 0,8) / (2/3 + 1/6) =$
  ],
  postup: true,
)

#uloha(
  "4",
  "max. 4 b.",
  [
    *4.1* Rozložte na součin vytknutím: $quad 12x^2y - 18x y^2 =$
    #v(4pt)
    *4.2* Upravte podle vzorce a zjednodušte: $quad (3a - 2b)^2 =$
    #v(4pt)
    *4.3* Zjednodušte výraz (výsledný mnohočlen uspořádejte):
    $quad (2n + 3)(n - 4) - (n - 2)^2 =$
  ],
  postup: true,
  poznamka: "V úloze 4.3 uveďte celý postup řešení.",
)

#uloha(
  "5",
  "max. 4 b.",
  [
    Řešte rovnice:
    #v(4pt)
    *5.1* $quad 3(x - 2) - 2(1 - x) = 5x - 8$
    #v(6pt)
    *5.2* $quad (2y - 1)/3 - (y + 3)/2 = 1$
  ],
  postup: true,
)

// ==================== ÚLOHY 6–8 ====================

#vychozi("VÝCHOZÍ TEXT K ÚLOZE 6", [
  Zahrádkář sklidil ze své zahrady celkem $240 "kg"$ jablek. První den prodal $35 %$ celé sklizně. Druhý den prodal $5/12$ zbývajících jablek. Zbytek jablek uskladnil do bedýnek po $13 "kg"$.
])

#uloha("6", "max. 3 b.", [
  Vypočtěte:
  #v(3pt)
  *6.1* kolik kilogramů jablek prodal zahrádkář první den, \
  *6.2* kolik procent z celé sklizně tvořila jablka prodaná druhý den, \
  *6.3* kolik plných bedýnek po $13 "kg"$ zahrádkář naplnil.
])

#vychozi("VÝCHOZÍ TEXT A OBRÁZEK K ÚLOZE 7", [
  #grid(
    columns: (1fr, auto),
    gutter: 10pt,
    [
      Kvádr s podstavou čtverce o straně $a = 6 "cm"$ má objem $360 "cm"^3$. Z tohoto kvádru byl odříznut menší kvádr o výšce $v_1 = 4 "cm"$ (viz obrázek).
    ],
    cetz.canvas({
      import cetz.draw: *
      // Spodní část
      line((0, 0), (3, 0), (4, 1), (4, 3.5), (1, 3.5), (0, 2.5), close: true, stroke: 0.9pt)
      line((0, 2.5), (3, 2.5), (4, 3.5), stroke: 0.9pt)
      line((3, 0), (3, 2.5), stroke: 0.9pt)
      // Odříznutá horní část (čárkovaně)
      line((0, 2.5), (0, 4.5), (3, 4.5), (4, 5.5), (4, 3.5), stroke: (dash: "dashed", paint: gray))
      line((0, 4.5), (1, 5.5), (4, 5.5), stroke: (dash: "dashed", paint: gray))
      line((3, 2.5), (3, 4.5), stroke: (dash: "dashed", paint: gray))
      content((1.5, -0.4), text(size: 8pt)[$6 "cm"$])
      content((4.7, 4.5), text(size: 8pt)[$4 "cm"$])
    }),
  )
])

#uloha("7", "max. 3 b.", [
  Vypočtěte:
  #v(3pt)
  *7.1* výšku původního velkého kvádru v centimetrech, \
  *7.2* povrch zbývajícího (spodního) kvádru v $"cm"^2$.
])

#vychozi("VÝCHOZÍ TEXT K ÚLOZE 8", [
  V kavárně stojí $3$ kávy a $4$ zákusky dohromady $395 "Kč"$. Jedna káva je o $15 "Kč"$ dražší než jeden zákusek.
])

#uloha("8", "max. 4 b.", [
  *8.1* Vyjádřete výrazem s proměnnou $z$ cenu jedné kávy, jestliže jeden zákusek stojí $z$ korun. \
  *8.2* Vypočtěte v korunách cenu jednoho zákusku. \
  *8.3* Určete poměr ceny jedné kávy k ceně jednoho zákusku v základním tvaru.
])

#pagebreak()

// ==================== ÚLOHY 9–10 (KONSTRUKCE) ====================

#vychozi("VÝCHOZÍ TEXT A OBRÁZEK K ÚLOZE 9", [
  V rovině leží body $A$, $S$ a přímka $p$, která prochází bodem $A$.
])

#uloha("9", "max. 2 b.", [
  Bod $A$ je vrchol kosočtverce $A B C D$ a bod $S$ je průsečík jeho úhlopříček. Strana $A B$ kosočtverce leží na přímce $p$.
  *Sestrojte* vrcholy $B, C, D$ kosočtverce $A B C D$ a kosočtverec *narýsujte*.

  #v(4pt)
  #align(center)[
    #cetz.canvas({
      import cetz.draw: *
      // Zadání pro rýsování
      line((-1, 0.5), (9, 2.2), stroke: 0.9pt)
      content((8.8, 1.9), [$p$])
      // Bod A na přímce p
      let ax = 1.5
      let ay = 0.5 + (1.7 / 10) * 2.5
      line((ax - 0.1, ay - 0.1), (ax + 0.1, ay + 0.1), stroke: 1pt)
      line((ax - 0.1, ay + 0.1), (ax + 0.1, ay - 0.1), stroke: 1pt)
      content((ax, ay - 0.35), [$A$])
      // Bod S mimo přímku p
      let sx = 4.2
      let sy = 2.6
      line((sx - 0.1, sy - 0.1), (sx + 0.1, sy + 0.1), stroke: 1pt)
      line((sx - 0.1, sy + 0.1), (sx + 0.1, sy - 0.1), stroke: 1pt)
      content((sx - 0.3, sy + 0.1), [$S$])
      // Prázdný prostor pro rýsování
      rect((-1.2, -0.5), (9.2, 4.8), stroke: none)
    })
  ]
])

#vychozi("VÝCHOZÍ TEXT A OBRÁZEK K ÚLOZE 10", [
  V rovině leží body $A, B$ a přímka $q$, která prochází bodem $A$.
])

#uloha("10", "max. 3 b.", [
  Úsečka $A B$ je základnou rovnoramenného trojúhelníku $A B C$. Vrchol $C$ leží na přímce $q$.
  *Sestrojte* všechna možná řešení vrcholu $C$ a příslušné trojúhelníky $A B C$ *narýsujte*.

  #v(4pt)
  #align(center)[
    #cetz.canvas({
      import cetz.draw: *
      // Přímka q
      line((0.5, 0.2), (6.5, 4.8), stroke: 0.9pt)
      content((6.3, 4.3), [$q$])
      // Bod A na q
      let ax = 2.0
      let ay = 0.2 + (4.6 / 6.0) * 1.5
      line((ax - 0.1, ay - 0.1), (ax + 0.1, ay + 0.1), stroke: 1pt)
      line((ax - 0.1, ay + 0.1), (ax + 0.1, ay - 0.1), stroke: 1pt)
      content((ax - 0.3, ay + 0.1), [$A$])
      // Bod B
      let bx = 6.2
      let by = 1.6
      line((bx - 0.1, by - 0.1), (bx + 0.1, by + 0.1), stroke: 1pt)
      line((bx - 0.1, by + 0.1), (bx + 0.1, by - 0.1), stroke: 1pt)
      content((bx + 0.25, by - 0.2), [$B$])
      rect((0, -0.2), (9, 5.0), stroke: none)
    })
  ]
])

// ==================== ÚLOHY 11–14 (UZAVŘENÉ) ====================

#vychozi("VÝCHOZÍ TEXT A OBRÁZEK K ÚLOZE 11", [
  #grid(
    columns: (1fr, auto),
    gutter: 10pt,
    [
      V rovnoramenném lichoběžníku $A B C D$ se základnami $A B$ a $C D$ platí: $|A B| = 14 "cm"$, $|C D| = 6 "cm"$ a výška lichoběžníku je $v = 3 "cm"$.
    ],
    cetz.canvas({
      import cetz.draw: *
      line((0, 0), (7, 0), (5, 2), (2, 2), close: true, stroke: 0.9pt)
      line((2, 0), (2, 2), stroke: (dash: "dashed"))
      content((-0.4, -0.3), text(size: 8pt)[$A$])
      content((7.4, -0.3), text(size: 8pt)[$B$])
      content((5.3, 2.3), text(size: 8pt)[$C$])
      content((1.7, 2.3), text(size: 8pt)[$D$])
      content((2.4, 1.0), text(size: 8pt)[$v$])
    }),
  )
])

#uloha("11", "max. 4 b.", [
  Rozhodněte o každém z následujících tvrzení (11.1–11.3), zda je pravdivé (*ANO*), či nikoli (*NE*).
  #v(4pt)
  #table(
    columns: (1fr, 36pt, 36pt),
    align: (left, center, center),
    stroke: 0.5pt + luma(160),
    [], [*ANO*], [*NE*],
    [*11.1* Obsah lichoběžníku $A B C D$ je $30 "cm"^2$.], [], [],
    [*11.2* Délka ramene $B C$ lichoběžníku je $4 "cm"$.], [], [],
    [*11.3* Obvod lichoběžníku $A B C D$ je $30 "cm"$.], [], [],
  )
])

#uloha("12", "2 b.", [
  Které z následujících čísel je největší?
  #v(3pt)
  *A)* $0,65$ #h(18pt)
  *B)* $2/3$ #h(18pt)
  *C)* $66 %$ #h(18pt)
  *D)* $7/11$ #h(18pt)
  *E)* $sqrt(0.49)$
])

#vychozi("VÝCHOZÍ OBRÁZEK K ÚLOZE 13", [
  #grid(
    columns: (1fr, auto),
    gutter: 12pt,
    [
      Přímky $p$ a $q$ jsou rovnoběžné ($p parallel q$). Přímka $r$ je protíná a svírá s přímkou $p$ úhel o velikosti $125^degree$. Přímka $s$ je kolmá na přímku $r$ ($s perp r$).
    ],
    cetz.canvas({
      import cetz.draw: *
      line((0, 2.5), (6, 2.5), stroke: 0.8pt)
      line((0, 0.5), (6, 0.5), stroke: 0.8pt)
      line((1.2, 0), (3.5, 3.2), stroke: 0.8pt)
      line((1.5, 2.8), (5.2, 0.1), stroke: 0.8pt)
      content((5.8, 2.8), text(size: 8pt)[$p$])
      content((5.8, 0.8), text(size: 8pt)[$q$])
      content((3.7, 3.1), text(size: 8pt)[$r$])
      content((5.3, 0.4), text(size: 8pt)[$s$])
      content((2.1, 2.8), text(size: 7.5pt)[$125^degree$])
      content((3.9, 0.8), text(size: 7.5pt)[$alpha$])
    }),
  )
])

#uloha("13", "2 b.", [
  Jaká je velikost úhlu $alpha$ vyznačeného na obrázku?
  #v(3pt)
  *A)* $25^degree$ #h(18pt)
  *B)* $35^degree$ #h(18pt)
  *C)* $45^degree$ #h(18pt)
  *D)* $55^degree$ #h(18pt)
  *E)* $65^degree$
])

#uloha("14", "2 b.", [
  Cena elektrokola byla nejprve snížena o $20 %$ a poté byla tato nová cena zvýšena o $20 %$. Jak se změnila výsledná cena oproti původní ceně před slevou?
  #v(3pt)
  *A)* Zůstala stejná. \
  *B)* Snížila se o $4 %$. \
  *C)* Zvýšila se o $4 %$. \
  *D)* Snížila se o $2 %$. \
  *E)* Zvýšila se o $2 %$.
])

// ==================== ÚLOHY 15–16 ====================

#uloha("15", "max. 6 b.", [
  Přiřaďte ke každé úloze (15.1–15.3) odpovídající výsledek (A–F).
  #v(4pt)
  #grid(
    columns: (1fr, 140pt),
    gutter: 12pt,
    [
      *15.1* Auto ujelo vzdálenost $150 "km"$ průměrnou rychlostí $60 "km/h"$. Kolik minut jízda trvala?
      #v(4pt)
      *15.2* Z 12 kg čerstvých hub se usuší 1,5 kg sušených hub. Kolik kilogramů čerstvých hub je potřeba na 20 kg sušených hub?
      #v(4pt)
      *15.3* Zvětšíme-li neznámé číslo o jeho čtvrtinu, dostaneme číslo 175. Které je to číslo?
    ],
    box(stroke: 0.6pt + black, inset: 6pt, width: 100%)[
      *A)* $120$ \
      *B)* $135$ \
      *C)* $140$ \
      *D)* $150$ \
      *E)* $160$ \
      *F)* $180$
    ],
  )
])

#vychozi("VÝCHOZÍ TEXT A OBRÁZEK K ÚLOZE 16", [
  #grid(
    columns: (1fr, auto),
    gutter: 10pt,
    [
      Ze shodných malých čtverců (bílých a šedých) sestavujeme obrazce podle následujícího pravidla:
      - *1. obrazec* tvoří $1$ šedý čtverec obklopený $8$ bílými čtverci (celkem $3 times 3$).
      - *2. obrazec* tvoří vnitřní čtverec $2 times 2$ ze šedých čtverců obklopený jednou řadou bílých čtverců (celkem $4 times 4$).
      - Každý další obrazec má vnitřní šedý čtverec vždy o $1$ řadu a $1$ sloupec větší, obklopený jednou řadou bílých čtverců.
    ],
    cetz.canvas({
      import cetz.draw: *
      // 1. obrazec (3x3)
      for x in range(3) {
        for y in range(3) {
          let f = if x == 1 and y == 1 { luma(170) } else { white }
          rect((x, y), (x + 1, y + 1), fill: f, stroke: 0.5pt)
        }
      }
      content((1.5, -0.7), text(size: 7.5pt)[1. obrazec])

      // 2. obrazec (4x4)
      for x in range(4) {
        for y in range(4) {
          let f = if (x == 1 or x == 2) and (y == 1 or y == 2) { luma(170) } else { white }
          rect((x + 4.5, y), (x + 5.5, y + 1), fill: f, stroke: 0.5pt)
        }
      }
      content((6.5, -0.7), text(size: 7.5pt)[2. obrazec])
    }),
  )
])

#uloha("16", "max. 4 b.", [
  Určete:
  #v(3pt)
  *16.1* kolik bílých čtverců tvoří *5. obrazec*, \
  *16.2* kolik šedých čtverců tvoří *12. obrazec*, \
  *16.3* kolik celkem čtverců (bílých i šedých dohromady) tvoří obrazec, v němž je přesně $44$ bílých čtverců.
])

#v(8pt)
#align(center)[*ZKONTROLUJTE, ZDA JSTE UVEDL/A VŠECHNY ODPOVĚDI.*]

// ==================== KLÍČ SPRÁVNÝCH ŘEŠENÍ ====================
#pagebreak()

#text(size: 14pt, weight: "bold")[KLÍČ SPRÁVNÝCH ŘEŠENÍ – M9CVI26C0T01]
#v(6pt)

#table(
  columns: (48pt, 1fr, 65pt),
  align: (center, left, right),
  stroke: 0.5pt + black,
  fill: (x, y) => if y == 0 { luma(220) } else { white },
  [*Úloha*], [*Správné řešení*], [*Body*],
  [*1*], [$30 "minut"$ ($5/6 "z" 108 "min" = 90 "min"$; $120 - 90 = 30 "min"$)], [*1 b.*],
  [*2.1*], [$170$], [1 b.],
  [*2.2*], [$265\,000$], [2 b.],
  [*3.1*], [$2/9$ a správný postup řešení], [max. 2 b.],
  [*3.2*], [$18/25$ (nebo $0,72$) a správný postup řešení], [max. 2 b.],
  [*4.1*], [$6x y(2x - 3y)$], [1 b.],
  [*4.2*], [$9a^2 - 12a b + 4b^2$], [1 b.],
  [*4.3*], [$n^2 - n - 16$ a správný postup řešení], [max. 2 b.],
  [*5.1*], [Rovnice má nekonečně mnoho řešení ($0 = 0$) a správný postup řešení], [max. 2 b.],
  [*5.2*], [$y = 17$ a správný postup řešení], [max. 2 b.],
  [*6.1*], [$84 "kg"$], [1 b.],
  [*6.2*], [$325/12 %$ (neboli $27,083... %$)], [1 b.],

  [*6.3*], [$7 "bedýnek"$ (zbývá $91 "kg"$, $91 : 13 = 7$)], [1 b.],
  [*7.1*], [$10 "cm"$ ($360 : 36 = 10$)], [1 b.],
  [*7.2*], [$216 "cm"^2$ ($2 times 36 + 4 times 6 times 6 = 72 + 144$)], [2 b.],
  [*8.1*], [$z + 15$], [1 b.],
  [*8.2*], [$50 "Kč"$ ($z = 50 "Kč"$, káva $65 "Kč"$)], [2 b.],

  [*8.3*], [$13 : 10$ (při ceně $65 "Kč"$ a $50 "Kč"$)], [1 b.],
  [*9*],
  [Přesná konstrukce: $C$ je souměrný k $A$ dle $S$; osa úsečky $A C$ protne přímku $p$ v bodě $B$; $D$ je souměrný k $B$ dle $S$.],
  [max. 2 b.],

  [*10*],
  [Přesná konstrukce: osa úsečky $A B$ protne přímku $q$ v bodě $C_1$. Protože bod $A$ leží na přímce $q$, je to jediné přípustné řešení různé od $A$.],
  [max. 3 b.],

  [*11*], [*11.1* ANO ($30 "cm"^2$), *11.2* NE ($5 "cm"$), *11.3* ANO ($14+6+5+5 = 30 "cm"$)], [max. 4 b.],
  [*12*], [*E* ($sqrt(0.49) = 0.70$)], [2 b.],
  [*13*],
  [*B* ($35^degree$; vedlejší úhel ke $125^degree$ je $55^degree$, v pravoúhlém trojúhelníku $90^degree - 55^degree = 35^degree$)],
  [2 b.],

  [*14*], [*B* ($0,8 times 1,2 = 0,96 arrow$ snížení o $4 %$)], [2 b.],
  [*15*], [*15.1* D ($150 "min"$), *15.2* E ($160 "kg"$), *15.3* C ($140$)], [max. 6 b.],
  [*16*],
  [*16.1* $24$ bílých čtverců ($7^2 - 5^2$), *16.2* $144$ šedých čtverců ($12^2$), *16.3* $144$ čtverců celkem ($10^2$ šedých + $44$ bílých $= 12^2$)],
  [max. 4 b.],

  [*CELKEM*], [], [*50 bodů*],
)
