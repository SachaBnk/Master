#import "../_Template/titres.typ" : *
#import "frontpage.typ" : frontpage
#import "../_Template/raccourcis.typ" : *

#set text(font: "Arial",size: 12pt, lang: "fr")
#import "@preview/longops:0.2.0": addition, soustraction, multiplication, division, racine

// On embrasse Jean Toromanoff
#let opp = $"opp"$

#frontpage("Triangles")

#show outline.entry.where(level: 1): it => {
  v(12pt)
  strong(it)
}
#show heading.where(level: 3): set heading(outlined: false)
#show heading.where(level: 1): it => {text(1.5em, it)+v(1em)}
#show heading.where(level: 2): it => {text(1.3em, it)+v(0.5em)}
#text(1.3em)[#outline(title : "")]
\ \
#pagebreak()
#set page(numbering: "1 sur 1", number-align: center)

= Triangles égaux

#ex("d'activité d'intro")[
*Objectif :* Mettre en évidence les conditions nécessaires et suffisantes pour obtenir des triangles égaux, c'est-à-dire superposables.

*Matériel :*
- Matériel de géométrie
- Papier calque

*Déroulement de la séance :*\
Introduction avec la description de ce qui est mesurable dans un triangle : 6 mesures possibles

*Question 1 :* « Sur ces 6 mesures, combien sont suffisantes pour construire des triangles tous identiques ? »

*Question 2 :* "Quelles sont les 3 mesures nécessaires qui permettent de construire des triangles tous identiques ?"

$->$ Le papier calque permet de comparer avec son voisin
]

#pagebreak()
#exo[Soit $D A C$ un triangle isocèle en $D$ avec $A C < A D$, et soit $B in [C D]$ tel que $A B =  A C$. On porte $E$ sur la demi-droite $[D A)$, au delà de $A$, tel que $A E = D B$. *Montrer que le triangle $C D E$ est isocèle en $C$.*]

#correction[
*On veut mq $hat(E A C) = hat(D B A)$ :*

#indent[
#grid(columns:(2fr, 1fr))[On note $x$ l'angle $hat(E A C)$,
$hat(D A C) = 180°-x$,\ 
or le triangle $A D C$ est isocèle en $D$,\ 
donc $hat(A C D) = 180°-x$

Par construction $A B = A C$ : $A B C$ isocèle en $A$,\
Donc $hat(A B C) = hat(B C A) = 180°-x$

Les points $D, B$ et $C$ sont alignés,\
Donc $hat(D B A) = 180° - hat(A B C) = 180° - (180° - x) = x$,\
Donc $hat(E A C) = hat( D B A)$][#align(horizon+center)[
  #align(horizon+center)[#image("assets/ex_isocele1.png", width: 150%)]
]]
]

$hat(E A C) = hat(D B A)$, $A E = D B$ et $A B = A C$ donc les triangles $A C E$ et $D C A$ sont égaux

Donc $hat(B D A) = hat(A E C)$,\
Or $hat(B D A) = hat(C D E)$ et $hat(A E C) = hat(D E C)$,\
Donc $hat(E D C) = hat( D E C)$

Donc $E C D$ est isocèle en $C$
]

#rq[\- points à améliorer pour cet enoncé][
- Manque d'un dessin dans l'ennoncé
- Symbole "$in$"
]

#pagebreak()
= Droites remarquables

== Médiatrices
#def[La *médiatrice* d'un segment est la droite perpendiculaire à ce segment passant par son milieu.]

#prop[
$d$ est la médiatrice de $[A B] ssi$ $d$ est l'ensemble des points à égale distance de $A$ et $B$.
]

#demo[
#grid(columns:(1fr,1fr), gutter: 1em)[
$redimp$ Pythagore ou égalité de triangles ou symétrie axiale\
(la symétrie axiale est au programme de 6e)

*Donc tout point de la médiatrice de $[A B]$ appartient à l'ensemble des points à égale distance de $A$ et $B$*

#v(0em)

#align(horizon+center)[#image("assets/droite_de_morts.png", width: 100%)]


][
$redimprev$ Soit $M$ un point du plan tq\ $A M = B M$, et $I$ le milieu de $[A B]$.

$A M = B M$, $A I = B I$ et $M I$ est un sommet commun donc les triangles $A I M$ et $B I M$ sont égaux

En particuler $hat(A I M) = hat(B I M)$\
or $A, I$ et $B$ sont alignés\
donc $hat(A I M) + hat(B I M) = 180°$\
donc $hat(A I M) = 90°$

$M$ appartient à la médiatrice de $[A B]$\

*Donc tout point à égale distance de $A$ et $B$ appartient à la médiatrice de $[A B]$*
]

