#import "@preview/touying:0.8.0": *
#import themes.metropolis: *

#show: metropolis-theme.with(
  aspect-ratio: "16-9",
  config-info(
    title: [Slovní úlohy se zlomky],
    subtitle: [Sčítání, odčítání, násobení a krácení],
    author: [Matematika · 7. ročník],
  ),
)

#set text(size: 32pt, lang: "cs")

#title-slide()

== Co si dnes zopakujeme

- *Sčítání a odčítání:* převedeme na *společný jmenovatel*.
- *Násobení:* čitatel $dot$ čitatel, jmenovatel $dot$ jmenovatel.
- *Krácení:* zjednodušujeme *před* násobením i *na konci*.
- *Pozor:* rozlišuj *část celku* ($1/3$ z něčeho) a *konkrétní množství* ($1/3$ kg).

= Úloha 1: Závod na kole

== Zadání · Úloha 1

Petr jel na kole dva dny.

První den ujel $1/4$ celé trasy a druhý den $5/12$ trasy.

*Jakou část trasy ujel za oba dny dohromady?*
Výsledek zkrať na základní tvar.

== Řešení · Úloha 1

Zápis: 1. den $= 1/4$ trasy, 2. den $= 5/12$ trasy

#pause

Společný jmenovatel je $12$:

$ 1/4 + 5/12 = 3/12 + 5/12 = 8/12 $

#pause

Krátíme číslem $4$: $8/12 = 2/3$

#pause

*Odpověď:* Za oba dny ujel $2/3$ celé trasy.

= Úloha 2: Džus ve džbánu

== Zadání · Úloha 2

Ve džbánu bylo $5/6$ litru pomerančového džusu.

Jana vypila $1/3$ litru.

*Kolik litrů džusu ve džbánu zbylo?*
Výsledek zkrať na základní tvar.

== Řešení · Úloha 2

Zápis: bylo $5/6$ l, vypila $1/3$ l

#pause

Odčítáme se společným jmenovatelem $6$:

$ 5/6 - 1/3 = 5/6 - 2/6 = 3/6 $

#pause

Krátíme číslem $3$: $3/6 = 1/2$

#pause

*Odpověď:* Ve džbánu zbylo $1/2$ litru džusu.

= Úloha 3: Záhon na zahradě

== Zadání · Úloha 3

Obdélníkový záhon má délku $9/4$ m a šířku $8/5$ m.

*Jaký je jeho obsah v $"m"^2$?*

== Řešení · Úloha 3

Obsah obdélníku: $S = a dot b = 9/4 dot 8/5$

#pause

Krátíme křížem ($4$ a $8$ číslem $4$):

$ 9/4 dot 8/5 = 9/1 dot 2/5 = 18/5 $

#pause

Převedeme na smíšené číslo: $18/5 = 3 3/5$

#pause

*Odpověď:* Obsah záhonu je $18/5$ $"m"^2$ (tj. $3 3/5$ $"m"^2$).

= Úloha 4: Kapesné

== Zadání · Úloha 4

Tomáš dostal kapesné $600$ Kč.

Za $2/5$ kapesného si koupil knihu a za $1/4$ kapesného lístek do kina.

*Kolik korun mu zbylo?*

== Řešení · Úloha 4

Kolik utratil dohromady (část z celku)?

$ 2/5 + 1/4 = 8/20 + 5/20 = 13/20 $

#pause

Jaká část mu zbyla? $1 - 13/20 = 7/20$

#pause

Výpočet v korunách: $7/20 dot 600 = 7 dot 30 = 210$

#pause

*Odpověď:* Tomášovi zbylo $210$ Kč.

= Úloha 5: Pečení koláčů

== Zadání · Úloha 5

Maminka má $3/4$ kg mouky.

Na první koláč spotřebovala $1/3$ *ze svého množství mouky*, na druhý koláč $1/6$ *kg mouky*.

*Kolik kilogramů mouky jí zbylo?*

== Řešení · Úloha 5

1. koláč ($1/3$ *z* $3/4$ kg): $1/3 dot 3/4 = 1/4$ kg

#pause

Celkem spotřebovala: $1/4 + 1/6 = 3/12 + 2/12 = 5/12$ kg

#pause

Zbylo: $3/4 - 5/12 = 9/12 - 5/12 = 4/12 = 1/3$ kg

#pause

*Odpověď:* Mamince zbylo $1/3$ kg mouky.

== Shrnutí · Na co si dát pozor

- Při sčítání a odčítání vždy hledej *společný jmenovatel*.
- Při násobení *nikdy* nehledej společný jmenovatel — krať křížem!
- Výsledek vždy *zkrať* na základní tvar.
- Rozlišuj *$1/3$ z celku* (násobení) a *$1/3$ kg* (odčítání).
