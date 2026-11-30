#import "preamble.typ": *
#import "@preview/ilm:1.4.2": *
#import "@preview/equate:0.3.2": equate

#show: ilm.with(
  title: [#text(0.5em)[Solutions to ODEs]],
  author: "",
  paper-size: "a5",
  //date: datetime(year: 2024, month: 03, day: 19),
  abstract: [],
  //preface: [],
  chapter-pagebreak: true,
  external-link-circle: false,
  //bibliography: bibliography("refs.bib"),
  figure-index: (enabled: true),
  table-index: (enabled: true),
  listing-index: (enabled: true)
)
#set text(size: 10pt)
#set text(font: ("Libertinus Serif", "Kaiti TC")) //use "typst fonts" to see system fonts

#show: show-theorion //#(theorem-counter.update)((1,1,1)) for updating the counter

//Equation numbering setting 
//https://forum.typst.app/t/wrong-numbering-for-the-equation/1403/2
#show: equate.with(breakable: true, sub-numbering: true, number-mode: "label")
#show heading.where(level: 1): it => {
  counter(math.equation).update(0)
  it
}
#set math.equation(numbering: (..nums) => {
  let section = counter(heading).get().first()
  numbering("(1.1.a)", section, ..nums)
},
supplement: none)

#counter(page).update(1)

//Customize settings
//#show selector(heading.where(level: 1)) : set heading(numbering: none)
#set enum(numbering: "(1)")
#set math.mat(delim: "[")
#show sym.emptyset: set text(font: "Fira Sans")
#show sym.lt: math.scripts

//Content
//#for i in range(1, 14) {include "se_" + str(i) + ".typ"}

#include "ch_2.typ"
#include "ch_3.typ"
#include "ch_4.typ"
