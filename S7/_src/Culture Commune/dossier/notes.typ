#import "../../_Template/titres.typ" : *
#import "frontpage.typ" : frontpage
#import "../../_Template/raccourcis.typ" : *


#set table.cell(breakable: false)

#show heading: it => {it.body+"\n"}

#set text(font: "Arial",size: 12pt, lang: "fr")

#frontpage("Notes dossier")

#show outline.entry.where(level: 1): it => {
  v(12pt)
  strong(it)
}
#show heading.where(level: 2): set heading(outlined: false)
#show heading.where(level: 1): it => {text(1.3em)[#it]}
#show heading.where(level: 2): it => {text(1.3em)[#it]}
#text(1.3em)[#outline(title : "")]
\ \
#pagebreak()
#set page(numbering: "1 sur 1", number-align: center)

= Thème : Inégalités scolaires

= Recherche de situation

- "Vous apprenez qu'un collègue de l'établissement a pour habitude d'envoyer les élèves turbulents en classe de SEGPA pour le reste de l'heure en guise de punition, comment réagissez-vous ?"

- "On a appris qu'un collègue de l'établissement a pour habitude d'envoyer les élèves turbulents en classe de SEGPA pour le reste de l'heure en guise de punition"

*Situation retenue :* "Pendant l'observation d'un cours de SEGPA, un$dot$e élève de 6ème est entré$dot$e dans la salle suite à une exclusion de cours. On a demandé des explications à la professeure de SEGPA : un collègue avait pour habitude d'envoyer les élèves perturbateur$dot$ices dans la salle SEGPA en guise de punition." 

== Plus détaillée :

