#import "../_Template/titres.typ" : *
#import "frontpage.typ" : frontpage
#import "../_Template/raccourcis.typ" : *

#import "@preview/zebraw:0.6.3": *
#show: zebraw

#show heading.where(level: 1): it => {text(1.5em, it)+v(1em)}
#show heading.where(level: 2): it => {text(1.3em, it)+v(0.5em)}

#set table.cell(breakable:false)


#set text(font: "Arial",size: 12pt, lang: "fr")


= Thanina, Liam, Sacha

== Analyse à priori

#table(columns:(0.5fr,1fr,1fr), table.header([],[*Comment procèdent les élèves*], [*Quelles difficultés*]))[
  Partie 1][
    - Observent la courbe
    - essayent de la qualifier visuellement (croissance)

  ][
    - déterminer des intervalles sur lesquels iels observent la fonction
    - remobiliser le coef directeur
  ][
  Partie 2][
  - première droite en classe entière (au tableau)
  - les autres en autonomie
  ][
  - construction précise des droites prend du temps
  - plus les points sont rapprochés, plus la construction est difficile
  ][
  Partie 3][

  ][
  - Comprendre le lien entre courbe et tangente au niveau local
  - Analyse locale / globale
  ]