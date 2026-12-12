#import "@preview/eqalc:0.1.4": math-to-func
#import "@preview/cetz:0.4.0"
#import "@preview/cetz-plot:0.1.2": plot

#let accent = rgb("#7d1e1e")

#set page(
  fill: rgb("#50635b44"),
  numbering: "1",
  number-align: right + bottom
)
#set figure.caption(separator: [])
#let chap = state("chap", 2)
#set figure(
  supplement: [Figure],
  numbering: n => numbering("1.1", chap.get(), n),
)

// Heading styles 
#show heading.where(level: 1): it => block(above: 1.2em, below: 0.8em, text(size: 15pt, weight: "bold", it.body))
#show heading.where(level: 2): it => block(above: 1.1em, below: 0.7em, text(size: 13pt, weight: "bold", it.body))
#show heading.where(level: 3): it => block(above: 1.1em, below: 0.7em, text(fill: rgb("#7d1e1e"), size: 13pt, weight: "bold", it.body))
#show outline.entry.where(level: 1): set text(weight: "bold")

// Header, Contact, title
#align(right)[#text(size:8pt)[*Differential Calculus*]]
#align(right)[#text(size:8pt)[*Faba kouyate*]]
#align(right)[#text(size:8pt)[*(619) 215-3789*]]
#align(center)[#text(size:15pt)[*Reference for Differential Calculus*]]
#line(length: 100%)

#outline(title: [Contents], depth: 3, indent: auto)

#pagebreak()
= Chapter 2 Limits
== Sec 2.1 A Preview of Calculus

#show figure.caption: it => context [
  #text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
    #it.supplement #it.counter.display(it.numbering)#it.separator
  ]#it.body
]

=== Rate of Change

#show figure.caption: it => align(left, it)
#figure(
  image("Assets/constGraph.jpg", width:88%),
  caption: [
    #text(fill:rgb("#7d1e1e"), size: 9pt)[The rate of change of a linear function is constant in each of these three graphs, with the constant determined by the slope.]
    ],
) <constant-functions>

#text(fill: rgb("#000000"), size: 9pt)[Unlike a linear function, no single number represents the rate of change for the function below.]

\
#show figure.caption: it => align(left, it)
#figure(
  image("Assets/non-constGraph.jpg", width: 40%),
  caption: [
    #text(fill: rgb("#7d1e1e"), size: 9pt)[The function $k(x) = x^2$ does not have a constant rate of change.]
  ],
) <non-constant-functions>

\
#line(length: 100%)

// Secant lines and Tangent lines etc
=== Approximating Rates of Change

#text(fill: rgb("#000000"), size: 9pt)[We can approximate the rate of change of a function $f(x)$ at a point on its graph by taking another point on the graph of $f(x)$, drawing a line through the two points, and calculating the slope of the resulting line. Such a line is called a *secant* line. @secant-function shows a secant line to a function $f(x)$ at a point $(a, f(a))$.]

#show figure.caption: it => align(left, it)
#figure(
  image("Assets/secantGraph.jpg", width: 40%),
  caption: [
    #text(fill: rgb("#7d1e1e"), size: 9pt)[The slope of a secant line through a point $(a, f(a))$ estimates the rate of change of the function at the point $(a, f(a))$.]
  ],
) <secant-function>

#block(
  fill: rgb("#57575710"),
  inset: 10pt,
  width: 100%,
  radius: 0pt
)[*Definition* \
    #line(length:100%, stroke: (thickness: 0.1pt))
    The *secant* to the function $f(x)$ through the points $(a, f(a))$ and $(x, f(x))$ is the line passing through these points.

    #align(center)[$m_sec = (f(x) - f(a))/(x - a)$]
]

#text(fill: rgb(0,0,0), size: 9pt)[
  The accuracy of approximating the rate of change of the function with a secant line depends on how close $x$ is to $a$. In @secant-slope you can see if $x$ is closer to $a$, the slope of the secant line is a better measure of the rate change of $f(x)$ at $a$.
]

#figure(
  image("Assets/secslopeGraph.jpg", width: 40%),
  caption: [
    #text(fill: rgb("#7d1e1e"), size: 9pt)[As x gets closer to $a$, the slope of the secant line becomes a better approximation to the rate of change of the function $f(x)$ at $a$.]
  ],
) <secant-slope>

#text(fill: rgb(0,0,0), size: 9pt)[
*Differential calculus* is the field of calculus concerned with the study of derivatives and their applications.
]

#figure(
  image("Assets/tangentGraph.jpg", width: 40%),
  caption: [
    #text(fill: rgb("#7d1e1e"), size: 9pt)[Solving the Tangent Problem: as $x$ approaches $a$, the secant lines approach the tangent line.]
  ],
) <tangent-function>

#text(fill: rgb(0,0,0), size: 9pt)[
  The example below shows how to find secant slopes and how those slopes estimate the slope of the tangent line or, equivalently, *instantaneous* rate of change.
]

#line(length: 100%)
#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 1.1]
] <Example-1.1>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Finding Slopes of Secant Lines
]

// Secant and Tangent slope example problem. 1
#text(fill: rgb(0,0,0), size: 9pt)[Estimate the slope of the tangent line (rate of change) to $f(x) = x^2$ at $x = 1$ by finding slopes of secant lines through $(1, 1)$ and each of the following points on the graph of $f(x) = x^2$.

a. $(2, 4)$
\
b. $(3/2, 9/4)$
]



#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
Use the formula for the slope of a secant line from the definition.

a. $m_sec = (4 - 1)/(2 - 1) = 3$

b. $m_sec = ((9/4 - 1)/(3/2 - 1)) = 5/2 = 2.5$ 

The point in part b. is closer to the given point the slope of 2.5 is closer to the slope of the tangent line. A good estimate for the slope of the tangent would be in the range of 2 to 2.5.
]

#line(length: 100%)

=== Average and Instantaneous Velocity

#block(
  fill: rgb("#57575710"),
  inset: 10pt,
  width: 100%,
  radius: 0pt
)[*Definition* \
    #line(length:100%, stroke: (thickness: 0.1pt))
    Let $o(t)$ be the position function of an object moving along coordinates at time $t$. The average velocity of the object over 
a time interval $[a,t]$ where $a < t$ (or $[t, a]$if $t < a$) is:
 
    #align(center)[average = $(o(t) - o(a))/(t-a)$]
]

#text(fill: rgb(0,0,0), size: 9pt)[
  As $t$ is chosen closer to $a$, the average velocity becomes closer to the instantaneous velocity. This process of letting $x$ or $t$ approach $a$ in an expression is called taking a *limit*.
]

#block(
  fill: rgb("#57575710"),
  inset: 10pt,
  width: 100%,
  radius: 0pt
)[*Definition* \
    #line(length:100%, stroke: (thickness: 0.1pt))
    For a position function $s(t)$, the instantaneous velocity at a time $t = a$ is the value that the average velocities approach on the intervals of the form $[a, t]$ and $[t, a]$ as the values of $t$ become closer to $a$, provided such a value exists. (May not always...)
    ]

#line(length: 100%)

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 1.2]
] <Example-1.2>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Average Velocity
]

// Average and instantaneous velocity. 2
#text(fill: rgb(0,0,0), size: 9pt)[The position function for a ball dropped from the top of a $200$-meter tall building is given by $s(t) = 200 - 4.9t^2$, where position *$s$* is measured in *_meters_* and time *$t$* is measured in *_seconds_*.

Compute the average 
velocity of the ball over the 
given time intervals. 

a. $[4.99, 5]$

b. $[5, 5.01]$

c. $[4.999, 5]$

d. $[5, 5.001]$
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
Plug in x-values and use the formula for the average velocity.

a. $s(4.99) = 77.98951$ and $s(5) = 77.5 => m_sec = (77.5 - 77.98951)/(5-4.99) = -48.951$

b. $s(5) = 77.5$ and $s(5.01) = 77.00951 => v_"avg" = (77.00951 - 77.5)/(5.01 - 5) = -49.049$

c. $s(4.999) = 77.5489951$ and $s(5) = 77.5 => v_"avg" = (77.5 - 77.5489951)/(5 - 4.999) = -48.9951$

d. $s(5) = 77.5$ and $s(5.001) = 77.4509951 => v_"avg" = (77.4509951 - 77.5)/(5.001 - 5) = -49.0049$

$=> v(5) approx -49$ m/s
]

#line(length: 100%)

== Sec 2.2 Limits

=== Intuitive Limit Definition

#block(
  fill: rgb("#57575710"),
  inset: 10pt,
  width: 100%,
  radius: 0pt
)[*Definition* \
    #line(length:100%, stroke: (thickness: 0.1pt))
    Let $f(x)$ be a function defined at all values in an open interval containing $a$, with the possible exception of $a$ itself, and $L$ be a real number. If all values of the function $f(x)$ approach the real $L$ as the values of $x$ approach the number $a$, then we say the limit of $f(x)$ as $x$ approaches $a$ is $L$.

    #align(center)[$display(lim_(x->a) f(x) = L)$]
]



#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 2.1]
] <Example-2.1>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Evaluating a Limit Using a Graph
]

#text(fill: rgb(0,0,0), size: 9pt)[
  For $g(x)$, evaluate $display(lim_(x->-1) g(x))$.
  #figure(
  image("Assets/limitGraph.jpg", width: 40%),
  caption: [
    #text(fill: rgb("#7d1e1e"), size: 9pt)[The graph of $g(x)$ includes one value not on a smooth curve.]
  ],
) <limit-graph1>

]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  Despite the fact that g(-1) = 4, as the $x$-values approach -1 from either side, the $g(x)$ values approach 3. Therefore, $display(lim_(x->-1) g(x)) = 3$.

  *[Note]* It is possible for the limit of a function to exist at a point, and 
for the function to be defined at this point, but the limit of the function and the value of the function at the point may be 
different. 
]

#line(length: 100%)

#block(
  fill: rgb("#57575710"),
  inset: 10pt,
  width: 100%,
  radius: 0pt
)[*Definition (2 important limits!)* \
    #line(length:100%, stroke: (thickness: 0.1pt))
    Let $a$ be a real number and $c$ be a constant.

    #text[i.#align(center)[$display(lim_(x->a) x = a)$]]
    #text[ii.#align(center)[$display(lim_(x->a) c = c)$]]
]

=== One-Sided Limits

#block(
  fill: rgb("#57575710"),
  inset: 10pt,
  width: 100%,
  radius: 0pt
)[*Definition* \
    #line(length:100%, stroke: (thickness: 0.1pt))
    We define two types of *one-sided limits*

    _Limit from the left_: Let $f(x)$ be a function defined at all values in an open interval of the form $(c, a)$, and let $L$ be a real number. If the values of the function $f(x)$ approach the real number $L$ as the values of $x$ (where $x < a$) approach the number $a$, then we say that $L$ is the limit of $f(x)$ as $x$ approaches $a$ from the *left*. Expressed as,
    #align(center)[$display(lim_(x->a^-) f(x) = L)$]

    _Limit from the right_: Let $f(x)$ be a function defined at all values in an open interval of the from $(a, c)$, and let $L$ be a real number. If the values of the function $f(x)$ approach the real number $L$ as the values of $x$ (where $x > a$) approach the number $a$, then we say that $L$ is the limit of $f(x)$ as $x$ approaches $a$ from the *right*. Expressed as,
    #align(center)[$display(lim_(x->a^+) f(x) = L)$]
]

#line(length: 100%)

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 2.2]
] <Example-2.2>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Evaluating One-Sided Limits
]

