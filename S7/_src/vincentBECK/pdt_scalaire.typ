#import "../_Template/titres.typ" : *
#import "frontpage.typ" : frontpage
#import "../_Template/raccourcis.typ" : *

#set text(font: "Arial",size: 12pt, lang: "fr")

#frontpage("Produit scalaire")

#show outline.entry.where(level: 1): it => {
  v(12pt)
  strong(it)
}
#show heading.where(level: 2): set heading(outlined: false)
#show heading.where(level: 1): it => {text(1.3em, it+"\n")}
#text(1.3em)[#outline(title : "")]
\ \
#pagebreak()
#set page(numbering: "1 sur 1", number-align: center)




= Qu'est ce que ça veut dire $au dot av = 5$ ?
- $au$ et $av$ non-othogonaux
- l'angle de $au$ et $av$ est aigu
- $norm(au) > 1 ou norm(av) > 1$


#def("- produit scalaire au lycée")[
#align(left, image("assets/def_scal.png", width: 40%))

$arrow(O A) dot arrow(O B) = cases(O H dot O B &si arrow(O H) et arrow(O B) "ont le même sens",
- O H dot O B "  "&sinon)$
]

<formule_cos>

#prop[$au dot av = norm(au) norm(av)cos(hat((au, av)))$]


- Le produit scalaire permet de caractériser l'orthogonalité
- Connaitre la valeur de $au dot av$ donne très peu d'informations sur $au$ et $av$

#demo[

Trigo avé le triangle rectangle $A H C$, $H$ étant le projetté orthogonal de $C$ sur $[A B]$

#attention[
  Il y a deux cas : si $H$ appartient à $[A B]$ ou non
]

(cas $au = 0$ ou $av = 0$ à traiter à part car l'angle $angle(au, av)$ n'existe pas)
]

#pagebreak()
#def("du supérieur")[
Soit E un espace vectoriel réel. Un *produit scalaire* est...
- une forme : $E times E --> RR$

- bilinéaire : 
  - $forall lambda in RR, forall au, av, aw in E, (lambda au + av) dot aw = lambda (au dot aw) + (av dot aw)$
  - $forall lambda in RR, forall au, av, aw in E, au dot (lambda av + aw) = lambda (au dot av) + (au dot aw)$

- symétrique : $forall au, av in E, au dot av = av dot au$

- positive : $forall av in E, av dot av >= 0$

- définie : $forall au in E, au dot au = 0 imp au = a0$
]


#prop[
- Le produit scalaire du lycée est un pdt scalaire au sens du supérieur

- Si $(ai, aj)$ est une base orthonormée, $au mat(x; y), av mat(x';y')$ dans la base $(ai, aj)$,\ 
  alors $au dot av = x x' + y y'$]


#demo[




]


#memo[
*Le pdt scalaire du lycée est défini grâce au projeté orthogonal*

#attention[Deux cas dans la définition : positif et négatif]

$->$ avec la trigo du collège, on obtient #lien(<formule_cos>)[la formule avec le cosinus] (interêt : une seule formule), et on obtient la symétrie du pdt scalaire

$->$ la formule $scal(au, au) = norm(au)^2$ devient immédiate (et donc le côté défini positif)

*La partie difficile à prouver est la linéarité du produit scalaire*\
$->$ demo 1 : géométrie (6 cas selon les "positions" de $au, av$ et $aw$)\
$->$ demo 2 : activité précédente
]


#pagebreak()
= Théorème d'Al Kashi

#thm[d'Al Kashi][
Soit $A B C$ un triangle
$ A C^2 = A B^2 + B C^2 - 2 A B dot B C cos(hat(A B C)) $
(généralisation de pythagore)
]
#rq("- à quoi ça sert ?")[
  - Si je connais les longueurs de deux côtés et l'angle entre les deux, alors je connais la longueur du dernier côté
- Si je connais les trois longueurs, alors je connais les trois angles
]

#demo[#wip]

