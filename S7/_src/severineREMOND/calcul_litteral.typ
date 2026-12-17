#import "../_Template/titres.typ" : *
#import "frontpage.typ" : frontpage
#import "../_Template/raccourcis.typ" : *

#set text(font: "Arial",size: 12pt, lang: "fr")
#import "@preview/longops:0.2.0": addition, soustraction, multiplication, division, racine
#import "@preview/tablem:0.3.0": tablem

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

#rq("- quelles difficultés en calcul littéral ?")[
  - Les différents statuts de la lettre
  - Différentes significations du signe "$=$"
  - Différents usages des parenthèses
]


= Les difficultés du calcul littéral

== Les différents statuts de la lettre

*La lettre pour désigner...*
#grid(columns:(1fr,1fr))[
#cadre[*En arithmétique :*

  Un objet 
  - abréviation dans une formule
  - un point
  - une unité]
][
#cadre[*En algèbre :*

Une variable
- grandeur
- quel nombre peut-on mettre à la place de $x$ : $32 times x = 17$
- fonction

Une indéterminée
- distributivité
- identité remarquable

Une inconnue
- problème et mise en équation

Un paramètre
- $a x + b ->$ $x$ est l'inconnue et $a$ et $b$ sont les paramètres]
]

#pagebreak()
#activite[\- les carrés bordés][
#cadre[
  #align(center+horizon)[#grid(gutter: 4em, columns:2)[#table(columns:6, rows:6, 
  fill: (x, y) =>
    if x in (0, 5) or y in (0, 5) { gray } else {rgb("FFFFFF")})
    *$"fig 1"$*
    ][
      #align(center)[#table(columns:10, rows:10, 
  fill: (x, y) =>
    if x in (0, 9) or y in (0, 9) { gray } else {rgb("FFFFFF")})
    *$"fig 2"$*
]
    ]
]
*1.* #indent[*a)* Combien y a-t-il de carreaux gris sur la figure 1 ?\
*b)*Combien y aura-t-il de carreaux grisés si le nombre de carreaux sur un côté du carré central était de $8$ ?\
*c)* de 35 ?]

*2.* Écris le programme de calcul que tu as utilisé. Traduis-le en une formule mathématique.\
*3.* Ces différentes formules sont-elles équivalentes ?\
*4.* En utilisant une des formules trouvées dans la classe, retrouve le nombre de carreaux sur le côté du carré blanc sachant que le nombre de carrés grisés est $228$.
]

- *Quel est le statut de la lettre dans les questions 1 et 2 ?*\ $->$ Variable
- *Dans la question 3 ?*\
  $->$ Indéterminée
- *Dans la question 4 ?*\
  $->$ Inconnue
]

#pagebreak()
== Les différentes significations du signe "$=$"

#activite[Voici huit expressions mathématiques, que peut-on dire de ces écritures ? Qu'ont-elles en commun ? Qu'est-ce qui les différencie ?]

- $a = 2, a+3 = 5$

- $A B = C D$

- $100 c m = 1 m$

- $5x + 4 = 11$

- $(a+b)^2 = a^2 + 2 a b + b^2$

- $2 times 3 = 6$\
  $->$ "ça donne"

- $3 times 10 + 7 = 97 - 5 times 12$

- _en informatique : _ ```python p = p+1```


#table(inset:1em, gutter: 1em, columns:(1fr,1fr))[
  *Géométrie : *$A B = C D$\
  $->$ deux écritures d'un même objet
][
  *Algèbre :* 
  - équation
  - identité
    - id remarquable
    - distributivité
  - écritures distinctes d'un même objet
    - $3+2 = 4+1$
    - $a+ (b-a)/2 = (a+b)/2$

][
  *Arithmétique :*\
  $->$ Annonce le résultat ("ça vaut")
][
  *Informatique :* ```python p = p+1```
]



#pagebreak()
== Les différents usages des parenthèses

#exemples[
- $(2x +1)+(3 times (-x))$\
  $->$ blocs de calcul

- $2x(4x+1)$