#text(fill: rgb(0,0,0), size: 9pt)[
  $display(f(x) = cases(x + 1 & "if" x < 2, x^2 - 4 & "if" x >= 2))$. Evaluate $display(lim_(x->2^-) f(x))$ and $display(lim_(x->2^+) f(x))$.
  #figure(
  image("Assets/oneSidedGraph.jpg", width: 35%),
  caption: [
    #text(fill: rgb("#7d1e1e"), size: 9pt)[Different one-sided limits at $x = 2$.]
  ],
) <one-sided-graph>
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  $display(lim_(x->2^-) (x + 1)) = 2 + 1 = 3 quad quad display(lim_(x->2^+) (x^2 - 4)) = 4 - 4 = 0$
]

#block(
  fill: rgb("#57575710"),
  inset: 10pt,
  width: 100%,
  radius: 0pt
)[*Theorem (Two-Sided Limits)* \
    #line(length:100%, stroke: (thickness: 0.1pt))
    #align(center)[$display(lim_(x->a) f(x) = L) quad <=> quad display(lim_(x->a^-) f(x) = lim_(x->a^+) f(x) = L)$]
    Example 2.2: $3 != 0 =>$ $display(lim_(x->2) f(x))$ DNE.
]

#line(length: 100%)

=== Infinite Limits

#block(
  fill: rgb("#57575710"),
  inset: 10pt,
  width: 100%,
  radius: 0pt
)[*Definition* \
    #line(length:100%, stroke: (thickness: 0.1pt))
    $display(lim_(x->a^-) f(x) = +infinity)$: $f(x)$ increases without bound as $x -> a$ from the left. ($-infinity$: decreases without bound. $a^+$: from the right.)

    $display(lim_(x->a) f(x) = plus.minus infinity)$ only if both one-sided limits are the same $plus.minus infinity$.

    $infinity$ is not a number: an infinite limit DNE.
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 2.3]
] <Example-2.3>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Recognizing an Infinite Limit
]

#text(fill: rgb(0,0,0), size: 9pt)[
  Evaluate $display(lim_(x->0^-) 1/x)$, $display(lim_(x->0^+) 1/x)$, and $display(lim_(x->0) 1/x)$.
  #figure(
  image("Assets/reciprocalGraph.jpg", width: 35%),
  caption: [
    #text(fill: rgb("#7d1e1e"), size: 9pt)[$f(x) = 1/x$ near $x = 0$.]
  ],
) <reciprocal-graph>
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  $x -> 0^- => x < 0 => display(lim_(x->0^-) 1/x = -infinity)$

  $x -> 0^+ => x > 0 => display(lim_(x->0^+) 1/x = +infinity)$

  $-infinity != +infinity => display(lim_(x->0) 1/x)$ DNE
]

#line(length: 100%)

=== Vertical Asymptotes

#block(
  fill: rgb("#57575710"),
  inset: 10pt,
  width: 100%,
  radius: 0pt,
  breakable: false
)[*Definition* \
    #line(length:100%, stroke: (thickness: 0.1pt))
    $x = a$ is a *vertical asymptote* of $f$ if $display(lim_(x->a^-) f(x))$, $display(lim_(x->a^+) f(x))$, or $display(lim_(x->a) f(x))$ is $plus.minus infinity$.
]

#block(
  fill: rgb("#57575710"),
  inset: 10pt,
  width: 100%,
  radius: 0pt
)[*Theorem* ($n$ a positive integer) \
    #line(length:100%, stroke: (thickness: 0.1pt))
    $n$ even: $display(lim_(x->a) 1/(x - a)^n = +infinity) quad quad$ $n$ odd: $display(lim_(x->a^-) 1/(x - a)^n = -infinity), display(lim_(x->a^+) 1/(x - a)^n = +infinity)$
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 2.4]
] <Example-2.4>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Finding a Vertical Asymptote
]

#text(fill: rgb(0,0,0), size: 9pt)[
  Find the vertical asymptote of $display(f(x) = 1/(x + 2)^3)$.
  #figure(
  image("Assets/asymptoteGraph.jpg", width: 35%),
  caption: [
    #text(fill: rgb("#7d1e1e"), size: 9pt)[Vertical asymptote at $x = -2$.]
  ],
) <asymptote-graph>
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  $x + 2 = x - (-2) => a = -2, n = 3$ (odd)

  $display(lim_(x->-2^-) 1/(x + 2)^3 = -infinity), quad display(lim_(x->-2^+) 1/(x + 2)^3 = +infinity) => x = -2$
]

#line(length: 100%)

== Sec 2.3 The Limit Laws

#block(
  fill: rgb("#57575710"),
  inset: 10pt,
  width: 100%,
  radius: 0pt,
  breakable: false
)[*Limit Laws ($display(lim_(x->a) f(x) = L)$, $display(lim_(x->a) g(x) = M)$, $c$ constant)* \
    #line(length:100%, stroke: (thickness: 0.1pt))
    #table(columns: (auto, 1fr), stroke: none, inset: 4pt,
      [Sum/Difference], [$display(lim_(x->a) (f(x) plus.minus g(x)) = L plus.minus M)$],
      [Constant multiple], [$display(lim_(x->a) c f(x) = c L)$],
      [Product], [$display(lim_(x->a) f(x) g(x) = L M)$],
      [Quotient], [$display(lim_(x->a) f(x)/g(x) = L/M)$, $M != 0$],
      [Power], [$display(lim_(x->a) (f(x))^n = L^n)$],
      [Root], [$display(lim_(x->a) root(n, f(x)) = root(n, L))$, $L >= 0$ if $n$ even],
    )
]

#block(
  fill: rgb("#57575710"),
  inset: 10pt,
  width: 100%,
  radius: 0pt,
  breakable: false
)[*Direct Substitution* \
    #line(length:100%, stroke: (thickness: 0.1pt))
    Polynomial $p$: $display(lim_(x->a) p(x) = p(a))$. Rational $p/q$: $display(lim_(x->a) p(x)/q(x) = p(a)/q(a))$ if $q(a) != 0$.
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 2.5]
] <Example-2.5>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Direct Substitution
]

#text(fill: rgb(0,0,0), size: 9pt)[
  Evaluate $display(lim_(x->3) (2x^2 - 3x + 1)/(5x + 4))$.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
$display(lim_(x->3) (2x^2 - 3x + 1)/(5x + 4) = (2(9) - 9 + 1)/(15 + 4) = 10/19)$
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 2.6]
]) <Example-2.6>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Factor and Cancel
]

#text(fill: rgb(0,0,0), size: 9pt)[
  Evaluate $display(lim_(x->3) (x^2 - 9)/(x - 3))$.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
$display(lim_(x->3) ((x - 3)(x + 3))/(x - 3) = lim_(x->3) (x + 3)) = 6$
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 2.7]
] <Example-2.7>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Rationalize
]

#text(fill: rgb(0,0,0), size: 9pt)[
  Evaluate $display(lim_(x->-1) (sqrt(x + 2) - 1)/(x + 1))$.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
$display(lim_(x->-1) (sqrt(x + 2) - 1)/(x + 1) dot (sqrt(x + 2) + 1)/(sqrt(x + 2) + 1) = lim_(x->-1) (x + 1)/((x + 1)(sqrt(x + 2) + 1)) = lim_(x->-1) 1/(sqrt(x + 2) + 1) = 1/2)$
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 2.8]
] <Example-2.8>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Combine Fractions
]

#text(fill: rgb(0,0,0), size: 9pt)[
  Evaluate $display(lim_(x->1) (1/(x + 1) - 1/2)/(x - 1))$.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
$display(lim_(x->1) (2 - (x + 1))/(2(x + 1)(x - 1)) = lim_(x->1) (-(x - 1))/(2(x + 1)(x - 1)) = lim_(x->1) (-1)/(2(x + 1)) = -1/4)$
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 2.9]
] <Example-2.9>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Nonzero Over Zero
]

#text(fill: rgb(0,0,0), size: 9pt)[
  Evaluate $display(lim_(x->2^-) (x - 3)/(x^2 - 2x))$.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  $display((x - 3)/(x(x - 2)))$: numerator $-> -1$; $x -> 2^- => x(x - 2) -> 0^-$

  $=> display(lim_(x->2^-) (x - 3)/(x^2 - 2x) = (-1)/(0^-) = +infinity)$
]

=== Squeeze Theorem

#block(
  fill: rgb("#57575710"),
  inset: 10pt,
  width: 100%,
  radius: 0pt,
  breakable: false
)[*Theorem (Squeeze)* \
    #line(length:100%, stroke: (thickness: 0.1pt))
    #align(center)[$g(x) <= f(x) <= h(x)$ near $a$ and $display(lim_(x->a) g(x) = lim_(x->a) h(x) = L) quad => quad display(lim_(x->a) f(x) = L)$]
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 2.10]
] <Example-2.10>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Applying the Squeeze Theorem
]

#text(fill: rgb(0,0,0), size: 9pt)[
  Evaluate $display(lim_(x->0) x^2 cos(1/x))$.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  $-1 <= cos(1/x) <= 1 => -x^2 <= x^2 cos(1/x) <= x^2$

  $display(lim_(x->0) (-x^2) = lim_(x->0) x^2 = 0 => lim_(x->0) x^2 cos(1/x)) = 0$
]

#block(
  fill: rgb("#57575710"),
  inset: 10pt,
  width: 100%,
  radius: 0pt,
  breakable: false
)[*Trigonometric Limits* \
    #line(length:100%, stroke: (thickness: 0.1pt))
    #align(center)[$display(lim_(theta->0) (sin theta)/theta = 1) quad quad display(lim_(theta->0) (1 - cos theta)/theta = 0)$]
    Match the argument: $display(lim_(x->0) (sin 4x)/x = lim_(x->0) 4 dot (sin 4x)/(4x) = 4)$
]

#line(length: 100%)

== Sec 2.4 Continuity

#block(
  fill: rgb("#57575710"),
  inset: 10pt,
  width: 100%,
  radius: 0pt,
  breakable: false
)[*Definition* \
    #line(length:100%, stroke: (thickness: 0.1pt))
    $f$ is *continuous* at $a$ if:
    #h(1em) i. $f(a)$ is defined #h(2em) ii. $display(lim_(x->a) f(x))$ exists #h(2em) iii. $display(lim_(x->a) f(x) = f(a))$
]

#block(
  fill: rgb("#57575710"),
  inset: 10pt,
  width: 100%,
  radius: 0pt,
  breakable: false
)[*Types of Discontinuity* \
    #line(length:100%, stroke: (thickness: 0.1pt))
    #table(columns: (auto, 1fr), stroke: none, inset: 4pt,
      [*Removable*], [$display(lim_(x->a) f(x))$ exists, but $f(a)$ is undefined or $!= display(lim_(x->a) f(x))$],
      [*Jump*], [$display(lim_(x->a^-) f(x))$ and $display(lim_(x->a^+) f(x))$ exist, but are not equal],
      [*Infinite*], [$display(lim_(x->a^-) f(x))$ or $display(lim_(x->a^+) f(x))$ is $plus.minus infinity$],
    )
]

#figure(
  image("Assets/discontinuityGraph.jpg", width: 80%),
  caption: [
    #text(fill: rgb("#7d1e1e"), size: 9pt)[The three types of discontinuity at $x = 2$.]
  ],
) <discontinuity-graph>

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 2.11]
] <Example-2.11>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Classifying a Discontinuity
]

#text(fill: rgb(0,0,0), size: 9pt)[
  Classify the discontinuity of $display(f(x) = (x^2 - 4)/(x - 2))$ at $x = 2$.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  $display(f(2) = 0/0)$ (undefined)

  $display(lim_(x->2) ((x - 2)(x + 2))/(x - 2) = lim_(x->2) (x + 2)) = 4 =>$ removable
]

#block(
  fill: rgb("#57575710"),
  inset: 10pt,
  width: 100%,
  radius: 0pt,
  breakable: false
)[*Continuous Functions* \
    #line(length:100%, stroke: (thickness: 0.1pt))
    Polynomials, rational functions (on their domains), $sin x$, $cos x$, $e^x$, $root(n, x)$ (on their domains).

    Composition: $g$ continuous at $L$ and $display(lim_(x->a) f(x) = L) => display(lim_(x->a) g(f(x)) = g(L))$

    Continuous on an interval: continuous at every point (one-sided at closed endpoints).
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 2.12]
] <Example-2.12>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Making a Function Continuous
]

