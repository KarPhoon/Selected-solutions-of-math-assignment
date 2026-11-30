//====================Package====================
#import "@preview/commute:0.2.0": node, arr, commutative-diagram
#import "@preview/equate:0.3.2": equate
#import "@preview/showybox:2.0.1": showybox
#import "@preview/cetz:0.3.2"
#import "@preview/pinit:0.2.2": *
#import "@preview/lilaq:0.3.0" as lq
#import emoji: face



//====================font====================
#let bf(x) = math.upright(math.bold(x))
#let cal(it) = math.class("normal", box({
  show math.equation: set text(font: "Garamond-Math", stylistic-set: 3)
  $#math.cal(it)$
}) + h(0pt))

#let scr(it) = text(
  features: ("ss01",),
  box($cal(it)$),
)

#let highlight-eq-from(height: 2em, pos: bottom, fill: rgb(150, 90, 170), highlight-pins, point-pin, body) = {
  pinit-highlight(..highlight-pins, dy: -0.9em, fill: rgb(..fill.components().slice(0, -1), 40))
  pinit-point-from(
    fill: fill,
    pin-dx: 0em,
    pin-dy: if pos == bottom { 0.5em } else { -0.9em },
    body-dx: 0pt,
    body-dy: if pos == bottom { -1.7em } else { -1.6em },
    offset-dx: 0em,
    offset-dy: if pos == bottom { 0.8em + height } else { -0.6em - height },
    point-pin,
    rect(
      inset: 0.5em,
      stroke: (bottom: 0.12em + fill),
      {
        set text(fill: fill)
        body
      }
    )
  )
}



#let Re = text("Re")
#let Im = text("Im")
#let span = text("span")
#let adj = text("adj")

//====================Command====================
#let uncorrected = text(red)[$times.big$]

//====================Theorem==================== 
#import "@preview/theorion:0.3.3": *


/// A fancy box design inspired by elegantbook style.
///
/// - border-color (color): Color of the box border. Default is `orange.darken(0%)`.
/// - body-color (color): Color of the box background. Default is `orange.lighten(95%)`.
/// - symbol (symbol): Symbol to display at bottom right. Default is `sym.suit.heart.stroked`.
/// - prefix (content): Prefix text before the title. Default is `none`.
/// - title (string): Title of the box. Default is empty string.
/// - full-title (auto|content): Complete title including prefix. Default is `auto`.
/// - body (content): Content of the box.
/// -> content
#let fancy-box(
  get-border-color: () => orange.darken(0%),
  
  prefix: none,
  title: "",
  full-title: auto,
  breakable: false,
  body,
) = context showybox(
  frame: (
    thickness: .05em,
    radius: .3em,
    inset: (x: 1.2em, top: if full-title != "" { .7em } else { 1.2em }, bottom: 1.2em),
    border-color: get-border-color(here()),
    title-color: get-border-color(here()).lighten(80%),
    title-inset: (x: 1em, y: .5em),
  ),
  title-style: (
    sep-thickness: 0pt,
    color: black,
    weight: "semibold",
  ),
  breakable: breakable,
  title: {
    if full-title == auto {
      if prefix != none {
        [#prefix (#title)]
      } else {
        title
      }
    } else {
      full-title
    }
  },
  {
    body
  },
)

/// Register global colors.
#let (get-primary-border-color, set-primary-border-color) = use-state(
  "fancy-primary-border-color",
  green.darken(30%),
)
#let (get-primary-body-color, set-primary-body-color) = use-state(
  "fancy-primary-body-color",
  green.lighten(95%),
)
#let (get-secondary-border-color, set-secondary-border-color) = use-state(
  "fancy-secondary-border-color",
  orange.darken(0%),
)
#let (get-secondary-body-color, set-secondary-body-color) = use-state(
  "fancy-secondary-body-color",
  orange.lighten(95%),
)
#let (get-tertiary-border-color, set-tertiary-border-color) = use-state(
  "fancy-tertiary-border-color",
  blue.darken(30%),
)
#let (get-tertiary-body-color, set-tertiary-body-color) = use-state(
  "fancy-tertiary-body-color",
  blue.lighten(95%),
)

#let (get-quaternary-border-color, set-quaternary-border-color) = use-state(
  "fancy-quaternary-border-color",
  purple.darken(30%),
)
#let (get-quaternary-body-color, set-tquaternary-body-color) = use-state(
  "fancy-quaternary-body-color",
  purple.lighten(95%),
)


/// Create corresponding theorem box.
#let (theorem-counter, theorem-box, theorem, show-theorem) = make-frame(
  "theorem",
  theorion-i18n-map.at("theorem"),
  inherited-levels: 1,
  render: fancy-box.with(
    get-border-color: get-secondary-border-color,
  ),
)