- $-(x+5)$\
  $->$ opposé

- $f(x) = x^2$
]

= Étude du programme

== Transformation d'expressions

#rq[
Preuve de "la somme de deux multiple de 7 est un multiple de 7"\
$->$ Ils vont vouloir écrire $7 times n + 7 times n$

Pour leur faire sentir qu'il faut prendre deux lettres différentes :
- automatismes, travailler la substitution
- utiliser des parenthèses comme séparateur de bloc :\ 
  $(7 times n) + (7 times n)$
]

#pagebreak()
#ex[
$ 29 times 21 = ... ? $

#grid(columns: (1fr,1fr), gutter:1em)[
  $ &29 times 21\
  &= (30 - 1) times 21\
  &= 30 times 21 - 21 $
][
  $29 times 20 + 29$\
  $->$ fait penser à une opération posée

  #multiplication(29, 21)
]
]

#demo("graphique des distributivités")[

#grid(columns:(1fr,1fr), gutter:0.5em, inset:1em)[
  #table(rows: (3em), columns:(1fr,2fr))[$k times a$][$k times b$]
][
  #table(rows: (2em,2.7em),columns:(1.5fr,2fr))[$a times c$][$a times d$][$b times c$][$b times d$]
]
]

#rq[passe souvent mieux auprès des élèves pour se convaincre de la distributivité que la preuve algébrique

une fois qu'iels se sont détaché$dot$es de l'image des rectagles, on peut leur dire que ça marche si $a, b, c$ et/ou $d$ sont négatifs.]

- refléxion sur le choix de la forme de l'expression (développement, réduction, factorisation)

#pagebreak()
== Résolution de problèmes

#activite[
  #table(gutter: 1em, columns:(1fr), inset:0.5em)[
    *1.* Alex a choisi un nombre. Iel le multiplie par 3 puis ajoute 5. *Quel est ce nombre si le résultat qu'iel obtient est $8.9$ ? $3725$ ?*
  ][
    *2.* Alice et Bob choisissent un même nombre. Alice le multiplie par 5 puis retranche 1. Bob le multiplie par 3 puis ajoute 2. *Quel est ce nombre si Alice et Bob obtiennent le même résultat ?*
  ][
    *3.* Armand et Brigitte choisissent un même nombre. Armand le multiplie par 26 puis ajoute 22. Brigitte le multiplie par 6 puis ajoute 149. *Quel est ce nombre si Armand et Brigitte obtiennent le même résultat ?*
  ][
    *4.* Aline et Bastien choisissent un même nombre. Aline le multiplie par 5 puis retranche 2. Bastien le multiplie par 5 puis ajoute 3. *Quel est ce nombre si Alice et Bob obtiennent le même résultat ?*
  ]
]

*1.* essai-erreurs ou remonter l'algo\
*2.* essai-erreurs ou poser l'équation\
*3.* essai-erreurs devient compliqué\
*4.* obligés de poser l'équation


#pagebreak()
= D'une démarche de résolution arithmétique à une résolution algébrique

#exo[
#cadre[
Camille rend visite à sa grand-mère qui lui donne $12.50€$.\
Iel achète un livre de $32€$. Il lui reste $23€$.\
*Combien avait-iel avant de rendre visite à sa grand-mère ?*
]

$->$ Écrire la résolution arithmétique et la résolution algébrique
]

#correction[
#grid(columns:(1fr,1fr), gutter:0.5em)[
*Arithmétique :*

Iel a $23€$ à la fin
$ 23 + 32 = 55 $
Iel avait $55€$ avant d'acheter le livre
$ 55 - 12.50 = 42.50 $
Iel avait $42.50€$ avant de rendre visite à sa grand-mère
][
*Algébrique :*

On note $x$ la somme d'argent qu'avait Camille.\

$ x + 12.50 - 32 &= 23\
x &= 32 + 23 - 12.5\
&= 42.5 $

Iel avait $42.50€$ avant de rendre visite à sa grand-mère
]
]

