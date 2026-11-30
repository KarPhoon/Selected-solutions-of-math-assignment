
#import "preamble.typ": *

#counter(heading).update(9)
= Homework 10

#problem[
  Consider Euler's rod discussed in the lecture. Let
  $
  cal(C)_k := {(x(s), lambda(s)) : 0 <= |s| << 1} subset C^2([0,1], RR) times RR
  $
  be the local bifurcation branch from $(x(0), lambda(0)) = (0, k^2 pi^2)$, $k in NN$. To determine the shape of $cal(C)_k$, we consider the Taylor expansion as $s -> 0$,
  $
  x(s) =& x(0) + x'(0) s + x''(0)/2 s^2 + x'''(0)/6 s^3 + O(s^3) =: u s + v/2 s^2 + w/6 s^3 + o(s^3), \
  lambda(s) =& lambda(0) + lambda'(0) s + lambda''(0)/2 s^2 + o(s^2).
  $
  Note that $u(dot) = x'(0)(dot)$, $v(dot) = x''(0)(dot)$, and $w(dot) = x'''(0)(dot)$ are functions in $C^2([0,1], RR)$.

  + Show $u in span({cos(k pi sigma)})$. Interpretation?
  + Since the higher-order term $x(s) - u s$ lies in the complement of $u$ from the Lyapunov-Schmidt reduction, by embedding $C^0([0,1], RR)$ continuously into $L^2([0,1], RR)$, we have
    $
    chevron.l u, x(s) - u s chevron.r_(L^2) = 0 quad "for" quad 0 <= |s| << 1.
    $
    Show $lambda'(0) = 0$ and $lambda''(0) > 0$. Conclude that the shape of $cal(C)_k$ is a supercritical pitchfork. Hint: Take the $L^2$-inner-product with $v$.
]
#answer[
  
]

#problem[
  Consider Euler's rod $F(x, lambda) = x''(sigma) + lambda sin(x(sigma)) = 0$, where $F: tilde(W) times RR -> Z$ is now defined with an additional integral constraint
  $
  tilde(W) := C^2([0,1], RR) inter {x'(0) = x'(1) = 0} inter {integral_0^1 x(sigma) d sigma = 0}.
  $

  + Give a physical interpretation of the integral constraint.
  + Find a suitable co-domain $Z$ to apply the Crandall-Rabinowitz theorem. Discuss the bifurcation diagram.
]
#answer[
  
]


#problem[
  Let $rho$ be a representation of a group $Gamma$ on $X = RR^n$. Consider the ODEs $dot(x) = f(x)$ for $f in C^1(RR^n)$. Assume that $x$ is a solution if and only if $rho(gamma) x$ is also a solution for $gamma in Gamma$. Prove or disprove: $f$ is $Gamma$-equivariant.
]
#answer[
  
]


#problem[
  Let $rho$ be a representation of $Gamma = S L(n, RR) = {A in M_n(RR) : det(A) = 1}$ on $X = B C^0(RR^n, RR)$ defined by $(rho(gamma) u)(x) := u(gamma^(-1) x)$. Show that the Monge-Ampère operator $M: B C^2(RR^n, RR) -> B C^0(RR^n, RR)$ defined by
  $
  M u := det(D^2 u)
  $
  is $Gamma$-equivariant.
]
#answer[
  
]

