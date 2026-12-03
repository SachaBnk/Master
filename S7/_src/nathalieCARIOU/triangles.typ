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
#exo[Soit $D A C$ un triangle isoscèle en $D$ avec $A C < A D$, et soit $B in [C D]$ tel que $A B =  A C$. On porte $E$ sur la demi-droite $[D A)$, au delà de $A$, tel que $A E = D B$. *Montrer que le triangle $C D E$ est isoscèle en $C$.*]

#demo[
*On veut mq $hat(E A C) = hat(D B A)$ :*

#indent[
#grid(columns:(2fr, 1fr))[On note $x$ l'angle $hat(E A C)$,
$hat(D A C) = 180°-x$,\ 
or le triangle $A D C$ est isocsèle en $D$,\ 
donc $hat(A C D) = 180°-x$

Par construction $A B = A C$ : $A B C$ isoscèle en $A$,\
Donc $hat(A B C) = hat(B C A) = 180°-x$

Les points $D, B$ et $C$ sont alignés,\
Donc $hat(D B A) = 180° - hat(A B C) = 180° - (180° - x) = x$,\
Donc $hat(E A C) = hat( D B A)$][#align(horizon+center)[(dessin)]]
]

$hat(E A C) = hat(D B A)$, $A E = D B$ et $A B = A C$ donc les triangles $A C E$ et $D C A$ sont égaux

Donc $hat(B D A) = hat(A E C)$,\
Or $hat(B D A) = hat(C D E)$ et $hat(A E C) = hat(D E C)$,\
Donc $hat(E D C) = hat( D E C)$

Donc $D C D$ est isoscèle en $C$
]

#rq[\- points à améliorer pour cet enoncé][
- Manque d'un dessin dans l'ennoncé
- Symbole "$in$"
]

#pagebreak()
#prop[
$d$ est la médiatrice de $[A B] ssi$ $d$ est l'ensemble des points à égale distance de $A$ et $B$.
]

#demo[
#grid(columns:(1fr,1fr), gutter: 1em)[
$redimp$ Pythagore ou égalité de triangles ou symétrie axiale\
(la symétrie axiale est au programme de 6e)
][
$redimprev$ Soit $M$ un point du plan tq\ $A M = B M$, et $I$ le milieu de $[A B]$.

$A M = B M$, $A I = B I$ et $M I$ est un sommet commun donc les triangles $A I M$ et $B I M$ sont égaux

En particuler $hat(A I M) = hat(B I M)$\
or $A, I$ et $B$ sont alignés\
donc $hat(A I M) + hat(B I M) = 180°$\
ou encore $hat(A I M) = 90°$

$M$ appartient à la médiatrice de $[A B]$\
*donc $(I M)$ est la médiatrice de $[A B]$*
]
]