#text(fill: rgb(0,0,0), size: 9pt)[
  Find $k$ so $display(f(x) = cases(k x + 1 & "if" x < 2, x^2 & "if" x >= 2))$ is continuous at $x = 2$.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  $display(lim_(x->2^-) (k x + 1)) = 2k + 1, quad display(lim_(x->2^+) x^2) = 4 = f(2)$

  $2k + 1 = 4 => k = 3/2$
]

#block(
  fill: rgb("#57575710"),
  inset: 10pt,
  width: 100%,
  radius: 0pt,
  breakable: false
)[*Intermediate Value Theorem (IVT)* \
    #line(length:100%, stroke: (thickness: 0.1pt))
    #align(center)[$f$ continuous on $[a, b]$, $z$ between $f(a)$ and $f(b)$ $quad => quad exists c in (a, b)$ with $f(c) = z$]
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 2.13]
] <Example-2.13>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Using the IVT
]

#text(fill: rgb(0,0,0), size: 9pt)[
  Show $f(x) = x^3 + x - 1$ has a zero in $[0, 1]$.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  $f$ is a polynomial $=>$ continuous on $[0, 1]$

  $f(0) = -1 < 0, quad f(1) = 1 > 0 => exists c in (0, 1)$ with $f(c) = 0$
]

#line(length: 100%)

== Sec 2.5 The Precise Definition of a Limit

#block(
  fill: rgb("#57575710"),
  inset: 10pt,
  width: 100%,
  radius: 0pt,
  breakable: false
)[*Definition ($epsilon$–$delta$)* \
    #line(length:100%, stroke: (thickness: 0.1pt))
    #align(center)[$display(lim_(x->a) f(x) = L) quad <=> quad forall epsilon > 0, exists delta > 0: quad 0 < |x - a| < delta => |f(x) - L| < epsilon$]
    One-sided: replace $0 < |x - a| < delta$ with $0 < x - a < delta$ (right) or $0 < a - x < delta$ (left).
]

#block(
  fill: rgb("#57575710"),
  inset: 10pt,
  width: 100%,
  radius: 0pt,
  breakable: false
)[*Strategy* \
    #line(length:100%, stroke: (thickness: 0.1pt))
    1. Simplify $|f(x) - L| < epsilon$ into the form $|x - a| < (dots)$. #h(1fr) 2. Choose $delta$. #h(1fr) 3. Verify: $0 < |x - a| < delta => |f(x) - L| < epsilon$.
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 2.14]
] <Example-2.14>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Linear Function
]

#text(fill: rgb(0,0,0), size: 9pt)[
  Prove $display(lim_(x->1) (2x + 1) = 3)$.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  $|(2x + 1) - 3| = |2x - 2| = 2|x - 1| < epsilon <=> |x - 1| < epsilon/2 => delta = epsilon/2$

  Verify: $0 < |x - 1| < epsilon/2 => |(2x + 1) - 3| = 2|x - 1| < 2 dot epsilon/2 = epsilon$
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 2.15]
] <Example-2.15>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Quadratic Function
]

#text(fill: rgb(0,0,0), size: 9pt)[
  Prove $display(lim_(x->2) x^2 = 4)$.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  $|x^2 - 4| = |x - 2||x + 2|$

  Restrict $delta <= 1$: $|x - 2| < 1 => 1 < x < 3 => |x + 2| < 5 => |x^2 - 4| < 5|x - 2|$

  $5|x - 2| < epsilon <=> |x - 2| < epsilon/5 => delta = min(1, epsilon/5)$

  Verify: $0 < |x - 2| < delta => |x^2 - 4| < 5|x - 2| < 5 dot epsilon/5 = epsilon$
]

#pagebreak(weak: true)
#chap.update(3)
#counter(figure.where(kind: image)).update(0)
= Chapter 3 Derivatives
== Sec 3.1 Defining the Derivative

#block(
  fill: rgb("#57575710"),
  inset: 10pt,
  width: 100%,
  radius: 0pt,
  breakable: false
)[*Definition (Derivative at $a$)* \
    #line(length:100%, stroke: (thickness: 0.1pt))
    #align(center)[$display(f'(a) = lim_(x->a) (f(x) - f(a))/(x - a) = lim_(h->0) (f(a + h) - f(a))/h)$]
    $f'(a)$ = slope of the tangent line at $(a, f(a))$ = instantaneous rate of change at $a$.

    Tangent line: $y = f(a) + f'(a)(x - a)$
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 3.1]
] <Example-3.1>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Tangent Line
]

#text(fill: rgb(0,0,0), size: 9pt)[
  Find the tangent line to $f(x) = x^2 + x$ at $x = 1$.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  $f(1) = 2, quad f(1 + h) = (1 + h)^2 + (1 + h) = 2 + 3h + h^2$

  $display(f'(1) = lim_(h->0) (2 + 3h + h^2 - 2)/h = lim_(h->0) (h(3 + h))/h = lim_(h->0) (3 + h)) = 3$

  $y = 2 + 3(x - 1) => y = 3x - 1$
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 3.2]
] <Example-3.2>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Using the $x -> a$ Form
]

#text(fill: rgb(0,0,0), size: 9pt)[
  Find $f'(4)$ for $f(x) = sqrt(x)$.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
$display(f'(4) = lim_(x->4) (sqrt(x) - 2)/(x - 4) = lim_(x->4) (sqrt(x) - 2)/((sqrt(x) - 2)(sqrt(x) + 2)) = lim_(x->4) 1/(sqrt(x) + 2) = 1/4)$
]

#block(
  fill: rgb("#57575710"),
  inset: 10pt,
  width: 100%,
  radius: 0pt,
  breakable: false
)[*Velocity* \
    #line(length:100%, stroke: (thickness: 0.1pt))
    Position $s(t)$: instantaneous velocity $v(a) = s'(a)$.
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 3.3]
] <Example-3.3>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Instantaneous Velocity
]

#text(fill: rgb(0,0,0), size: 9pt)[
  $s(t) = 200 - 4.9t^2$ (Example 1.2). Find $v(5)$.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  $s(5 + h) = 200 - 4.9(25 + 10h + h^2) = 77.5 - 49h - 4.9h^2$

  $display(v(5) = lim_(h->0) (77.5 - 49h - 4.9h^2 - 77.5)/h = lim_(h->0) (-49 - 4.9h)) = -49$ m/s
]

#line(length: 100%)

#block(breakable: false)[
== Sec 3.2 The Derivative as a Function

#block(
  fill: rgb("#57575710"),
  inset: 10pt,
  width: 100%,
  radius: 0pt,
  breakable: false
)[*Definition* \
    #line(length:100%, stroke: (thickness: 0.1pt))
    #align(center)[$display(f'(x) = lim_(h->0) (f(x + h) - f(x))/h)$]
    Notation: $f'(x) = y' = display((d y)/(d x)) = display(d/(d x) f(x))$
]
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 3.4]
] <Example-3.4>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Polynomial
]

#text(fill: rgb(0,0,0), size: 9pt)[
  Find $f'(x)$ for $f(x) = x^2 - 2x$.
  #figure(
  image("Assets/derivativeGraph.jpg", width: 35%),
  caption: [
    #text(fill: rgb("#7d1e1e"), size: 9pt)[$f' < 0$ where $f$ decreases, $f' = 0$ at the minimum, $f' > 0$ where $f$ increases.]
  ],
) <derivative-graph>
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  $f(x + h) - f(x) = (x^2 + 2x h + h^2 - 2x - 2h) - (x^2 - 2x) = 2x h + h^2 - 2h$

  $display(f'(x) = lim_(h->0) (h(2x + h - 2))/h = lim_(h->0) (2x + h - 2)) = 2x - 2$
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 3.5]
] <Example-3.5>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Square Root
]

#text(fill: rgb(0,0,0), size: 9pt)[
  Find $f'(x)$ for $f(x) = sqrt(x)$.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
$display(f'(x) = lim_(h->0) (sqrt(x + h) - sqrt(x))/h dot (sqrt(x + h) + sqrt(x))/(sqrt(x + h) + sqrt(x)) = lim_(h->0) h/(h(sqrt(x + h) + sqrt(x))) = 1/(2 sqrt(x)))$
]

#block(
  fill: rgb("#57575710"),
  inset: 10pt,
  width: 100%,
  radius: 0pt,
  breakable: false
)[*Graph of $f'$* \
    #line(length:100%, stroke: (thickness: 0.1pt))
    $f' > 0 =>$ $f$ increasing #h(1fr) $f' < 0 =>$ $f$ decreasing #h(1fr) $f' = 0 =>$ horizontal tangent
]

#block(
  fill: rgb("#57575710"),
  inset: 10pt,
  width: 100%,
  radius: 0pt,
  breakable: false
)[*Differentiability* \
    #line(length:100%, stroke: (thickness: 0.1pt))
    Differentiable at $a$ $=>$ continuous at $a$. The converse is false.

    $f'(a)$ fails to exist at: a discontinuity, a corner ($|x|$ at $0$), a vertical tangent ($root(3, x)$ at $0$).
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 3.6]
] <Example-3.6>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  A Corner
]

#text(fill: rgb(0,0,0), size: 9pt)[
  Show $f(x) = |x|$ is not differentiable at $x = 0$.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  $display(lim_(h->0^+) abs(h)/h = lim_(h->0^+) h/h = 1)$, $quad display(lim_(h->0^-) abs(h)/h = lim_(h->0^-) (-h)/h = -1)$

  $1 != -1 => f'(0)$ DNE
]

#block(
  fill: rgb("#57575710"),
  inset: 10pt,
  width: 100%,
  radius: 0pt,
  breakable: false
)[*Higher-Order Derivatives* \
    #line(length:100%, stroke: (thickness: 0.1pt))
    $f''(x) = (f'(x))'$, #h(0.5em) $f'''(x)$, #h(0.5em) $f^((4))(x)$ #h(2em) Notation: $display((d^2 y)/(d x^2))$

    Position $s(t)$ $->$ velocity $v(t) = s'(t)$ $->$ acceleration $a(t) = v'(t) = s''(t)$
]

== Sec 3.3 Differentiation Rules

#block(
  fill: rgb("#57575710"),
  inset: 10pt,
  width: 100%,
  radius: 0pt,
  breakable: false,
)[*Differentiation Rules* ( $f$, $g$ differentiable, $c$ constant) \ 
    #line(length: 100%, stroke: (thickness: .1pt))
    #table(columns: (auto, 1fr), stroke: none, inset: 8pt,
      [Constant:], [$display(d/(d x) c = 0)$],
      [Power:], [$display(d/(d x) x^n = n x^(n - 1))$, $n$ any real number],
      [Sum/Difference:], [$(f plus.minus g)' = f' plus.minus g'$],
      [Constant multiple:], [$c dot f' = c f'$],
      [Product:], [$(f dot g)' = f'(g) + f(g')$],
      [Quotient:], [$display(f'/g') = (f'(g) - f(g'))/ g^2$, $g != 0$]
      )
      Rewrite roots and fractions as power *before* differentiating: $display(sqrt(x) = x^(1/2))$, $display(c/x^n = c x^(-n))$
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 3.7]
] <Example-3.7>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Power, Sum, and Constant Multiple Rules
]

#text(fill: rgb(0,0,0), size: 9pt)[
  Find $f'(x)$ for $f(x) = 3x^4 - 5x^2 + 7$.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  $f'(x) = 3(4x^3) - 5(2x) + 0 = 12x^3 - 10x$
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 3.8]
] <Example-3.8>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Product Rule
]

