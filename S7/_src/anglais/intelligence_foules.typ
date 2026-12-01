#import "../_Template/titres.typ": *
#import "frontpage.typ": frontpage
#import "../_Template/raccourcis.typ": *

#set text(font: "Arial", size: 12pt, lang: "fr")
#import "@preview/longops:0.2.0": addition, division, multiplication, racine, soustraction

#set page(numbering: "1 of 1", number-align: center)


#show outline.entry.where(level: 1): it => {
  v(12pt)
  strong(it)
}
#show heading.where(level: 3): set heading(outlined: false)
#show heading.where(level: 1): it => { text(1.5em, it) + v(1em) }
#show heading.where(level: 2): it => { text(1.3em, it) + v(0.5em) }


#let notes_perso = false
#let correction = false

#if(notes_perso){[

#frontpage("Activité decembre 2026")

= Notes perso

== idée initiale

faire une activité sur l'intelligence des foules (#lien("https://youtu.be/peDhGtFuQ_s?si=bth2pMzZcogzHL0e")[vidéo de fouloscopie])

- *Contexte :* Le vote majoritaire c'est vieux, ça remonte à la démocratie athénienne. C'est présent chez des especes d'animaux sociaux (deers move when 60% of the pack is up, meercats' moving call)

- *Problématique* : le vote majoritaire se base sur la dilution de l'erreur, si ceux qui ne connaissent pas la réponse votent au hasard et qu'il y a assez de votants, alors il y aura autant de votes sur chaque réponse et ceux qui connaissent la bonne réponse font pencher la balance. On va voir que c'est plus compliqué

=== ccl : applications

- politique (vote, democratie, représentation dans les médias)
- robotique en essaim
- captchas

== variables

*types de votes*
- vote à l'aveugle
- vote avec un influenceur
- vote avec debat

*comment voter*
- sur pc
- sur feuilles
- à main levée

#pagebreak()
= Liste questions

== The Price Is Right

- In what year was the album "Dark Side of the Moon" released by Pink Floyd ? (1973)
- How many floors does the Empire State Building have ? (102)
- What is the diameter of the earth ? (12,756 km)
- How many people live in London ? (8.7 millions)
- How many stars in our galaxy ? (about 100 billions)

== QCMs

=== First quiz : without communication



- Which zodiac sign comes after the Cancer ?
  - Taurus
  - Virgo
  - Gemini
  - *Leo*

- Which one of these propositions is a palindrome ?
  - Step on seven pets
  - Shake a tower (spoonerism)
  - *Never odd or even*
  - Warsaw is raw

- Which one of these music bands is NOT irish ?
  - The Cranberries
  - U2
  - The Dubliners
  - *The Beatles*

- Who is the current british prime minister ?
  - Keir Stramer
  - Liz Truss
  - *Andy Burnham*
  - Rishi Sunak

- Which one of these cities is the capital of its country ? (trap, it will certainly fail)
  - *Bucharest* (Romania)
  - Abidjan (capital city Ivory Coast : Yamoussoukro)
  - Istanbul (capital city Turkey : Ankara)
  - New York City


#pagebreak()
=== Second quiz : with communication

- In Star Wars, who is Leïa Organa's brother ?
  - Boba Fett
  - Han Solo
  - *Luke Skywalker*
  - Obi-Wan Kenobi

- Which one of these albums was released in first place ?
  - Wish You Were Here, Pink Floyd (1975)
  - *Berry is on top, Chuck Berry* (1969)
  - Resistance, Muse (2009)
  - Random Access Memories, Daft Punk (2013)

- Which one of these mathematicians is Brittish ?
  - Pierre de Fermat (Fr)
  - *Paul Dirac*
  - Henri Poincarré (Fr)
  - Carl Friedrich Gauss (German)

- Which chemical elements is symbolised by the letters "Mg" ?
  - Manganese
  - Mercury
  - *Magnesium*
  - Gold



- Which one of these politicians was NOT assassinated ?
  - Leon Trotski
  - *Nelson Mandela*
  - Martin Luther King
  - Abraham Lincoln

