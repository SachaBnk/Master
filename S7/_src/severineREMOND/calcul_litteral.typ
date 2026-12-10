#import "../_Template/titres.typ" : *
#import "frontpage.typ" : frontpage
#import "../_Template/raccourcis.typ" : *

#set text(font: "Arial",size: 12pt, lang: "fr")
#import "@preview/longops:0.2.0": addition, soustraction, multiplication, division, racine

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

= Les différents statuts de la lettre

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
= Les différentes significations du signe "$=$"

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
= Les différents usages des parenthèses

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