#text(fill: rgb(0,0,0), size: 9pt)[
  Find $f'(x)$ for $f(x) = (x^2 + 1)(2x - 3)$.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  $f'(x) = (2x)(2x - 3) + (x^2 + 1)(2) = 4x^2 - 6x + 2x^2 + 2 = 6x^2 - 6x + 2$
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 3.9]
] <Example-3.9>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Quotient Rule
]

#text(fill: rgb(0,0,0), size: 9pt)[
  Find $f'(x)$ for $display(f(x) = (5x^2)/(4x + 3))$.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  $display(f'(x) = ((10x)(4x + 3) - (5x^2)(4))/(4x + 3)^2 = (40x^2 + 30x - 20x^2)/(4x + 3)^2 = (20x^2 + 30x)/(4x + 3)^2)$
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 3.10]
] <Example-3.10>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Negative Exponent
]

#text(fill: rgb(0,0,0), size: 9pt)[
  Find $f'(x)$ for $display(f(x) = 6/x^2)$.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  $display(f(x) = 6x^(-2) => f'(x) = 6(-2)x^(-3) = -12/x^3)$
]

#line(length: 100%)

== Sec 3.4 Derivatives as Rates of Change

#block(
  fill: rgb("#57575710"),
  inset: 10pt,
  width: 100%,
  radius: 0pt,
  breakable: false
)[*Rates of Change* \
    #line(length:100%, stroke: (thickness: 0.1pt))
    #table(columns: (auto, 1fr), stroke: none, inset: 8pt,
      [Approximation], [$f(a + h) approx f(a) + f'(a) h$],
      [Motion], [$v(t) = s'(t)$, #h(0.5em) $a(t) = v'(t) = s''(t)$, #h(0.5em) speed $= |v(t)|$],
      [], [At rest: $v = 0$. #h(0.5em) Speeding up: $v$ and $a$ same sign. #h(0.5em) Slowing down: opposite signs.],
      [Marginal], [$"MC"(x) = C'(x) approx C(x + 1) - C(x)$ #h(0.5em) (same for revenue $R$ and profit $P$)],
    )
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 3.11]
] <Example-3.11>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Particle Motion
]

#text(fill: rgb(0,0,0), size: 9pt)[
  $s(t) = t^3 - 9t^2 + 24t$, $t >= 0$. Find $v(t)$, $a(t)$, and when the particle is at rest.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  $v(t) = 3t^2 - 18t + 24 = 3(t - 2)(t - 4), quad a(t) = 6t - 18$

  $v(t) = 0 => t = 2, t = 4$
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 3.12]
] <Example-3.12>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Marginal Cost
]

#text(fill: rgb(0,0,0), size: 9pt)[
  $C(x) = 0.01x^2 + 5x + 100$. Estimate the cost of producing the 101st item.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  $C'(x) = 0.02x + 5 => C'(100) = 2 + 5 = 7 => approx \$7$

  Check: $C(101) - C(100) = 7.01$
]

#line(length: 100%)

== Sec 3.5 Derivatives of Trigonometric Functions

#block(
  fill: rgb("#57575710"),
  inset: 10pt,
  width: 100%,
  radius: 0pt,
  breakable: false
)[*Trigonometric Derivatives* \
    #line(length:100%, stroke: (thickness: 0.1pt))
    #table(columns: (1fr, 1fr), stroke: none, inset: 8pt,
      [$display(d/(d x) sin x = cos x)$], [$display(d/(d x) cos x = -sin x)$],
      [$display(d/(d x) tan x = sec^2 x)$], [$display(d/(d x) cot x = -csc^2 x)$],
      [$display(d/(d x) sec x = sec x tan x)$], [$display(d/(d x) csc x = -csc x cot x)$],
    )
    "co-" functions ($cos$, $cot$, $csc$) have a negative derivative. Derivatives of $sin x$ repeat every 4: $sin -> cos -> -sin -> -cos -> sin$.
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 3.13]
] <Example-3.13>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Product with a Trig Function
]

#text(fill: rgb(0,0,0), size: 9pt)[
  Find $f'(x)$ for $f(x) = x^2 sin x$.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  $f'(x) = 2x sin x + x^2 cos x$
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 3.14]
] <Example-3.14>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Deriving $d/(d x) tan x$
]

#text(fill: rgb(0,0,0), size: 9pt)[
  Show $display(d/(d x) tan x = sec^2 x)$.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  $display(d/(d x) (sin x)/(cos x) = (cos x cos x - sin x (-sin x))/(cos^2 x) = (cos^2 x + sin^2 x)/(cos^2 x) = 1/(cos^2 x) = sec^2 x)$
]

#line(length: 100%)

== Sec 3.6 The Chain Rule

#block(
  fill: rgb("#57575710"),
  inset: 10pt,
  width: 100%,
  radius: 0pt,
  breakable: false
)[*Chain Rule* \
    #line(length:100%, stroke: (thickness: 0.1pt))
    #align(center)[$display(d/(d x) f(g(x)) = f'(g(x)) g'(x)) quad quad display((d y)/(d x) = (d y)/(d u) dot (d u)/(d x))$]
    Power–chain: $display(d/(d x) [g(x)]^n = n [g(x)]^(n - 1) g'(x))$

    Three functions: $display(d/(d x) f(g(h(x))) = f'(g(h(x))) g'(h(x)) h'(x))$

    Work outside → in: differentiate the outer function, keep the inside, multiply by the derivative of the inside.
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 3.15]
] <Example-3.15>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Power–Chain Rule
]

#text(fill: rgb(0,0,0), size: 9pt)[
  Find $f'(x)$ for $f(x) = (3x^2 + 1)^5$.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  $f'(x) = 5(3x^2 + 1)^4 dot 6x = 30x(3x^2 + 1)^4$
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 3.16]
] <Example-3.16>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Trig Composition
]

#text(fill: rgb(0,0,0), size: 9pt)[
  Find $f'(x)$ for $f(x) = sin(x^3)$.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  $f'(x) = cos(x^3) dot 3x^2 = 3x^2 cos(x^3)$
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 3.17]
] <Example-3.17>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Three Layers
]

#text(fill: rgb(0,0,0), size: 9pt)[
  Find $f'(x)$ for $f(x) = cos^2(4x) = [cos(4x)]^2$.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  $f'(x) = 2cos(4x) dot (-sin(4x)) dot 4 = -8 sin(4x) cos(4x)$
]

#line(length: 100%)

== Sec 3.7 Derivatives of Inverse Functions

#block(
  fill: rgb("#57575710"),
  inset: 10pt,
  width: 100%,
  radius: 0pt,
  breakable: false
)[*Inverse Function Theorem* \
    #line(length:100%, stroke: (thickness: 0.1pt))
    #align(center)[$display((f^(-1))'(x) = 1/(f'(f^(-1)(x))))$, #h(0.5em) provided $f'(f^(-1)(x)) != 0$]
    Rational powers: $display(d/(d x) x^(m/n) = m/n x^(m/n - 1))$
]

#block(
  fill: rgb("#57575710"),
  inset: 10pt,
  width: 100%,
  radius: 0pt,
  breakable: false
)[*Inverse Trigonometric Derivatives* \
    #line(length:100%, stroke: (thickness: 0.1pt))
    #table(columns: (1fr, 1fr), stroke: none, inset: 4pt,
      [$display(d/(d x) arcsin x = 1/sqrt(1 - x^2))$], [$display(d/(d x) arccos x = -1/sqrt(1 - x^2))$],
      [$display(d/(d x) arctan x = 1/(1 + x^2))$], [$display(d/(d x) op("arccot") x = -1/(1 + x^2))$],
      [$display(d/(d x) op("arcsec") x = 1/(|x| sqrt(x^2 - 1)))$], [$display(d/(d x) op("arccsc") x = -1/(|x| sqrt(x^2 - 1)))$],
    )
    With chain rule: replace $x$ with $g(x)$ and multiply by $g'(x)$.
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 3.18]
] <Example-3.18>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Inverse Function Theorem
]

#text(fill: rgb(0,0,0), size: 9pt)[
  $f(x) = x^3 + x$. Find $(f^(-1))'(2)$.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  $f(1) = 2 => f^(-1)(2) = 1, quad f'(x) = 3x^2 + 1 => f'(1) = 4$

  $display((f^(-1))'(2) = 1/(f'(1)) = 1/4)$
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 3.19]
] <Example-3.19>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Inverse Tangent with Chain Rule
]

#text(fill: rgb(0,0,0), size: 9pt)[
  Find $f'(x)$ for $f(x) = arctan(x^2)$.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  $display(f'(x) = 1/(1 + (x^2)^2) dot 2x = (2x)/(1 + x^4))$
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 3.20]
] <Example-3.20>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Inverse Sine with Chain Rule
]

#text(fill: rgb(0,0,0), size: 9pt)[
  Find $f'(x)$ for $f(x) = arcsin(3x)$.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  $display(f'(x) = 1/sqrt(1 - (3x)^2) dot 3 = 3/sqrt(1 - 9x^2))$
]

#line(length: 100%)

== Sec 3.8 Implicit Differentiation

#block(
  fill: rgb("#57575710"),
  inset: 10pt,
  width: 100%,
  radius: 0pt,
  breakable: false
)[*Strategy* \
    #line(length:100%, stroke: (thickness: 0.1pt))
    1. Differentiate both sides with respect to $x$; each $y$ term gets a factor $display((d y)/(d x))$ (chain rule).

    2. Move all $display((d y)/(d x))$ terms to one side. #h(1fr) 3. Factor out $display((d y)/(d x))$ and solve.
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 3.21]
] <Example-3.21>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Tangent Line to a Circle
]

#text(fill: rgb(0,0,0), size: 9pt)[
  Find the tangent line to $x^2 + y^2 = 25$ at $(3, -4)$.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  $display(2x + 2y (d y)/(d x) = 0 => (d y)/(d x) = -x/y)$

  $display((d y)/(d x) |_((3, -4)) = -3/(-4) = 3/4)$

  $display(y + 4 = 3/4 (x - 3) => y = 3/4 x - 25/4)$
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 3.22]
] <Example-3.22>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Solving for $d y \/ d x$
]

#text(fill: rgb(0,0,0), size: 9pt)[
  Find $display((d y)/(d x))$ for $x^3 sin y + y = 4x + 3$.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  $display(3x^2 sin y + x^3 cos y (d y)/(d x) + (d y)/(d x) = 4)$

  $display((d y)/(d x)(x^3 cos y + 1) = 4 - 3x^2 sin y => (d y)/(d x) = (4 - 3x^2 sin y)/(x^3 cos y + 1))$
]

#line(length: 100%)

== Sec 3.9 Derivatives of Exponential and Logarithmic Functions

