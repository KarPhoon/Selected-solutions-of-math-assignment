#import "preamble.typ": *

#counter(heading).update(4)

= Homework 5

#problem[
  Consider the ODEs
  $
  dot(x) =& y - x^3, \
  dot(y) =& -y^3.
  $

  + Use a local center manifold to show that the equilibrium $(0,0)$ is locally asymptotically stable.

  + Without using any center manifold, explain the item (i) by phase portrait analysis.
]
#answer[
  +
    The variational matrix of this ODEs at $(0,0)$ is
    $
      mat(
        0, 1;
        0, 0
      )
    $
    whose eigenvalues is $0$. Thus center eigenspace is $E_c = {(x,0) : x in RR}$. Let $y = psi^(c)(x) = sum_(j=0)^(oo) a_j x^(j)$. By tangency, $a_0 = a_1 =0$. Then 
    $
      && dot(y) =& -y^(3) \
      =>&& (dif )/(dif t) psi^(c)(x) =& (-psi^(c)(x))^(3) \
      =>&& (psi^(c)(x))' dot(x) =& (-psi^(c)(x))^(3) \
      =>&& (psi^(c)(x))' (y - x^(3)) =& (-psi^(c)(x))^(3) \
      =>&& (psi^(c)(x))' (psi^(c)(x) - x^(3)) =& (-psi^(c)(x))^(3) #<eq:5.1>\
    $
    Thus
    $
      (2a_2 x + 3a_3 x^(2) + 4a_4 x^(3) + O(x^4))((a_2x^2 + a_3x^(3) + a_4x^(4) + O(x^(5))) - x^(3)) \= O(x^(6))
    $
    Comparing coefficients, 
    $
      #text([$x^(3)$ terms:])& 2a_2^2 = 0 => a_2 = 0 \
      #text([$x^(4)$ terms:])& 2a_2a_3 - 2a_2 + 3a_2a_3 = 0 quad "cannot determind" a_3 \
      #text([$x^(5)$ terms:])& 2a_2a_4 + 3a_3^2 - 3a_3 + 4a_2a_4 = 0 => a_3^2 - a_3 = 0 => a_3 = 0 "or" 1 \
    $
    - *Case 1:* 
      If $a_3 = 0$, then 
      $
        dot(x) = psi^(c)(x) -x^(3) = O(x^(4)) -x^(3)
      $
      shows $(0,0)$ is locally asymptotically stable.
    - *Case 2:* 
      If $a_3 = 1$, we expand @eq:5.1 as follows
      $
        (3x^(2) + O(x^3))(a_4x^(4)+ a_5x^(5) + a_6x^(6)+ O(x^(7))))
        =& - (psi^(c)(x))^(3) \
        =& - (x^3 + O(x^4))^(3) \
        =&  -x^9 + O(x^10) \
      $
      and compare coefficients, iteratively.
      For $x^(6)$ term,
      $
        3a_4 = 0  => a_4 = 0
      $
      Then
      $
        (3x^(2) + O(x^3))(a_5x^(5) + a_6x^(6) + O(x^(7)))) = -x^9 + O(x^10) \
      $
      For $x^(7)$ term,
      $
        3a_5 = 0 => a_5 = 0
      $
      Then
      $
        (3x^(2) + O(x^3))(a_6x^(6) + O(x^(7)))) = -x^9 + O(x^10) \
      $
      For $x^(8)$ term,
      $
        3a_6 = 0 => a_6 = 0 
      $
      Then
      $
        (3x^(2) + O(x^3))(a_7x^(7) + O(x^(8))) = -x^9 + O(x^10) 
      $ 
      For $x^(9)$ term,
      $
        3a_7 = -1 => a_7 = -1/3 
      $
      Hence, 
      $
        x = psi^(c)(x) - x^(3) = -1/3x^(7) + O(x^(8))
      $
      shows $(0,0)$ is locally asymptotically stable.

    Therefore, $(0,0)$ is locally asymptotically stable. 

  +
    #figure(
      image("./figures/hw_5.svg", width: 80%),
      caption: [Phase portrait of Problem 5.1],
    )
]


#problem[
  Consider the ODEs
  $
  dot(x) =& mu x - x^2, \
  dot(y) =& y - x^2, \
  dot(mu) =& 0.
  $

  + Show that any local center manifold of the equilibrium $(x, y, mu) = (0,0,0)$ is not real analytic. Hint: Study the ODEs without the higher-order term $-x^2$.

  + (extra 1 point) Can any local center manifold be $C^infinity$?
]
#answer[
 
]


#problem[
  Consider the van der Pol ODEs (in the fast time variable)
  $
  x' =& x + y - x^3/3, \
  y' =& -z x, \
  epsilon' =& 0.
  $
  It is known that there exists a two-dimensional global center manifold
  $
  W_(epsilon)^c = {(x, y, epsilon) : x = psi^c(y, epsilon)},
  $
  after a suitable cutoff procedure. We now fix $epsilon > 0$ and thus denote $psi_(epsilon)^c(y) := psi^c(y, epsilon)$.

  + Show that $psi_0^c(y)$ is invertible for $y in (-2/3, 2/3)$ and write down $(psi_0^c)^(-1)(x)$. Conclude that for each fixed $0 < epsilon << 1$ we can invert $y = (psi_(epsilon)^c)^(-1)(x)$.

  + The existence of center manifolds allows us to apply the asymptotic expansion as $epsilon -> 0^+$,
    $
    y = (psi_(epsilon)^c)^(-1)(x) \
    = (psi_0^c)^(-1)(x) + epsilon v(x) + O(epsilon^2).
    $
    Find $v(x)$. Sketch the graph of $y = (psi_0^c)^(-1)(x) + epsilon v(x)$ on the $(x, y)$-phase-plane for $epsilon = 0.1$.
]
#answer[
  
]


#problem[
  Consider $dot(x) = f(x)$ with $f in C^1(RR^n)$ and $f(0) = 0$. Let $R : RR^n -> RR^n$ be a linear involution, i.e., $R^2 = cal(I)_n$. Assume that $f$ is equivariant under the symmetry $R$, that is,
  $
  f compose R = R f.
  $

  + Let the assumption on the existence of a global center manifold $W^c(0)$ be satisfied. Prove that $W^c(0)$ is symmetric with respect to $R$, that is,
    $
    R(W^c(0)) = W^c(0).
    $
    Hint: Use the uniqueness of global center manifolds.

  + Let the assumption on the existence of a local center manifold be satisfied. Is every local center manifold symmetric with respect to $R$?

  + (extra 2 points) Prove that there exists a local center manifold $W_("loc")^c(0)$ such that
    $
    R(W_("loc")^c(0)) = W_("loc")^c(0).
    $
]
#answer[
  
]