#align(center)[
Donc, par double inclusion, la médiatrice de $[A B]$ est exactement l'ensemble des points à égale distance de $A$ et $B$
]
]

#pagebreak()
#proposition("(définition)")[Soit $A B C$ un triangle (non plat). Les médiatrices des côtés sont concourantes en un point. Ce point est le centre d'un cercle passant par $1, B$ et $C$.

Ce cercle est appelé *cercle circonscrit*.]

#demo[
#align(horizon+center)[#image("assets/cercle_circonscrit.png", width: 50%)]

Soit $O$ le point d'intersection des médiatrices de $[A B]$ et $[B C]$\
(le triangle est non plat, les médiatrices sont donc sécantes donc le point $O$ existe)

*Les médiatrices sont concourantes :*
#indent[Dp la propriété précédente, $O A = O B$ et $O B = O C$\
Donc par transitivité, $O A = O C$\
Donc $O$ appartient à la médiatrice de $[A C]$ d'après le sens réciproque de la propriété précédente.\
Donc les trois médiatrices sont concourantes]

*$A, B$ et $C$ sont sur le même cercle :*
#indent[
On a prouvé que $O A = O B = O C$\
Donc le cercle de centre $O$ et de rayon $O A$ passe par $A, B$ et $C$.
]
]


== Hauteurs

#def[Une *hauteur* d'un triangle est une droite passant par un sommet et perpendiculaire à la droite qui porte le côté opposé.]

<hauteur>
#attention[On pourrait raccourcir ça en "droite perpendiculaire à un segment" mais ça sous-entend quand même qu'on parle de deux droites. (donc on va pas le faire)]

#prop("(définition)")[
Les trois hauteurs d'un triangle non-plat sont concourantes en un point appelé *orthocentre*
]

#demo[
#grid(columns:(3fr, 1fr,5fr))[#align(horizon+center)[#image("assets/hauteurs_1.png", width: 100%)]][#align(horizon)[*$-->$*]][#align(horizon+center)[#image("assets/hauteurs_2.png", width: 100%)]]

Soient $d_A$ la droite parallèle à $(B C)$ passant par $A$, $d_B$ la droite parallèle à $(A C)$ passant par $B$ et $d_C$ la droite parallèle à $(A B)$ passant par $C$.
On note $A'$ l'intersection de $d_B$ et $d_C$, $B'$ l'intersection de $d_A$ et $d_C$ et $C'$ l'intersection de $d_A$ et $d_B$. Enfin, $Delta_A$ et $Delta_B$ sont les hauteurs de $A B C$ passant respectivement par $A$ et $B$, et se croisent en $H$.

#rq[$C'$ existe car si $d_A$ et $d_B$ étaient parallèles, alors $(C A)$ et $(C B)$ le seraient aussi or $A B C$ est supposé non-plat, c'est donc impossible (pareil pour $A'$, $B'$ et $H$)]

*$redstar$ $A, B$ et $C$ sont les milieux respectifs de $[B'C'], [A'C']$ et $[A' B']$ :*
#indent[
  $B'C B A$ est un parallélogramme : $B'C = A B$\
  $A C A' B$ est un parallélogramme : $C A' = A B$\
  Donc $B' C = C A'$

  D'autre part $A', C$ et $B'$ sont alignés par construction de $d_C$

  Donc $C$ est le milieu de $[A' B']$

  (Pareil pour $A$ et $B$)
]

*$redstar2$ $Delta_A perp d_A$ et $Delta_B perp d_B$ :*
#indent[
  Par définition de la hauteur, $Delta_A perp (B C)$\
  Or $(B C)\/\/d_A$\
  Donc $Delta_A perp d_A$

  (pareil pour $B$)
]

*$redstar et redstar2$ : $Delta_A$ est la médiatrice de $[B'C']$ et $Delta_B$ est la médiatrice de $[A'C']$.*


On a prouvé dans la prop précédente que les médiatrices d'un triangle sont concourantes. La médiatrice $d$ de $[A'B']$ passe donc par $H$.

#align(horizon+center)[#align(horizon+center)[#image("assets/hauteurs_3.png", width: 65%)]]



*$d$ est la hauteur de $A B C$ passant par $C$ :*
#indent[
  - $d$ coupe $[A'B']$ en son milieu, c'est-à-dire passe par $C$ (vu dans $redstar$)
  - $d$ est perpendiculaire à $(A'B')$ par def de la médiatrice\
    Or $(A'B')\/\/(A B)$ par construction\
    Donc $d$ est perpendiculaire à $(A B)$
  Donc $d$ est bien la hauteur de $A B C$ passant par $C$
]