#block(
  fill: rgb("#57575710"),
  inset: 10pt,
  width: 100%,
  radius: 0pt,
  breakable: false
)[*Exponential and Logarithmic Derivatives* ($a > 0$, $a != 1$) \
    #line(length:100%, stroke: (thickness: 0.1pt))
    #table(columns: (1fr, 1fr), stroke: none, inset: 4pt,
      [$display(d/(d x) e^x = e^x)$], [$display(d/(d x) e^(g(x)) = e^(g(x)) g'(x))$],
      [$display(d/(d x) a^x = a^x ln a)$], [$display(d/(d x) a^(g(x)) = a^(g(x)) ln a dot g'(x))$],
      [$display(d/(d x) ln|x| = 1/x)$], [$display(d/(d x) ln g(x) = (g'(x))/(g(x)))$],
      [$display(d/(d x) log_a x = 1/(x ln a))$], [$display(d/(d x) log_a g(x) = (g'(x))/(g(x) ln a))$],
    )
    Expand logs first: $ln(A B) = ln A + ln B$, #h(0.5em) $ln(A/B) = ln A - ln B$, #h(0.5em) $ln A^n = n ln A$
]

#block(
  fill: rgb("#57575710"),
  inset: 10pt,
  width: 100%,
  radius: 0pt,
  breakable: false
)

[*Logarithmic Differentiation* (use for $f(x)^(g(x))$ or messy products/quotients) \
    #line(length:100%, stroke: (thickness: 0.1pt))
    1. $ln y = ln f(x)$ #h(1fr) 2. Expand with log properties #h(1fr) 3. Differentiate: $display((y')/y = dots)$ #h(1fr) 4. $y' = y(dots)$, substitute $y$
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 3.23]
] <Example-3.23>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Natural Exponential
]

#text(fill: rgb(0,0,0), size: 9pt)[
  Find $f'(x)$ for $f(x) = x e^(3x)$.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  $f'(x) = (1)e^(3x) + x(3e^(3x)) = e^(3x)(1 + 3x)$
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 3.24]
] <Example-3.24>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Natural Logarithm
]

#text(fill: rgb(0,0,0), size: 9pt)[
  Find $f'(x)$ for $f(x) = ln(x^2 + 1)$.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  $display(f'(x) = (2x)/(x^2 + 1))$
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 3.25]
] <Example-3.25>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  General Base
]

#text(fill: rgb(0,0,0), size: 9pt)[
  Find $f'(x)$ for a. $f(x) = 3^(x^2)$ #h(2em) b. $f(x) = log_2(5x)$.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  a. $f'(x) = 3^(x^2) ln 3 dot 2x = 2x ln 3 dot 3^(x^2)$

  b. $display(f'(x) = 5/(5x ln 2) = 1/(x ln 2))$
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 3.26]
] <Example-3.26>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Variable Base and Exponent
]

#text(fill: rgb(0,0,0), size: 9pt)[
  Find $y'$ for $y = x^x$.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  $ln y = x ln x => display((y')/y = ln x + x dot 1/x = ln x + 1) => y' = x^x (ln x + 1)$
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 3.27]
] <Example-3.27>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Products and Quotients
]

#text(fill: rgb(0,0,0), size: 9pt)[
  Find $y'$ for $display(y = (x^2 sqrt(x + 1))/(x - 3)^4)$.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  $display(ln y = 2 ln x + 1/2 ln(x + 1) - 4 ln(x - 3))$

  $display((y')/y = 2/x + 1/(2(x + 1)) - 4/(x - 3) => y' = (x^2 sqrt(x + 1))/(x - 3)^4 (2/x + 1/(2(x + 1)) - 4/(x - 3)))$
]

#pagebreak(weak: true)
#chap.update(4)
#counter(figure.where(kind: image)).update(0)
= Chapter 4 Applications of Derivatives
== sec 4.1 Related Rates

#block(
  fill: rgb("#57575710"),
  inset: 10pt,
  width: 100%,
  radius: 0pt,
  breakable: false
)[*Strategy* \
  #line(length:100%, stroke: (thickness: 0.1pt))
  1. Draw and label a picture. Assign variables to quanitites that change with $t$.
  
  2. Write the given rate(s) and the unknown rate as derivatives: e.g $display((d V) / (d t) 3)$, find $display((d r)/(d t))$
  
  3. Write an equation relating the variables (geometry, Pythagorean theorem, similar triangles, trig).
  
  4. Differentiate both sides implicitly with respect to $t$ chain rule.

  5. Substitute known values *after* differentiating, the solve for the unknown rate.
]

#block(inset: 5pt, width: auto, radius: 0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0, 0, 0))[Example]
] <Example-4.1> 

#text(fill: rgb("7d1e1e"), size: 9pt, weight: "bold")[
  Inflating a Balloon
]

#text(fill: rgb(0,0,0), size: 9pt)[
  Air is pumped into a spherical balloon at $3$ cm#super[3]/s. Find the rate the radius increases when $r = 3$ cm.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  $display(V = 4/3 pi r^3 => (d V)/(d t) = 4 pi r^2 (d r)/(d t))$

  $display(3 = 4 pi (3)^2 (d r)/(d t) => (d r)/(d t) = 3/(36 pi) = 1/(12 pi))$ cm/s
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 4.2]
] <Example-4.2>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Sliding Ladder
]

#text(fill: rgb(0,0,0), size: 9pt)[
  A $10$ ft ladder leans against a wall. The bottom slides away at $2$ ft/s. How fast is the top sliding down when the bottom is $6$ ft from the wall?
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  $display(x^2 + y^2 = 100 => 2x (d x)/(d t) + 2y (d y)/(d t) = 0)$

  $x = 6 => y = sqrt(100 - 36) = 8$

  $display(6(2) + 8 (d y)/(d t) = 0 => (d y)/(d t) = -3/2)$ ft/s $quad$ (top slides down at $3/2$ ft/s)
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 4.3]
] <Example-4.3>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Filling a Conical Tank
]

#text(fill: rgb(0,0,0), size: 9pt)[
  An inverted cone has top radius $2$ m and height $4$ m. Water flows in at $2$ m#super[3]/min. Find the rate the water level rises when $h = 3$ m.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  Similar triangles: $display(r/h = 2/4 => r = h/2)$

  $display(V = 1/3 pi r^2 h = 1/3 pi (h/2)^2 h = (pi h^3)/12 => (d V)/(d t) = (pi h^2)/4 (d h)/(d t))$

  $display(2 = (pi (3)^2)/4 (d h)/(d t) => (d h)/(d t) = 8/(9 pi))$ m/min
]

#line(length: 100%)

== Sec 4.2 Linear Approximations and Differentials

#block(
  fill: rgb("#57575710"),
  inset: 10pt,
  width: 100%,
  radius: 0pt,
  breakable: false
)[*Definition (Linear Approximation)* \
    #line(length:100%, stroke: (thickness: 0.1pt))
    #align(center)[$L(x) = f(a) + f'(a)(x - a) quad quad f(x) approx L(x)$ for $x$ near $a$]
    $L(x)$ is the tangent line at $a$ (the *linearization* of $f$ at $a$). Choose $a$ near $x$ where $f(a)$ is easy to compute.
]

#block(
  fill: rgb("#57575710"),
  inset: 10pt,
  width: 100%,
  radius: 0pt,
  breakable: false
)[*Differentials* \
    #line(length:100%, stroke: (thickness: 0.1pt))
    #align(center)[$d y = f'(x) d x quad quad Delta y = f(x + d x) - f(x) approx d y$]
    #table(columns: (auto, 1fr), stroke: none, inset: 4pt,
      [Absolute error], [$Delta q approx d q$],
      [Relative error], [$display((d q)/q)$],
      [Percentage error], [$display((d q)/q dot 100%)$],
    )
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 4.4]
] <Example-4.4>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Linear Approximation of $sqrt(x)$
]

#text(fill: rgb(0,0,0), size: 9pt)[
  Find the linear approximation of $f(x) = sqrt(x)$ at $x = 9$ and estimate $sqrt(9.1)$.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\

#text(fill: rgb(0,0,0), size: 9pt)[
  $display(f(9) = 3 quad f'(x) = 1/(2 sqrt(x)) => f'(9) = 1/6)$

  $display(L(x) = 3 + 1/6 (x - 9))$

  $display(sqrt(9.1) approx L(9.1) = 3 + 0.1/6 approx 3.0167)$
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 4.5]
] <Example-4.5>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Approximating Change with Differentials
]

#text(fill: rgb(0,0,0), size: 9pt)[
  $y = x^2 + 2x$. Compute $Delta y$ and $d y$ at $x = 3$ with $d x = 0.1$.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  $Delta y = f(3.1) - f(3) = (9.61 + 6.2) - (9 + 6) = 0.81$

  $d y = (2x + 2) d x = (8)(0.1) = 0.8$
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 4.6]
] <Example-4.6>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Propagated Error
]

#text(fill: rgb(0,0,0), size: 9pt)[
  A circle's radius is measured as $5$ cm with error $plus.minus 0.1$ cm. Estimate the error and percentage error in the area.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  $A = pi r^2 => d A = 2 pi r d r = 2 pi (5)(0.1) = pi approx 3.14$ cm#super[2]

  $display((d A)/A = pi/(25 pi) = 0.04 => 4%)$
]

#line(length: 100%)

== Sec 4.3 Maxima and Minima

#block(
  fill: rgb("#57575710"),
  inset: 10pt,
  width: 100%,
  radius: 0pt,
  breakable: false
)[*Definition* \
    #line(length:100%, stroke: (thickness: 0.1pt))
    #table(columns: (auto, 1fr), stroke: none, inset: 4pt,
      [Absolute max], [$f(c) >= f(x)$ for all $x$ in the domain (absolute min: $f(c) <= f(x)$)],
      [Local max], [$f(c) >= f(x)$ for all $x$ in an open interval containing $c$ (local min: $<=$)],
      [Critical point], [$c$ in the domain of $f$ with $f'(c) = 0$ or $f'(c)$ undefined],
    )
]

#block(
  fill: rgb("#57575710"),
  inset: 10pt,
  width: 100%,
  radius: 0pt,
  breakable: false
)[*Theorems* \
    #line(length:100%, stroke: (thickness: 0.1pt))
    *Extreme Value Theorem:* $f$ continuous on $[a, b]$ $=>$ $f$ has an absolute max and an absolute min on $[a, b]$.

    *Fermat's Theorem:* $f$ has a local extremum at $c$ and $f'(c)$ exists $=>$ $f'(c) = 0$. Local extrema occur only at critical points.
]

#block(
  fill: rgb("#57575710"),
  inset: 10pt,
  width: 100%,
  radius: 0pt,
  breakable: false
)[*Strategy (Closed Interval Method)* \
    #line(length:100%, stroke: (thickness: 0.1pt))
    1. Find critical points in $(a, b)$; evaluate $f$ at each. #h(1fr) 2. Evaluate $f(a)$ and $f(b)$. #h(1fr) 3. Largest = abs max, smallest = abs min.
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 4.7]
] <Example-4.7>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Absolute Extrema on a Closed Interval
]

#text(fill: rgb(0,0,0), size: 9pt)[
  Find the absolute extrema of $f(x) = x^3 - 3x^2 - 9x + 1$ on $[-2, 4]$.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  $f'(x) = 3x^2 - 6x - 9 = 3(x - 3)(x + 1) = 0 => x = -1, x = 3$

  $f(-2) = -1, quad f(-1) = 6, quad f(3) = -26, quad f(4) = -19$

  Absolute max $6$ at $x = -1$; absolute min $-26$ at $x = 3$
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 4.8]
] <Example-4.8>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Critical Point Where $f'$ Is Undefined
]

#text(fill: rgb(0,0,0), size: 9pt)[
  Find the absolute extrema of $f(x) = x^(2\/3)$ on $[-1, 8]$.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  $display(f'(x) = 2/(3 root(3, x)))$: never $0$, undefined at $x = 0$

  $f(-1) = 1, quad f(0) = 0, quad f(8) = 4$

  Absolute max $4$ at $x = 8$; absolute min $0$ at $x = 0$
]

#line(length: 100%)

== Sec 4.4 The Mean Value Theorem

#block(
  fill: rgb("#57575710"),
  inset: 10pt,
  width: 100%,
  radius: 0pt,
  breakable: false
)[*Theorems* ($f$ continuous on $[a, b]$, differentiable on $(a, b)$) \
    #line(length:100%, stroke: (thickness: 0.1pt))
    *Rolle's Theorem:* $f(a) = f(b) quad => quad exists c in (a, b)$ with $f'(c) = 0$

    *Mean Value Theorem:* #h(0.5em) $display(exists c in (a, b): quad f'(c) = (f(b) - f(a))/(b - a))$

    Tangent slope at $c$ = secant slope over $[a, b]$ (instantaneous rate = average rate).
]

