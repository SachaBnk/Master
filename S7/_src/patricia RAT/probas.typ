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

= Progression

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

#pagebreak()
#exo[On lance un dé équilibré à six faces numérotées de 1 à 6. *1. Placer sur le segment ci-dessous les évenements suivants :*
#align(center)[
  Impossible                 1 chance sur 2                   Certain    \
  |------------------------------|------------------------------|
]
A : " obtenir un nombre pair"\
B : "obtenir 7"\
C : "obtenir 2"\
D : "obtenir un nombre inférieur à 10"\
E : "obtenir un nombre supérieur ou égal à 6"

*2. Calculer les probabilités de ces évenements*
]

#rq[Cet exo permet d'introduire le fait qu'une proba c'est un nombre entre 0 et 1 (et plus un nombre de chances sur un nombre)]

#activite[
Proposer une situation forçant un sixième à utiliser les probabilités en tant que nombre, plutôt que fraction.
]
$->$ Dans quel paquet ai-je le plus de chances de piocher une carte qui n'est pas une tête ? Un jeu de 32 cartes ou de 52 cartes ?

$ 20/32 >=^? 40/52 $

on peut simplifier les probas en $5/8$ et $10/13$, mais même avec ça on va préférer approximer ces probabilités à la calculette.


= Simulations

Trois outils informatiques :
- tableur
- scratch
- python

scratch : c'est galère\
python : au collège ça sert surtout au prof, pas trop aux élèves

#pagebreak()
= Étude de situations


#activite("- IREM d'Aquitaine")[\
#cadre[Enzo : "Y'a une proba de $1/3$ d'avoir une fille et un fils."\
Jade : "Y'a une proba de $1/2$ d'avoir une fille et un fils"

Tom lance plein de fois deux pièces pour être fixé

(questions)
]
]

- niveau 3e pour la stabilisation des fréquences (question 5), 4e le reste
- issues / évenements


#activite[
#grid(columns:(1fr,1fr), gutter:0.5em)[
#cadre[*Exercice 1 :* Un digicode est composé d'une lettre A, B ou C suivie d'un chiffre 1, 2 ou 3. On choisit une combinaison au hasard, quelle est la probabilité d'obtenir le bon code ?]
][
#cadre[
*Exercice 2 :* Le sac A contient 2 jetons rouges numérotés 1 et 2 et un jeton blanc numéroté 1, le sac B contient 2 jetons rouges numérotés 3 et 4 et 2 jetons noirs numérotés 1 et 2. On tire un jeton dans le sac A puis dans le sac B, quelle est la probabilité de tirer deux jetons rouges ?
]
]

- *Quelle différence ?* $->$ le 1 est plus simple
- *Proposer plusieurs méthodes de correction*
- *Quel intérêt en troisième ?*
]


#pagebreak()
#def[On appelle *probabilité* toute application $P : Omega --> [0,1]$ telle que
- $P(Omega) = 1$
- $A inter B = es => P(A union B) = P(A)+P(B)$]

#prop[
  - $P(ol(A)) = 1-P(A)$
  - $P(A union B) + P(A inter B) = P(A) + P(B)$
]

#demo[
*1.* ok

*2.*\
$ P(A union B) &= P(A union (B inter ol(A)))\
&= P(A) + P(B inter ol(A))\
&= P(A) + P(B)(1-P(A))\
&= P(A) + P(B) - P(A)P(B)\
&= P(A) + P(B) - P(A inter B) $
]