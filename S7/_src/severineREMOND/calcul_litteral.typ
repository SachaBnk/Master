#import "../_Template/titres.typ" : *
#import "frontpage.typ" : frontpage
#import "../_Template/raccourcis.typ" : *

#set text(font: "Arial",size: 12pt, lang: "fr")
#import "@preview/longops:0.2.0": addition, soustraction, multiplication, division, racine

// On embrasse Jean Toromanoff
#let opp = $"opp"$

#frontpage("Calcul littéral")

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

#question[Qu'est qu'un élève de 3e est sensé savoir à la fin du collège ?]
#grid(columns:(1fr,1fr))[- Calculer la valeur d'une expression littérale
- Identifier la structure d'une expression
- Technique (distrib, id remarquables, reductions)
- Résolution d'équations
][
Mais aussi
- Produire une formule
- Démontrer une propriété générale
- Modélisation
- Fonctions
]