*Donc les trois hauteurs de $A B C$ sont concourantes *

]


#activite[exo 1 du TD hauteurs]

*1.*
#grid(columns:(1fr,1fr), gutter: 1em)[
*réussites*
- premier triangle réussi
- connait la définition de la hauteur
- construction soignée
- codage
][
*erreurs*
- incompréhension de l'implicite dans "droite perpendiculaire à un segment"\
  (#lien(<hauteur>)[voir remarque])

- situation des triangles avec un angle obtus (pour lesquelles deux hauteurs se trouvent à l'extérieur du triangle)
]

*2. distracteurs :*

réponse 1 : $(B H)$
#indent[
$->$ c'est pas la bonne hauteur
]

réponse 2 : $(C H)$\
#indent[$->$ la droite $(C H)$ n'est pas tracée sur le graphique, ce qui remet en question son existence auprès des élèves]

réponse 3 : $(A C)$
#indent[$->$ hauteur issue de $C$ mais pas dans le bon triangle]

#pagebreak()
#exo("- Source RALLYE MATHS TRANSALPIN")[
On considère le triangle $A B C$, tel que $B C = 24m$ et $A C = 18m$. On place $E$ sur $[B C]$ et $F$ sur $[A C]$.\
*À quelle distance de $C$ doit-on placer les points $E$ et $F$ pour que les triangles $A B E, A E F$ et $F E C$ aient la même aire ?*

]

#correction[

On place $E$ tel que $B E = 1/2 E C$\
*$Ar_(A E C) = 2 Ar_(A B E)$ :* 
#indent[
On note $h$ la hauteur de $A B E$ passant par $A$, et $M$ l'intersection de $h$ et $(B C)$

$h$ est perpendiculaire à $(B E)$ par définition, donc perpendiculaire à $(E C)$.\
- $h$ et $(E C)$ sont perpendiculaires
- $h$ passe par $A$
donc $h$ est la hauteur de $A E C$ passant par $A$

$Ar_(A B E) = (B E times M A)/2$ et $Ar_(A E C) = (E C times M A)/2$\
Or on a posé $E$ tel que $E C = 2 B E$ :
#grid(columns: (1fr,1fr))[$ Ar_(A E C) &= (M A times E C)/2\
&= (M A times 2 B E)/2\
&= 2((M A times B E)/2)\
Ar_(B E C) &= 2Ar_(A B E) $][#image("assets/transalpin1.png")]
]

On place $F$ au milieu de $[A C]$\
On a un résultat au programme qui dit que si $F$ est le milieu de $[A C]$, alors $Ar_(A E F) = Ar_(E C F)$ (La preuve est similaire)\

*$Ar_(A B E) = Ar_(A E F) = Ar_(E C F)$ :*
#indent[
On sait que $Ar_(A E F) = Ar_(E C F)$, donc $Ar_(A E C) = Ar_(A E F) + Ar_(E C F) = 2 times Ar_(A E F)$\
Or on a prouvé que $Ar_(A B E) = 1/2 Ar_(A E C)$,\ 
donc $Ar_(A B E) = 1/2 times (2Ar_(A E F)) = Ar_(A E F)$\
Donc $Ar_(A B E) = Ar_(A E F) = Ar_(E C F)$
]

*Donc $E C = 2/3 B C = 16m$ et $F C = 1/2 A C = 9m$*
]

#pagebreak()
#rq("- Difficultés")[
- Les élèves peuvent pas calculer l'aire du triangle $A B C$ pour essayer des trucs
 
- le triangle semble rectangle
- la hauteur est hors des triangles
]

== Médianes

#def[Une *médiane* d'un triangle est une droite qui passe par un sommet de ce triangle, et coupant le côté opposé en son milieu.]

#prop("(définition)")[Les trois médianes d'un triangle (non-plat) sont concourantes en un point appelé *centre de gravité*.]

#demo[

#align(center, image("assets/medianes1.png", width:36%))
On note $D$ le milieu de $[B C]$. Soit $G$ l'intersection des médianes passants par $B$ et $C$, On note $A'$ le symétrique de $A$ par rapport au point $G$.