#block(
  fill: rgb("#57575710"),
  inset: 10pt,
  width: 100%,
  radius: 0pt,
  breakable: false
)[*Corollaries* (on an interval $I$) \
    #line(length:100%, stroke: (thickness: 0.1pt))
    #table(columns: (1fr, 1fr), stroke: none, inset: 4pt,
      [$f'(x) = 0 => f$ constant], [$f'(x) = g'(x) => f(x) = g(x) + C$],
      [$f'(x) > 0 => f$ increasing], [$f'(x) < 0 => f$ decreasing],
    )
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 4.9]
] <Example-4.9>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Rolle's Theorem
]

#text(fill: rgb(0,0,0), size: 9pt)[
  Verify Rolle's Theorem for $f(x) = x^2 - 4x$ on $[0, 4]$ and find $c$.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  Polynomial $=>$ continuous and differentiable. $f(0) = 0 = f(4)$

  $f'(c) = 2c - 4 = 0 => c = 2 in (0, 4)$
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 4.10]
] <Example-4.10>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Mean Value Theorem
]

#text(fill: rgb(0,0,0), size: 9pt)[
  Find $c$ satisfying the MVT for $f(x) = sqrt(x)$ on $[0, 9]$.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  $display((f(9) - f(0))/(9 - 0) = (3 - 0)/9 = 1/3)$

  $display(1/(2 sqrt(c)) = 1/3 => sqrt(c) = 3/2 => c = 9/4 in (0, 9))$
]

#line(length: 100%)

== Sec 4.5 Derivatives and the Shape of a Graph

#block(
  fill: rgb("#57575710"),
  inset: 10pt,
  width: 100%,
  radius: 0pt,
  breakable: false
)[*First Derivative Test* ($c$ a critical point) \
    #line(length:100%, stroke: (thickness: 0.1pt))
    $f'$ changes $+ -> -$ at $c$ $=>$ local max #h(1fr) $f'$ changes $- -> +$ at $c$ $=>$ local min #h(1fr) no sign change $=>$ neither
]

#block(
  fill: rgb("#57575710"),
  inset: 10pt,
  width: 100%,
  radius: 0pt,
  breakable: false
)[*Concavity* \
    #line(length:100%, stroke: (thickness: 0.1pt))
    $f'' > 0 =>$ concave up ($f'$ increasing) #h(1fr) $f'' < 0 =>$ concave down ($f'$ decreasing)

    *Inflection point:* $f$ continuous at $c$ and concavity changes at $c$. Candidates: $f''(c) = 0$ or $f''(c)$ undefined.
]

#block(
  fill: rgb("#57575710"),
  inset: 10pt,
  width: 100%,
  radius: 0pt,
  breakable: false
)[*Second Derivative Test* ($f'(c) = 0$) \
    #line(length:100%, stroke: (thickness: 0.1pt))
    $f''(c) > 0 =>$ local min #h(1fr) $f''(c) < 0 =>$ local max #h(1fr) $f''(c) = 0 =>$ inconclusive (use the first derivative test)
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 4.11]
] <Example-4.11>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  First Derivative Test
]

#text(fill: rgb(0,0,0), size: 9pt)[
  Find the intervals of increase/decrease and local extrema of $f(x) = x^3 - 3x^2 + 1$.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  $f'(x) = 3x^2 - 6x = 3x(x - 2) = 0 => x = 0, x = 2$

  #table(columns: 4, stroke: 0.1pt, inset: 4pt, align: center,
    [Interval], [$(-infinity, 0)$], [$(0, 2)$], [$(2, infinity)$],
    [Sign of $f'$], [$+$], [$-$], [$+$],
    [$f$], [increasing], [decreasing], [increasing],
  )

  Local max $f(0) = 1$; local min $f(2) = 8 - 12 + 1 = -3$
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 4.12]
] <Example-4.12>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Concavity and Inflection Points
]

#text(fill: rgb(0,0,0), size: 9pt)[
  Find the intervals of concavity and inflection points of $f(x) = x^3 - 3x^2 + 1$.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  $f''(x) = 6x - 6 = 0 => x = 1$

  #table(columns: 3, stroke: 0.1pt, inset: 4pt, align: center,
    [Interval], [$(-infinity, 1)$], [$(1, infinity)$],
    [Sign of $f''$], [$-$], [$+$],
    [$f$], [concave down], [concave up],
  )

  Inflection point: $(1, f(1)) = (1, -1)$
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 4.13]
] <Example-4.13>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Second Derivative Test
]

#text(fill: rgb(0,0,0), size: 9pt)[
  Classify the critical points of $f(x) = x^4 - 8x^2$.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  $f'(x) = 4x^3 - 16x = 4x(x - 2)(x + 2) = 0 => x = 0, plus.minus 2$

  $f''(x) = 12x^2 - 16$

  $f''(0) = -16 < 0 =>$ local max $f(0) = 0$

  $f''(plus.minus 2) = 32 > 0 =>$ local min $f(plus.minus 2) = 16 - 32 = -16$
]

#line(length: 100%)

== Sec 4.6 Limits at Infinity and Asymptotes

#block(
  fill: rgb("#57575710"),
  inset: 10pt,
  width: 100%,
  radius: 0pt,
  breakable: false
)[*Definition* \
    #line(length:100%, stroke: (thickness: 0.1pt))
    $display(lim_(x->infinity) f(x) = L)$ or $display(lim_(x->-infinity) f(x) = L) quad => quad y = L$ is a *horizontal asymptote* of $f$.

    $display(lim_(x->infinity) (f(x) - (m x + b)) = 0) quad => quad y = m x + b$ is an *oblique asymptote* of $f$.
]

#block(
  fill: rgb("#57575710"),
  inset: 10pt,
  width: 100%,
  radius: 0pt,
  breakable: false
)[*Key Limits at Infinity* ($n > 0$) \
    #line(length:100%, stroke: (thickness: 0.1pt))
    #table(columns: (1fr, 1fr), stroke: none, inset: 8pt,
      [$display(lim_(x->plus.minus infinity) 1/x^n = 0)$], [$display(lim_(x->infinity) e^x = infinity), quad display(lim_(x->-infinity) e^x = 0)$],
      [$display(lim_(x->infinity) ln x = infinity)$], [$display(lim_(x->plus.minus infinity) arctan x = plus.minus pi/2)$],
    )
]

#block(
  fill: rgb("#57575710"),
  inset: 10pt,
  width: 100%,
  radius: 0pt,
  breakable: false
)[*Rational Functions* $display(f(x) = p(x)/q(x))$, $deg p = n$, $deg q = m$ \
    #line(length:100%, stroke: (thickness: 0.1pt))
    #table(columns: (auto, 1fr), stroke: none, inset: 4pt,
      [$n < m$], [$y = 0$],
      [$n = m$], [$y = $ (leading coefficient of $p$) / (leading coefficient of $q$)],
      [$n = m + 1$], [No horizontal asymptote; oblique asymptote = quotient from long division],
      [$n > m$], [$display(lim_(x->plus.minus infinity) f(x) = plus.minus infinity)$],
    )
    Strategy: divide numerator and denominator by the highest power of $x$ in the denominator. $sqrt(x^2) = |x|$; for $x -> -infinity$, $|x| = -x$.
]

#block(
  fill: rgb("#57575710"),
  inset: 10pt,
  width: 100%,
  radius: 0pt,
  breakable: false
)[*Strategy (Curve Sketching)* \
    #line(length:100%, stroke: (thickness: 0.1pt))
    1. Domain #h(1fr) 2. Intercepts #h(1fr) 3. Vertical, horizontal, oblique asymptotes #h(1fr) 4. $f'$: increase/decrease, local extrema #h(1fr) 5. $f''$: concavity, inflection points
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 4.14]
] <Example-4.14>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Rational Function
]

#text(fill: rgb(0,0,0), size: 9pt)[
  Evaluate $display(lim_(x->infinity) (3x^2 - 2x + 1)/(5x^2 + 4))$.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  $display(lim_(x->infinity) (3 - 2/x + 1/x^2)/(5 + 4/x^2) = (3 - 0 + 0)/(5 + 0) = 3/5 => y = 3/5)$
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 4.15]
] <Example-4.15>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Square Root as $x -> -infinity$
]

#text(fill: rgb(0,0,0), size: 9pt)[
  Evaluate $display(lim_(x->-infinity) (2x + 1)/sqrt(4x^2 + 1))$.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  $x < 0 => sqrt(4x^2 + 1) = |x| sqrt(4 + 1/x^2) = -x sqrt(4 + 1/x^2)$

  $display(lim_(x->-infinity) (2x + 1)/(-x sqrt(4 + 1/x^2)) = lim_(x->-infinity) (2 + 1/x)/(-sqrt(4 + 1/x^2)) = 2/(-2) = -1)$
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 4.16]
] <Example-4.16>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Oblique Asymptote
]

#text(fill: rgb(0,0,0), size: 9pt)[
  Find all asymptotes of $display(f(x) = (x^2 + 3x + 1)/(x + 1))$.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  Long division: $display(f(x) = x + 2 - 1/(x + 1))$

  $display(lim_(x->plus.minus infinity) (f(x) - (x + 2)) = lim_(x->plus.minus infinity) (-1)/(x + 1) = 0 =>)$ oblique asymptote $y = x + 2$

  $x = -1$: numerator $= -1 != 0 =>$ vertical asymptote $x = -1$
]

#line(length: 100%)

== Sec 4.7 Applied Optimization Problems

#block(
  fill: rgb("#57575710"),
  inset: 10pt,
  width: 100%,
  radius: 0pt,
  breakable: false
)[*Strategy* \
    #line(length:100%, stroke: (thickness: 0.1pt))
    1. Draw and label a picture; assign variables.

    2. Write the *objective function* (the quantity to maximize/minimize).

    3. Use the *constraint* equation to write the objective in one variable.

    4. Find the domain of the objective.

    5. Find critical points. Closed interval: compare with endpoints. Open interval: use the first or second derivative test.
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 4.17]
] <Example-4.17>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Maximizing Area
]

#text(fill: rgb(0,0,0), size: 9pt)[
  $100$ ft of fencing encloses a rectangle. Find the dimensions that maximize the area.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  Constraint: $2x + 2y = 100 => y = 50 - x$

  $A(x) = x(50 - x) = 50x - x^2, quad 0 <= x <= 50$

  $A'(x) = 50 - 2x = 0 => x = 25$

  $A(0) = 0, quad A(25) = 625, quad A(50) = 0 => 25$ ft $times 25$ ft, $A = 625$ ft#super[2]
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 4.18]
] <Example-4.18>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Maximizing Volume of an Open Box
]

#text(fill: rgb(0,0,0), size: 9pt)[
  Squares of side $x$ are cut from the corners of a $24$ in $times 24$ in sheet and the sides folded up. Maximize the volume.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  $V(x) = x(24 - 2x)^2, quad 0 <= x <= 12$

  $V'(x) = (24 - 2x)^2 + x dot 2(24 - 2x)(-2) = (24 - 2x)(24 - 6x) = 0 => x = 12, x = 4$

  $V(0) = 0, quad V(4) = 4(16)^2 = 1024, quad V(12) = 0 => x = 4$ in, $V = 1024$ in#super[3]
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 4.19]
] <Example-4.19>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Minimizing Surface Area
]

#text(fill: rgb(0,0,0), size: 9pt)[
  A closed cylindrical can holds $1000$ cm#super[3]. Find $r$ and $h$ that minimize the surface area.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  Constraint: $display(pi r^2 h = 1000 => h = 1000/(pi r^2))$

  $display(S(r) = 2 pi r^2 + 2 pi r h = 2 pi r^2 + 2000/r quad r > 0)$

  $display(S'(r) = 4 pi r - 2000/r^2 = 0 => r^3 = 500/pi => r = root(3, 500/pi) approx 5.42)$ cm

  $display(S''(r) = 4 pi + 4000/r^3 > 0 =>)$ min $quad display(h = 1000/(pi r^2) = 2 r approx 10.84)$ cm
]

