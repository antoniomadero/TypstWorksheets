#import "@preview/touying:0.8.0": *
#import themes.metropolis: *

#show: metropolis-theme.with(
  aspect-ratio: "16-9",
  config-info(
    title: [Slovní úlohy se zlomky],
    subtitle: [7. ročník ZŠ],
    author: [Matematika],
  ),
  config-colors(
    primary: rgb("#1d3557"),
    primary-light: rgb("#a8dadc"),
    secondary: rgb("#457b9d"),
    neutral-lightest: rgb("#f8f9fa"),
    neutral-dark: rgb("#1d3557"),
    neutral-darkest: rgb("#1d3557"),
  ),
)
#set text(size: 2em)
#title-slide()

== 1. Pizzy – sčítání zlomků

Na párty byla objednaná jedna pizza.\
Jakub snědl $1/4$ pizzy, Anna snědla $1/3$ pizzy.

*Otázka:* Jakou část pizzy snědli celkem?

#pause

#block(fill: rgb("#edf6f9"), inset: 12pt, radius: 6pt)[
  Kolik je $1/4 + 1/3$?
]


== 1. Pizzy – řešení

*Příklad:* $1/4 + 1/3$

#pause

Společný jmenovatel je $12$:

$1/4 = 3/12$, $quad 1/3 = 4/12$

#pause

$1/4 + 1/3 = 3/12 + 4/12 = 7/12$

#pause

*Odpověď:* Jakub a Anna snědli celkem $7/12$ pizzy.


== 2. Cukety – krácení zlomků

Zahradník sklidil 18 kg cuket. Do krabic rozdělil $12"kg"$.

*Otázka:* Jakou část sklizně rozdělil do krabic? Výsledek zkrať na základní tvar.

#pause

#block(fill: rgb("#edf6f9"), inset: 12pt, radius: 6pt)[
  Zapiš část jako zlomek a zkrať ho.
]


== 2. Cukety – řešení

Část sklizně:

$12/18$

#pause

Čitatele i jmenovatele vydělíme největším společným dělitelem, tedy $6$:

$12/18 = (12 : 6)/(18 : 6) = 2/3$

#pause

*Odpověď:* Zahradník rozdělil do krabic $2/3$ sklizně.


== 3. Čokoláda – odčítání zlomků

Jana měla čokoládu rozdělenou na 8 stejných dílů.\
Sama snědla $1/8$, bratrovi dala $3/8$.

*Otázka:* Jaká část čokolády zbyla?

#pause

#block(fill: rgb("#edf6f9"), inset: 12pt, radius: 6pt)[
  $1 - 1/8 - 3/8$
]


== 3. Čokoláda – řešení

Nejdříve odečteme obě části:

$1/8 + 3/8 = 4/8$

#pause

Celou čokoládu zapíšeme jako $1 = 8/8$:

$8/8 - 4/8 = 4/8$

#pause

Zlomek zkrátíme:

$4/8 = 1/2$

#pause

*Odpověď:* Zbyla $1/2$ čokolády.


== 4. Ovocná šťáva – násobení zlomků

V džbánu je $3/4$ litru šťávy.\
Eva vypije $2/3$ z tohoto množství.

*Otázka:* Kolik litrů šťávy Eva vypila?

#pause

#block(fill: rgb("#edf6f9"), inset: 12pt, radius: 6pt)[
  $2/3 dot 3/4$
]


== 4. Ovocná šťáva – řešení

Zlomek násobíme zlomkem:

$2/3 dot 3/4 = (2 dot 3)/(3 dot 4) = 6/12$

#pause

Před násobením bylo možné krátit „do kříže“:

$2/3 dot 3/4 = 2/4 = 1/2$

#pause

*Odpověď:* Eva vypila $1/2$ litru šťávy.


== 5. Zahrada – více operací

Na záhonku patří $2/5$ celé zahrady rajčatům.\
Zbylá část zahrady se rozdělí na ovocné stromy a květiny.\
$3/4$ zbytku patří stromům.

*Otázka:* Jaká část celé zahrady patří ovocným stromům?

#pause

#block(fill: rgb("#edf6f9"), inset: 12pt, radius: 6pt)[
  Nejprve urči zbytek, potom násob.
]


== 5. Zahrada – řešení

Zbytek po rajčatech:

$1 - 2/5 = 5/5 - 2/5 = 3/5$

#pause

Ovocné stromy tvoří $3/4$ z tohoto zbytku:

$3/4 dot 3/5 = 9/20$

#pause

Zlomek $9/20$ již nelze kratším číslem zkrátit.

#pause

*Odpověď:* Ovocným stromům patří $9/20$ celé zahrady.