*$C G B A'$ est un parallélogramme :*
#indent[
#grid(columns:(1fr, 2fr))[#align(center+horizon, image("assets/medianes2.png", width:100%))][#align(horizon)[On note $E$ et $F$ les milieux respectifs de $[A C]$ et $[A B]$.\
Par définition de la symétrie centrale, $G$ est le milieu de $[A A']$\
Par le théorème des milieux, $(B A')$ est parallèle à $(F G) = (G C)$

De même, $(A'C)$ est parallèle à $(G E) = (B G)$]
]

]

Les diagonales d'un parallélogramme se coupent en leur milieux, donc $(G A')$ passe par $D$, ou encore $G, A'$ et $D$ sont alignés\
Or $A, G$ et $A'$ sont alignés (par définition de la symétrie centrale)

Donc $A, G$ et $D$ sont alignés : *les trois médianes sont concourantes.*
]


#prop[
La médiane d'un triangle le partage en deux triangles de même aire.
]

#demo[
#align(center, image("assets/medianes3.png", width:40%))

Soit $M$ le milieu de $[B C]$, on pose $h$ la hauteur de$A B C$.\
$h perp (C M)$ donc $h$ est une hauteur de $A M C$\
$h perp (M B)$ donc $h$ est une hauteur de $A B M$

$Ar_(A M C) = (A H times C M)/2$\ 
or $C M = M B$

$ Ar_(A M C) &= (A H times C M)/2 = (A H times M B)/2 = Ar_(A B M) $

]

== Bissectrice

#def[La *bissectrice* d'un angle est la droite qui partage cet angle en deux angles adjacents de même mesure]

#prop[
La bissectrice d'un angle est l'ensemble des points équidistants des côtés de l'angle
]

#demo[

#wip

#grid(columns: (1fr,1fr), gutter: 0.5em)[
$redinc$ : Soit $M$ un point de la bissectrice, et $M', M''$ les projetés orthogonaux de $M$ respectivement sur $d_1$ et $d_2$\

*Les triangles $A M M'$ et $A M M''$ sont égaux :*
#indent[Par hypothèse, $hat(M A M') = hat(M A M'')$\ 
or $hat(A M' M) = hat(A M'' M) = 90 °$\
donc $hat(A M M') = hat(A M M'')$\
Les angles sont deux à deux égaux, les deux triangles sont donc égaux
]

Les côtés sont donc deux à deux de même longueur,\
*donc $M M' = M M''$*

][
$redincrev$ : Soit $M$ à égale distance des côtés de l'angle, et $M', M''$ les projetés orthogonaux de $M$ respectivement sur $d_1$ et $d_2$\

*Les triangles $A M M'$ et $A M M''$ sont égaux :*
#indent[
Par hypothèse $M M' = M M''$\
or $[A M]$ est un côté commun\
donc, dp le thm de Pythagore : $A M' = A M''$
]

Les angles sont donc deux à deux de même mesure,\
*donc $hat(M A M') = hat(M A M'')$*
]
]

#pagebreak()
#def[
Les bissectrices d'un triangle sont les bissectrices de ses angles
]

#prop("(définition)")[
Les 3 bissectrices d'un triangle (non-plat) se coupent en un point, centre du cercle tangent aux trois côtés du triangle, appelé *cercle inscrit*
]

#demo[
#wip

On considère le triangle $A B C$\
On note $I$ l'intersection des bissectrices de $hat(A B C)$ et $hat(B C A)$ (on les note respectivement $Delta_B$ et $Delta_C$)

*Les trois bissectrices sont concourantes :*
#indent[
- $I in Delta_B$ donc $I$ est à égale distance de $(A B)$ et $(C B)$
- $I in Delta_C$ donc $I$ est à égale distance de $(A C)$ et $(B C)$
Donc $I$ est à égale distance de $(A B)$ et $(A C)$\
$I$ est sur la bissectrice de $hat(B A C)$


]
On note $d$ la distance entre $I$ et $(A B)$, on pose $Cr$ le cercle de centre $I$ et de rayon $d$.\

La distance entre $I$ et $(A B)$ vaut $d$, donc $(A B)$ est une tangente de $Cr$\
D'autre part, la distance entre $I$ et $(A C)$ vaut $d$, donc $(A C)$ est une tangente de $Cr$\
(Même chose pour $(B C)$)

$Cr$ est bien le cercle inscrit de $A B C$, de centre $I$
]

#pagebreak()
#exo[Soit $A B C$ un triangle non-plat\
On appelle $d$ la bissectrice de l'angle $hat(B A C)$, elle coupe le côté $[ B C]$ en $I$\
Montrer que $(I B)/(I C) = (A B)/(A C)$]

#correction[
  #wip
]