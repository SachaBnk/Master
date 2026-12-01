#import "../_Template/titres.typ": *
#import "frontpage.typ": frontpage
#import "../_Template/raccourcis.typ": *

#set text(font: "Arial", size: 12pt, lang: "fr")
#import "@preview/longops:0.2.0": addition, division, multiplication, racine, soustraction



#show outline.entry.where(level: 1): it => {
  v(12pt)
  strong(it)
}
#show heading.where(level: 3): set heading(outlined: false)
#show heading.where(level: 1): it => { text(1.5em, it) + v(1em) }
#show heading.where(level: 2): it => { text(1.3em, it) + v(0.5em) }

#align(center)[*#text(2em)[Answer Sheet]*]
== Quiz 1

#table(
  columns: (1fr, 1fr),
  inset: 0.5em,
  table.header([*Question*], [*Answer*]),
)[Which chemical element is symbolised by the leters "Mg" ?][
][Which one of these music bands is NOT Irish ?][
][Which one of these mathematicians was British ?][][Which one of these cities is the capital of its country ?][][
  Who is the current British prime minister ?
]

// #line(length:100%)

== Quiz 2

#table(
  columns: (1fr, 1fr),
  inset: 0.5em,
  table.header([*Question*], [*Answer*]),
)[In Star Wars, who is Leia Organa's brother ?][
][Which one of these following sentenses is a palindrome ?][
][Which one of these political figures were NOT assassinated ?][
][What is the zodiac sign following the Cancer ?][][Which one of these albums was the first one to be released ?][]
\


== Vocabulary words

#align(center, table(columns: (
    1fr,
    1fr,
    1fr,
  ), stroke: 1pt, gutter: 0em, inset: 0.5em)[Phenomenon][Crowd][Data set][Average][Mean][Median][Estimation][Relative error][Outlier value])