#line(length: 100%)

== Sec 4.8 L'Hôpital's Rule

#block(
  fill: rgb("#57575710"),
  inset: 10pt,
  width: 100%,
  radius: 0pt,
  breakable: false
)[*L'Hôpital's Rule* \
    #line(length:100%, stroke: (thickness: 0.1pt))
    If $display(lim_(x->a) f(x)/g(x))$ has the form $display(0/0)$ or $display((plus.minus infinity)/(plus.minus infinity))$, then
    #align(center)[$display(lim_(x->a) f(x)/g(x) = lim_(x->a) (f'(x))/(g'(x)))$]
    Holds for $a = plus.minus infinity$ and one-sided limits. Differentiate numerator and denominator *separately* (not the quotient rule). Verify the form before each application.
]

#block(
  fill: rgb("#57575710"),
  inset: 10pt,
  width: 100%,
  radius: 0pt,
  breakable: false
)[*Other Indeterminate Forms* \
    #line(length:100%, stroke: (thickness: 0.1pt))
    #table(columns: (auto, 1fr), stroke: none, inset: 4pt,
      [$0 dot infinity$], [Rewrite $display(f g = f/(1\/g))$ or $display(g/(1\/f))$ to get $0/0$ or $infinity/infinity$],
      [$infinity - infinity$], [Combine into one fraction (common denominator) or factor],
      [$1^infinity, 0^0, infinity^0$], [$y = f^g => ln y = g ln f$. Find $display(lim ln y = L) => display(lim y = e^L)$],
    )
    Growth rates as $x -> infinity$: $ln x$ #h(0.3em) $<<$ #h(0.3em) $x^p$ ($p > 0$) #h(0.3em) $<<$ #h(0.3em) $e^x$
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 4.20]
] <Example-4.20>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Form $0\/0$ (Applied Twice)
]

#text(fill: rgb(0,0,0), size: 9pt)[
  Evaluate $display(lim_(x->0) (1 - cos x)/x^2)$.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  $display(0/0: quad lim_(x->0) (sin x)/(2x) quad (0/0) quad = lim_(x->0) (cos x)/2 = 1/2)$
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 4.21]
] <Example-4.21>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Form $infinity\/infinity$
]

#text(fill: rgb(0,0,0), size: 9pt)[
  Evaluate $display(lim_(x->infinity) x^2/e^x)$.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  $display(infinity/infinity: quad lim_(x->infinity) (2x)/e^x quad (infinity/infinity) quad = lim_(x->infinity) 2/e^x = 0)$
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 4.22]
] <Example-4.22>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Form $0 dot infinity$
]

#text(fill: rgb(0,0,0), size: 9pt)[
  Evaluate $display(lim_(x->0^+) x ln x)$.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  $display(lim_(x->0^+) (ln x)/(1\/x) quad (-infinity/infinity) quad = lim_(x->0^+) (1\/x)/(-1\/x^2) = lim_(x->0^+) (-x) = 0)$
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 4.23]
] <Example-4.23>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Form $infinity - infinity$
]

#text(fill: rgb(0,0,0), size: 9pt)[
  Evaluate $display(lim_(x->0^+) (1/x - 1/(sin x)))$.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  $display(lim_(x->0^+) (sin x - x)/(x sin x) quad (0/0) quad = lim_(x->0^+) (cos x - 1)/(sin x + x cos x) quad (0/0))$

  $display(= lim_(x->0^+) (-sin x)/(2 cos x - x sin x) = 0/2 = 0)$
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 4.24]
] <Example-4.24>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Form $1^infinity$
]

#text(fill: rgb(0,0,0), size: 9pt)[
  Evaluate $display(lim_(x->infinity) (1 + 1/x)^x)$.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  $display(y = (1 + 1/x)^x => ln y = x ln(1 + 1/x) = (ln(1 + 1\/x))/(1\/x) quad (0/0))$

  $display(lim_(x->infinity) ln y = lim_(x->infinity) (1/(1 + 1\/x) dot (-1\/x^2))/(-1\/x^2) = lim_(x->infinity) 1/(1 + 1\/x) = 1)$

  $display(=> lim_(x->infinity) (1 + 1/x)^x = e^1 = e)$
]

#pagebreak(weak:true)
#chap.update(5)
#counter(figure.where(kind:image)).update(0)
= Chapter 5 Integration
== Sec 5.1 Approximating Areas

#block(
  fill: rgb("#57575710"),
  inset: 10pt,
  width: 100%,
  radius: 0pt,
  breakable: false
)[*Sigma Notation*
    #line(length: 100%, stroke: (thickness: .1pt))
    #align(center)[$display(sum_(i=1)^n a_i = a_1 + a_2 + dots + a_n)$]
    #table(columns: (1fr, 1fr), stroke: none, inset:10pt,
      [$display(sum_(i=1) ^n i = (n(n+1))/2)$], 
      [$display(sum_(i=1) ^n c = n c)$], 
      [$display(sum_(i=1) ^n i^2 = (n(n+1)(2n+1))/6)$],
      [$display(sum_(i=1) ^n c a_i) = c(sum_(i=1) ^n a_i)$],
      [$display(sum_(i=1) ^n i^3 = (n^2(n+1)^2)/4)$],
      [$display(sum_(i=1) ^n (a_i plus.minus b_i) = sum_(i=1) ^n a_i plus.minus sum_(i=1) ^n b_i)$],
      )
]
#block(
  fill: rgb("#57575710"),
  inset: 10pt,
  width: 100%,
  radius: 0pt,
  breakable: false
)[*Riemann Sums* ($f$ on $[a, b]$, $n$ subintervals) \
    #line(length:100%, stroke: (thickness: 0.1pt))
    #align(center)[$display(Delta x = (b - a)/n) quad quad x_i = a + i Delta x$]
    #table(columns: (auto, 1fr), stroke: none, inset: 4pt,
      [Left], [$display(L_n = sum_(i=0)^(n - 1) f(x_i) Delta x)$],
      [Right], [$display(R_n = sum_(i=1)^n f(x_i) Delta x)$],
      [Midpoint], [$display(M_n = sum_(i=1)^n f((x_(i - 1) + x_i)/2) Delta x)$],
    )
    $f$ increasing: $L_n$ underestimates, $R_n$ overestimates (reversed if $f$ decreasing).

    Exact area: $display(A = lim_(n->infinity) R_n = lim_(n->infinity) L_n)$
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 5.1]
] <Example-5.1>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Evaluating a Sum
]

#text(fill: rgb(0,0,0), size: 9pt)[
  Evaluate $display(sum_(i=1)^10 (2i^2 - 3))$.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  $display(2 sum_(i=1)^10 i^2 - sum_(i=1)^10 3 = 2 dot (10(11)(21))/6 - 10(3) = 2(385) - 30 = 740)$
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 5.2]
] <Example-5.2>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Left and Right Endpoint Approximations
]

#text(fill: rgb(0,0,0), size: 9pt)[
  Compute $L_4$ and $R_4$ for $f(x) = x^2$ on $[0, 2]$.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  $display(Delta x = (2 - 0)/4 = 0.5)$; $quad x_i: 0, 0.5, 1, 1.5, 2$; $quad f(x_i): 0, 0.25, 1, 2.25, 4$

  $L_4 = 0.5(0 + 0.25 + 1 + 2.25) = 0.5(3.5) = 1.75$

  $R_4 = 0.5(0.25 + 1 + 2.25 + 4) = 0.5(7.5) = 3.75$
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 5.3]
] <Example-5.3>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Exact Area as a Limit
]

#text(fill: rgb(0,0,0), size: 9pt)[
  Find the area under $f(x) = x^2$ on $[0, 2]$ using $display(lim_(n->infinity) R_n)$.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  $display(Delta x = 2/n) quad quad display(x_i = (2i)/n => f(x_i) = (4i^2)/n^2)$

  $display(R_n = sum_(i=1)^n (4i^2)/n^2 dot 2/n = 8/n^3 sum_(i=1)^n i^2 = 8/n^3 dot (n(n + 1)(2n + 1))/6)$

  $display(A = lim_(n->infinity) (8(n + 1)(2n + 1))/(6n^2) = (8 dot 2)/6 = 8/3)$
]

#line(length: 100%)

== Sec 5.2 The Definite Integral

#block(
  fill: rgb("#57575710"),
  inset: 10pt,
  width: 100%,
  radius: 0pt,
  breakable: false
)[*Definition* \
    #line(length:100%, stroke: (thickness: 0.1pt))
    #align(center)[$display(integral_a^b f(x) d x = lim_(n->infinity) sum_(i=1)^n f(x_i^*) Delta x)$]
    $f$ = integrand, $a$ = lower limit, $b$ = upper limit. Continuous on $[a, b]$ $=>$ integrable.

    *Net signed area:* $display(integral_a^b f(x) d x = A_"above" - A_"below")$ #h(1fr) *Total area:* $display(integral_a^b |f(x)| d x)$
]

#block(
  fill: rgb("#57575710"),
  inset: 10pt,
  width: 100%,
  radius: 0pt,
  breakable: false
)[*Properties* \
    #line(length:100%, stroke: (thickness: 0.1pt))
    #table(columns: (1fr, 1fr), stroke: none, inset: 8pt,
      [$display(integral_a^a f(x) d x = 0)$], [$display(integral_b^a f(x) d x = -integral_a^b f(x) d x)$],
      [$display(integral_a^b (f plus.minus g) d x = integral_a^b f d x plus.minus integral_a^b g d x)$], [$display(integral_a^b c f(x) d x = c integral_a^b f(x) d x)$],
      [$display(integral_a^b f d x + integral_b^c f d x = integral_a^c f d x)$], [$f >= g$ on $[a, b]$ $=> display(integral_a^b f d x >= integral_a^b g d x)$],
    )
    $m <= f(x) <= M$ on $[a, b]$ $=> display(m(b - a) <= integral_a^b f(x) d x <= M(b - a))$

    *Average value:* $display(f_"avg" = 1/(b - a) integral_a^b f(x) d x)$
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 5.4]
] <Example-5.4>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Using Geometry
]

#text(fill: rgb(0,0,0), size: 9pt)[
  Evaluate $display(integral_(-3)^3 sqrt(9 - x^2) d x)$.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  $y = sqrt(9 - x^2) => x^2 + y^2 = 9$, $y >= 0$: upper semicircle, $r = 3$

  $display(integral_(-3)^3 sqrt(9 - x^2) d x = 1/2 pi (3)^2 = (9 pi)/2)$
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 5.5]
] <Example-5.5>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Net Signed Area vs. Total Area
]

#text(fill: rgb(0,0,0), size: 9pt)[
  For $f(x) = x - 2$ on $[0, 4]$, find the net signed area and the total area.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  $[0, 2]$: triangle below, $A = 1/2(2)(2) = 2$ #h(2em) $[2, 4]$: triangle above, $A = 1/2(2)(2) = 2$

  Net: $display(integral_0^4 (x - 2) d x = 2 - 2 = 0)$ #h(2em) Total: $display(integral_0^4 |x - 2| d x = 2 + 2 = 4)$
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 5.6]
] <Example-5.6>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Using Properties
]

#text(fill: rgb(0,0,0), size: 9pt)[
  $display(integral_0^5 f(x) d x = 10)$, $display(integral_0^5 g(x) d x = 3)$, $display(integral_0^2 f(x) d x = 4)$. Find a. $display(integral_0^5 (2f(x) - 3g(x)) d x)$ #h(1em) b. $display(integral_2^5 f(x) d x)$ #h(1em) c. $display(integral_5^0 g(x) d x)$
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  a. $2(10) - 3(3) = 11$

  b. $display(integral_2^5 f d x = integral_0^5 f d x - integral_0^2 f d x = 10 - 4 = 6)$

  c. $display(integral_5^0 g d x = -integral_0^5 g d x = -3)$
]