#pagebreak()]}
#align(center)[*#text(2em)[Wisdom of the crowds]\ Is the majority always right ?*]
\ \
#grid(columns: (2fr, 1fr))[Democratic voting system is an old concept. It has been a thing at least since ancient Greece and can be observed among social animal species such as deers or meerkats. 

Scientists such as Francis Galton have found that, given enough voters, the most chosen option is often the correct one. We will see how to explain this phenomenon, what are its limitations and how we can apply it to the real world.][
#align(center+horizon, figure(image("assets/fgalton.png", width:60%)))
]


  == Part 1 : A Simple Vote

#exercise[Go on the website shown on the bord, then answer the quiz. *In this part, you are not allowed to communicate with your partners.*]

*1.* Calculate the average score of the class.

#v(2em)

*2.* Let's say the crowd answers the most chosen option.\ 
What is the crowd's score ?

#v(2em)

*3.* In which questions did the crowd fail (or was the closest to fail) ? Try to give a reason why.

#v(2em)

#block(stroke: 1pt, width: 100%, inset: 1em)[
  *Synthesis :*
  #if(correction){[
    #strong(text(red)[We have highlighted that the 'winner-takes-all' voting system allows a crowd to have better results than the people in it.
    
    An intuitive explaination is that the people who don't know the solution answer randomly, which balnces the four options, and the people who know the answer add all of their votes to the right answer. 
    
    However this phenomenon has its limitations, especially when one of the options is a trap.])
  ]} else {v(10em)}
]

#pagebreak()

== Part 2 : Discuss Then Vote

#exercise[Form groups of four. 

*For this quiz* (and this quiz only)*, you will have one minute to communicate with your partners before answering.*]

*1.* Compare the class' new average score to the previous one.

#v(2em)

*2.* What can we conclude ?

#v(2em)

#block(stroke:1pt, width:100%, inset:1em)[
*Synthesis :*

  #v(5em) 
]

== Part 3 : How to estimate quantities


#grid(columns:(2fr, 1fr))[
  Here is a picture of the Empire State Building in New York City. We will try to estimate the number of floors in it.
  
  *1.* With only this picture, how many floors do you think there are in the Empire State Building ? Write it down on a piece of paper (without your name).
  
#v(2em) 
  
  *2.* Calculate the class's average answer and class's median answer\
  _Reminder : the median of a data set is the value separating the higher half from the lower half of this set_
][#align(center + horizon, image("assets/esb.png", width: 70%))]



#pagebreak()
In reality, the Empire State Building contains *102 floors*. In this last section, we will calculate percentage of error of which we give the formula :

$ Er = abs(1-"given answer"/"real answer") times 100 $

#cadre[*For example :*

A cow weighs 435kg. I estimated its weight at 375kg.
$ Er &= abs(1-375/435) times 100\
&tilde.eq 13.8 $

My estimation is wrong by approximately 13.8%.]


*3.* Calculate the percentage of error of your individual answer at question 1.

#v(5em)

*4.* Calculate the percentages of error of the mean and the median from question 3. Which one is lower ? Conclude.

#v(5em)


#block(stroke: 1pt, width: 100%, inset: 1em)[
  *Synthesis :*
  #if(correction){[
    #strong(text(red)[
      We wanted to use the crowd in order to estimate a quantity.

      We have seen how to calculate the relative error of an estimation.

      Finally, we concluded that the median is often more precise than the mean of a data set because the median doesn't change if there is an outlier value.
    ])
  ]} else {v(9em)}
]


#grid(columns:(2fr, 1fr))[
  *Note :* This field of research has many real world applications. One of the funny ones is the creation of captchas. These are little text boxes designed to recognise bots on websites. 
  
  However in the 2000's, they had another usage : to digitize books automatically. Indeed to get the digitalized version of a word, google just asked its users to copy it themselves, and to keep the most given answer.



][#align(center+horizon, image("assets/captcha.png", width:80%))]


