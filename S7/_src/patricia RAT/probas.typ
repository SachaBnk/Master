#import "../_Template/titres.typ" : *
#import "frontpage.typ" : frontpage
#import "../_Template/raccourcis.typ" : *
#import "../_Template/probabilitree.typ" : *

#set text(font: "Arial",size: 12pt, lang: "fr")
#import "@preview/longops:0.2.0": addition, soustraction, multiplication, division, racine

#frontpage("Probabilités")

#show outline.entry.where(level: 1): it => {
  v(12pt)
  strong(it)
}
// #show heading.where(level: 2): set heading(outlined: false)
#show heading.where(level: 1): it => {text(1.5em, it)+v(1em)}
#show heading.where(level: 2): it => {text(1.3em, it)+v(0.5em)}
#text(1.3em)[#outline(title : "")]
\ \
#pagebreak()
#set page(numbering: "1 sur 1", number-align: center)


patricia.rat\@ac-orleans.fr

#question[C'est quoi la différence entre le hasard et l'aléatoire ?]

#grid(columns:(1fr,1fr), gutter:1em)[Le hasard c'est des évenements dans la vrai vie (par exemple ce soir je vais peut etre croiser un sanglier sur la route on sait pas)][
Une expérience aléatoire c'est quelque chose dont on connait l'ensemble des résultats possibles.
]

#ex[Piocher dans un sac c'est une expérience aléatoire si je connais la composition du sac, mais c'est du hasard sinon.]

= I. Progression

*CM1 :* 
- Identifie les expériences aléatoires et les issues
- Noter sur une échelle

*CM2 :*
- Identifier les issues qui composent un évenement
- Indépendance
- $a$ "chances" sur $b$
- tableau (si j'ai deux épreuves) et arbre des possibles

*6e :*
- les probas deviennent des nombres (on ne dit plus "une chance sur deux", on dit "une proba de $1/2$")
- simulation / échantillonage

*5e :*
- hasard
- répétition d'expériences

*4e :*
- Vocabulaire ensembliste
- fluctuation d'échantillonage

#pagebreak()
*3e :*
- $P(A union B) + P(A inter B) = P(A) + P(B)$
- stabilisation des fréquences
- arbre de dénombrement (et plus arbre des possibles)

*Seconde :*
- Probas conditionnelles 
- arbre de probabilités (et pas avant)

*Première :*
- Probas totales
- Variables aléatoires

#rq[
#grid(columns:(1fr,1fr), gutter:1em)[
Dans un arbre de possibilités, on observe les issues de l'expérience aléatoire

#proba-tree-short[
  - •
    + 
    - $P_1$
      + 
      - 1
      +
      - 2
      +
      - 3
    +
    - $P_2$
      + 
      - 1
      +
      - 2
      +
      - 3
    +
    - $G_1$
      + 
      - 1
      +
      - 2
      +
      - 3
    +
    - $G_2$
      + 
      - 1
      +
      - 2
      +
      - 3
]



][
Dans un arbre de dénombrement on compte les issues des évenements de l'experience aléatoire (rappel : un évenement c'est un sous-ensemble de l'univers)

#proba-tree-short[
  - •
    + 2
    - P
      + 
      - 1 
      +
      - 2
      +
      - 3
    + 2
    - G
      + 
      - 1
      +
      - 2
      +
      - 3
]

Par ex on a $2 times 1$ issues qui composent l'évènement $(P, 1)$\
($(P_1, 1)$ et $(P_2, 1)$)
]
]