#let (lemma-counter, lemma-box, lemma, show-lemma) = make-frame(
  "lemma",
  theorion-i18n-map.at("lemma"),
  counter: theorem-counter,
  render: fancy-box.with(
    get-border-color: get-secondary-border-color,
    
    
  ),
)

#let (corollary-counter, corollary-box, corollary, show-corollary) = make-frame(
  "corollary",
  theorion-i18n-map.at("corollary"),
  counter: theorem-counter,
  render: fancy-box.with(
    get-border-color: get-secondary-border-color,
    
    
  ),
)

#let (axiom-counter, axiom-box, axiom, show-axiom) = make-frame(
  "axiom",
  theorion-i18n-map.at("axiom"),
  counter: theorem-counter,
  render: fancy-box.with(
    get-border-color: get-secondary-border-color,
    
    
  ),
)

#let (postulate-counter, postulate-box, postulate, show-postulate) = make-frame(
  "postulate",
  theorion-i18n-map.at("postulate"),
  counter: theorem-counter,
  render: fancy-box.with(
    get-border-color: get-secondary-border-color,
    
   
  ),
)

#let (definition-counter, definition-box, definition, show-definition) = make-frame(
  "definition",
  theorion-i18n-map.at("definition"),
  counter: theorem-counter,
  render: fancy-box.with(
    get-border-color: get-primary-border-color,
    
    
  ),
)

#let (proposition-counter, proposition-box, proposition, show-proposition) = make-frame(
  "proposition",
  theorion-i18n-map.at("proposition"),
  counter: theorem-counter,
  render: fancy-box.with(
    get-border-color: get-tertiary-border-color,
  ),
)

#let (problem-counter, problem-box, problem, show-problem) = make-frame(
  "problem",
  theorion-i18n-map.at("problem"),
  inherited-levels: 1,
  render: fancy-box.with(
    get-border-color: get-tertiary-border-color,
  ),
)

#let (exercise-counter, exercise-box, exercise, show-exercise) = make-frame(
  "exercise",
  theorion-i18n-map.at("exercise"),
  inherited-levels: 1,
  render: fancy-box.with(
    get-border-color: get-tertiary-border-color,
  ),
)

#let (question-counter, question-box, question, show-question) = make-frame(
  "question",
  "Question",
  inherited-levels: 2,
  render: fancy-box.with(
    get-border-color: get-quaternary-border-color,
  ),
)

#let remark = fancy-box.with(
  get-border-color: get-tertiary-border-color,
  title: "Remark",
)

#let note = fancy-box.with(
  get-border-color: get-tertiary-border-color,
  title: "Note",
)

#let explanation(
  title: "Explanation",
  qed: auto,
  body,
) = context if get-result(here()) == "noanswer" { none } else {
  let qed-symbol = if qed == auto { get-qed-symbol(here()) } else { qed }
  [#emph(theorion-i18n(title)).#sym.space#body#box(width: 0em)#h(1fr)#sym.wj#sym.space.nobreak$#qed-symbol$]
}

#let answer(
  title: none,
  qed: auto,
  body,
) = context if get-result(here()) == "noanswer" { none } else {
  let qed-symbol = if qed == auto { get-qed-symbol(here()) } else { qed }
  [#emph(theorion-i18n([Answer #if title != none {[(#title)]}])).#sym.space#body#box(width: 0em)#h(1fr)#sym.wj#sym.space.nobreak$#qed-symbol$]
}

#let proof(
  title: none,
  of: none,
  qed: auto,
  body,
) = context if get-result(here()) == "noanswer" { none } else {
  let qed-symbol = if qed == auto { get-qed-symbol(here()) } else { qed }
  [#emph(theorion-i18n([Proof #if of != none {[of #of]} #if title != none {[(#title)]}])).#sym.space#body#box(width: 0em)#h(1fr)#sym.wj#sym.space.nobreak$#qed-symbol$]
}


/// Collection of show rules for all theorem environments
/// Applies all theorion-related show rules to the document
///
/// - body (content): Content to apply the rules to
/// -> content
#let show-theorion(body) = {
  show: show-theorem
  show: show-lemma
  show: show-corollary
  show: show-axiom
  show: show-postulate
  show: show-definition
  show: show-proposition
  show: show-problem
  show: show-question
  show: show-exercise
  body
}


/// Set the number of inherited levels for theorem environments
///
/// - value (integer): Number of levels to inherit
#let set-inherited-levels(value) = (theorem-counter.set-inherited-levels)(value)


/// Set the zero-fill option for theorem environments
///
/// - value (boolean): Whether to zero-fill the numbering
#let set-zero-fill(value) = (theorem-counter.set-zero-fill)(value)

/// Set the leading-zero option for theorem environments
///
/// - value (boolean): Whether to include leading zeros in the numbering
#let set-leading-zero(value) = (theorem-counter.set-leading-zero)(value)



//set figure counter so that it inherits 1 level from heading
//#set figure(numbering: dependent-numbering("1.1"))