#line(length: 100%)

== Sec 5.3 The Fundamental Theorem of Calculus

#block(
  fill: rgb("#57575710"),
  inset: 10pt,
  width: 100%,
  radius: 0pt,
  breakable: false
)[*Mean Value Theorem for Integrals* \
    #line(length:100%, stroke: (thickness: 0.1pt))
    #align(center)[$f$ continuous on $[a, b]$ $quad => quad exists c in [a, b]$ with $display(f(c) = 1/(b - a) integral_a^b f(x) d x)$]
]

#block(
  fill: rgb("#57575710"),
  inset: 10pt,
  width: 100%,
  radius: 0pt,
  breakable: false
)[*Fundamental Theorem of Calculus, Part 1* \
    #line(length:100%, stroke: (thickness: 0.1pt))
    #align(center)[$display(F(x) = integral_a^x f(t) d t) quad => quad F'(x) = f(x)$]
    Chain rule: $display(d/(d x) integral_a^(g(x)) f(t) d t = f(g(x)) g'(x))$

    Both limits variable: $display(d/(d x) integral_(g(x))^(h(x)) f(t) d t = f(h(x)) h'(x) - f(g(x)) g'(x))$
]

#block(
  fill: rgb("#57575710"),
  inset: 10pt,
  width: 100%,
  radius: 0pt,
  breakable: false
)[*Fundamental Theorem of Calculus, Part 2* \
    #line(length:100%, stroke: (thickness: 0.1pt))
    #align(center)[$display(integral_a^b f(x) d x = F(x) |_a^b = F(b) - F(a))$, #h(0.5em) where $F'(x) = f(x)$]
    Power rule for antiderivatives: $display(integral x^n d x = x^(n + 1)/(n + 1) + C)$, $n != -1$. Full table in Sec 5.4.
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 5.7]
] <Example-5.7>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  FTC Part 1
]

#text(fill: rgb(0,0,0), size: 9pt)[
  Find $display(d/(d x) integral_1^x sqrt(t^2 + 1) d t)$.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  $display(d/(d x) integral_1^x sqrt(t^2 + 1) d t = sqrt(x^2 + 1))$
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 5.8]
] <Example-5.8>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  FTC Part 1 with the Chain Rule
]

#text(fill: rgb(0,0,0), size: 9pt)[
  Find $display(d/(d x) integral_0^(x^3) cos t d t)$.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  $display(cos(x^3) dot 3x^2 = 3x^2 cos(x^3))$
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 5.9]
] <Example-5.9>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Both Limits Variable
]

#text(fill: rgb(0,0,0), size: 9pt)[
  Find $display(d/(d x) integral_x^(2x) t^3 d t)$.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  $(2x)^3 dot 2 - x^3 dot 1 = 16x^3 - x^3 = 15x^3$
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 5.10]
] <Example-5.10>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  FTC Part 2
]

#text(fill: rgb(0,0,0), size: 9pt)[
  Evaluate $display(integral_1^4 (2x - 3 sqrt(x)) d x)$.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  $display(integral_1^4 (2x - 3x^(1\/2)) d x = (x^2 - 2x^(3\/2)) |_1^4)$

  $= (16 - 2(8)) - (1 - 2) = 0 - (-1) = 1$
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 5.11]
] <Example-5.11>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Average Value and the MVT for Integrals
]

#text(fill: rgb(0,0,0), size: 9pt)[
  Find $f_"avg"$ of $f(x) = x^2$ on $[0, 3]$ and $c$ with $f(c) = f_"avg"$.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  $display(f_"avg" = 1/3 integral_0^3 x^2 d x = 1/3 dot x^3/3 |_0^3 = 1/3 dot 9 = 3)$

  $c^2 = 3 => c = sqrt(3) in [0, 3]$
]

#line(length: 100%)

== Sec 5.4 Integration Formulas and the Net Change Theorem

#block(
  fill: rgb("#57575710"),
  inset: 10pt,
  width: 100%,
  radius: 0pt,
  breakable: false
)[*Basic Integrals* \
    #line(length:100%, stroke: (thickness: 0.1pt))
    #table(columns: (1fr, 1fr), stroke: none, inset: 8pt,
      [$display(integral x^n d x = x^(n + 1)/(n + 1) + C)$, $n != -1$], [$display(integral 1/x d x = ln|x| + C)$],
      [$display(integral e^x d x = e^x + C)$], [$display(integral a^x d x = a^x/(ln a) + C)$],
      [$display(integral sin x d x = -cos x + C)$], [$display(integral cos x d x = sin x + C)$],
      [$display(integral sec^2 x d x = tan x + C)$], [$display(integral csc^2 x d x = -cot x + C)$],
      [$display(integral sec x tan x d x = sec x + C)$], [$display(integral csc x cot x d x = -csc x + C)$],
      [$display(integral 1/sqrt(1 - x^2) d x = arcsin x + C)$], [$display(integral 1/(1 + x^2) d x = arctan x + C)$],
    )
    Rewrite roots and fractions as powers first. Check: differentiate the answer to get the integrand.
]

#block(
  fill: rgb("#57575710"),
  inset: 10pt,
  width: 100%,
  radius: 0pt,
  breakable: false
)[*Net Change Theorem* \
    #line(length:100%, stroke: (thickness: 0.1pt))
    #align(center)[$display(F(b) = F(a) + integral_a^b F'(x) d x)$]
    Displacement: $display(integral_a^b v(t) d t)$ #h(1fr) Total distance: $display(integral_a^b |v(t)| d t)$ (split at zeros of $v$)
]

#block(
  fill: rgb("#57575710"),
  inset: 10pt,
  width: 100%,
  radius: 0pt,
  breakable: false
)[*Even and Odd Functions* \
    #line(length:100%, stroke: (thickness: 0.1pt))
    Even ($f(-x) = f(x)$): $display(integral_(-a)^a f(x) d x = 2 integral_0^a f(x) d x)$ #h(1fr) Odd ($f(-x) = -f(x)$): $display(integral_(-a)^a f(x) d x = 0)$
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 5.12]
] <Example-5.12>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Rewriting Before Integrating
]

#text(fill: rgb(0,0,0), size: 9pt)[
  Evaluate $display(integral_1^4 (x^2 + 1)/sqrt(x) d x)$.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  $display(integral_1^4 (x^(3\/2) + x^(-1\/2)) d x = (2/5 x^(5\/2) + 2x^(1\/2)) |_1^4)$

  $display(= (2/5(32) + 2(2)) - (2/5 + 2) = 84/5 - 12/5 = 72/5)$
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 5.13]
] <Example-5.13>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Trigonometric Integral
]

#text(fill: rgb(0,0,0), size: 9pt)[
  Evaluate $display(integral_0^(pi\/2) (sin x + 2 cos x) d x)$.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  $display((-cos x + 2 sin x) |_0^(pi\/2) = (0 + 2) - (-1 + 0) = 3)$
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 5.14]
] <Example-5.14>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Displacement vs. Total Distance
]

#text(fill: rgb(0,0,0), size: 9pt)[
  $v(t) = t^2 - 4t + 3$ m/s on $[0, 4]$. Find the displacement and total distance traveled.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  $display(F(t) = t^3/3 - 2t^2 + 3t)$; $quad F(0) = 0, quad F(1) = 4/3, quad F(3) = 0, quad F(4) = 4/3$

  Displacement: $display(F(4) - F(0) = 4/3)$ m

  $v(t) = (t - 1)(t - 3)$: $v > 0$ on $(0, 1)$, $v < 0$ on $(1, 3)$, $v > 0$ on $(3, 4)$

  Distance: $display(|F(1) - F(0)| + |F(3) - F(1)| + |F(4) - F(3)| = 4/3 + 4/3 + 4/3 = 4)$ m
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 5.15]
] <Example-5.15>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Even and Odd Functions
]

#text(fill: rgb(0,0,0), size: 9pt)[
  Evaluate $display(integral_(-2)^2 (x^4 + x^3) d x)$.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  $x^4$ even, $x^3$ odd

  $display(2 integral_0^2 x^4 d x + 0 = 2 dot x^5/5 |_0^2 = 2 dot 32/5 = 64/5)$
]

#line(length: 100%)

== Sec 5.5 Substitution

#block(
  fill: rgb("#57575710"),
  inset: 10pt,
  width: 100%,
  radius: 0pt,
  breakable: false
)[*Substitution Rule* \
    #line(length:100%, stroke: (thickness: 0.1pt))
    #align(center)[$display(integral f(g(x)) g'(x) d x = integral f(u) d u) quad quad u = g(x), quad d u = g'(x) d x$]
    Definite: $display(integral_a^b f(g(x)) g'(x) d x = integral_(g(a))^(g(b)) f(u) d u)$ #h(0.5em) (change the limits; no back-substitution)
]

#block(
  fill: rgb("#57575710"),
  inset: 10pt,
  width: 100%,
  radius: 0pt,
  breakable: false
)[*Strategy* \
    #line(length:100%, stroke: (thickness: 0.1pt))
    1. Choose $u$ = the inner function (whose derivative appears as a factor, up to a constant).

    2. Compute $d u = g'(x) d x$; solve for the leftover factor (e.g. $x d x = (d u)/2$).

    3. Rewrite the integral entirely in $u$. Leftover $x$: solve $u = g(x)$ for $x$.

    4. Integrate. #h(1fr) 5. Indefinite: substitute $u = g(x)$ back. Definite: evaluate at the new $u$-limits.
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 5.16]
] <Example-5.16>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Basic Substitution
]

#text(fill: rgb(0,0,0), size: 9pt)[
  Evaluate $display(integral x(x^2 + 1)^5 d x)$.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  $display(u = x^2 + 1 => d u = 2x d x => x d x = (d u)/2)$

  $display(1/2 integral u^5 d u = u^6/12 + C = (x^2 + 1)^6/12 + C)$
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 5.17]
] <Example-5.17>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Trigonometric Substitution of $u$
]

#text(fill: rgb(0,0,0), size: 9pt)[
  Evaluate $display(integral sin^4 x cos x d x)$.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  $u = sin x => d u = cos x d x$

  $display(integral u^4 d u = u^5/5 + C = (sin^5 x)/5 + C)$
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 5.18]
] <Example-5.18>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Leftover $x$
]

#text(fill: rgb(0,0,0), size: 9pt)[
  Evaluate $display(integral x sqrt(x - 1) d x)$.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  $u = x - 1 => d u = d x, quad x = u + 1$

  $display(integral (u + 1) u^(1\/2) d u = integral (u^(3\/2) + u^(1\/2)) d u = 2/5 u^(5\/2) + 2/3 u^(3\/2) + C)$

  $display(= 2/5 (x - 1)^(5\/2) + 2/3 (x - 1)^(3\/2) + C)$
]

#block(inset: 5pt, width: auto, radius:0pt, fill: rgb("#57575710"))[
  #text(fill: rgb(0,0,0), size: 10pt,)[Example 5.19]
] <Example-5.19>

#text(fill: rgb("#7d1e1e"), size: 9pt, weight: "bold")[
  Definite Integral with Substitution
]

#text(fill: rgb(0,0,0), size: 9pt)[
  Evaluate $display(integral_0^1 x^2 (1 + 2x^3)^5 d x)$.
]

#text(fill: rgb("#7d1e1e"), size: 9pt)[#sym.checkmark *solution*
]
\
#text(fill: rgb(0,0,0), size: 9pt)[
  $display(u = 1 + 2x^3 => d u = 6x^2 d x => x^2 d x = (d u)/6)$; $quad x = 0 => u = 1, quad x = 1 => u = 3$

  $display(1/6 integral_1^3 u^5 d u = 1/6 dot u^6/6 |_1^3 = (729 - 1)/36 = 182/9)$
]