#rq[Les élèves ne vont pas voir l'interet de la mise en équation avec ce genre d'exo]

#pagebreak()
#exo[
Pour halloween, Michel a récolté des friandises. Il a récolté 3 fois plus de sucettes que de bonbons et 20 chocolats. Au total il a eu $120$ sucreries.\
*Combien de bonbons Michel a-t-il obtenu ?*
]

#correction[
#grid(columns:(1fr,1fr), gutter:0.5em)[
*Arithmétique :*

$ 120 - 20 = 100 $
Michel a 100 bonbons et sucettes
$ 100 div 4 = 25 $
Michel a 25 bonbons
][
*Algébrique :* ok
]
]

#rq[Ici l'élève peut retrouver 25 arithmétiquement, il faudrait ne pas travailler avec les décompositions de 100 pour læ motiver]


#memo[
*Principe 1 : proposer des problèmes dans lesquels les outils introduits sont nécessaires*\
*Principe 2 : Ne pas indiquer de méthode de résolution* (en particulier l'usage d'une lettre)\
*Principe 3 : favoriser le changement de registres* 


*Au niveau des démarches de résolution *
- en arithmétique : du connu vers l'inconnu
- en algèbre : du connu vers l'inconnu

*Au niveau des procédures de résolution*
- en arithmétique : intuitives, essai-ajustements
- en algèbre : algorithmiques, formules
]

#pagebreak()
*Deux programmes de calcul*

#grid(columns:(1fr,1fr), gutter:1em, stroke : 0pt)[
#cadre[*Programme 1 :*\
Je choisis un nombre\
je le multiplie par 3\
j'ajoute 4 au résultat\
je divise le résultat par 2
]

$->$ *Quel nombre ai-je choisi si j'obtiens 17 ?*
][
#cadre[
*Programme 2*\
Je choisis un nombre\
Je lui ajoute 5\
Je le multiplie par 4\
Je soustrais le nombre choisi
]

$->$ *Quel nombre ai-je choisi si j'obtiens 23 ? Si j'obtiens 24 ?*
]

#correction[
#grid(columns:(1fr,1fr), gutter:1em, stroke : 0pt)[
$ 17 times 2 = 34\
34 - 4 = 30\
30 div 3 = 10 $

Ou par essais-ajustements
][
On note $x$ le nombre choisi au début

$ (x + 5)times 4 - x &= 23\
4x + 20 - x &= 23\
3x + 20 &= 23\
3x &= 3\
x &= 1 $

On note $x$ ...
$ (x + 5)times 4 - x &= 24\
&dots.v\
x &= 4/3
$

]
]

#rq[Pour le pgm 1, les élèves vont trouver en tatonnant ou en remontant le programme.\
Si on veut les faire remonter le programme on peut remplacer 17 par 3 (et le résultat serait alors $2/3$)

Pour le programme 2, les élèves peuvent trouver pour 23, mais vont devoir poser l'équation pour 24
]


#pagebreak()
== Schémas en barres

#activite[
Un cashprize de 320€ est répartit en trois primes : bronze, argent et or. La prime or vaut 70€ de plus que la prime argent, et la prime bronze vaut 80€ de moins que la prime argent. *Combien vaut chaque prime ?*
]

#correction[
On modélise le problème avec un schéma en barres :

#align(center, tablem(columns:(1fr,2fr,1fr,1fr,2fr,2fr))[
  |320|<|<|<|<|<|
  |$x$|80|$x$|$x$|80|70|
  |*bronze*|*argent*|<|*or*|<|<|
])

Ce qui nous donne :

#align(center, tablem(columns:(1fr,1fr,1fr,6fr))[
  |320|<|<|<|
  |$x$|$x$|$x$|230|
])

Ou encore :

#align(center, tablem(columns:(1fr,1fr,1fr, 6fr))[
  |90 |<  |<  |230|
  |$x$|$x$|$x$|230|
])

$x = 30$,\
*la prime bronze vaut $30€$, la prime argent vaut $110€$ et la prime or vaut $180€$*]
