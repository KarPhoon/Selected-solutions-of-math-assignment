#import "preamble.typ": *

#counter(heading).update(11)
= Homework 12

#problem[
  Consider the ODEs in $CC^2 tilde.eq RR^4$ given by
  $
    dot(z)_1 =& (lambda + i) z_1 + alpha |z_1|^2 z_2 + beta |z_2|^2 z_1, \
    dot(z)_2 =& (lambda + i) z_2 + alpha |z_2|^2 z_1 + beta |z_1|^2 z_2.
  $

  + Do the ODEs satisfy all assumptions of the Hopf bifurcation theorem at $lambda = 0$?
  + Find a proper flow-invariant subspace where the assumptions of the Hopf bifurcation theorem are met.
]
#answer[
  (Is the eigenvalues of linearize over field $CC^2$ and $RR^(4)$ same? or different?)

 
  The Jacobin of vector field of this ODEs at $(0,0; lambda)$ is
  $
    A(lambda) =& mat(lambda + i, 0; 0 , lambda +i)
  $
  Then
  $
    sigma(A(lambda)) = {lambda + i}
  $
  and $"am"(lambda + i) = 2$, that is $lambda + i$ is not simple

  +
    Since $i in sigma(A(0))$ is not simple, the ODEs does not satisfy all assumptions of Hopf bifurcation theorem at $lambda = 0$.

  +
    Consider the subspace $S := {(z_1,0) | z_1 in CC} subset CC^2$. On this subspace, we have reduce ODEs
    $
      dot(z_1) = (lambda + i)z_1 
    $
    Thus $S$ is flow-invariant as reduce ODEs shows. Since $i$ is the only eigenvalue of linearize of this reduce ODEs at $(0,0;lambda)$, $i$ is simple and nonresonance (if we rewrite into real form the eigenvalues is $i$ and its conjugate).

    For the curve $u(lambda) in sigma(A(lambda))$ of $u(0) = i$,
    $
      mu(lambda) = lambda + i 
    $
    Thus
    $
      mu'(lambda) = 1 quad "for all" lambda 
    $
    Hence, transverse crossing condition
    $
      Re(mu'(0)) != 0 
    $
    is satisfied.

    Therefore, ${(z_1,0) | z_1 in CC} subset CC^2$ is a proper flow-invariant subspace where the assumptions of the Hopf bifurcation theorem are met.

    (TODO: find other proper flow-invariant subspace)
]

#problem[
  James Watt's centrifugal governor yields the normalized equation
  $
    dot.double(theta) + nu dot(theta) + sin(theta) - Omega sin(2 theta) = 0.
  $
  Here $Omega$ denotes the (normalized) angular velocity, $theta$ denotes the angle of the lever arm, and $nu$ is a friction coefficient.

  + Which fixed values of $Omega$ give rise to a Hopf bifurcation from $(nu, theta) = (0,0)$?
  + (extra 2 points) Determine whether the Hopf bifurcation is supercritical or subcritical.
]
#answer[
  We first rewrite this second order ODEs into first ODEs form. Let $phi.alt = dot(theta)$. Then
  $
    cases(
      dot(theta) =& f_(theta)(theta, phi.alt) := phi.alt \
      dot(phi.alt) =& f_(phi.alt)(theta, phi.alt) := - nu phi.alt - sin(theta) + Omega sin(2theta)
    ) 
  $
  The Jacobin of vector field of this ODEs at $(theta, phi.alt) = (0,0)$ is
  $
    A(0) 
    = mat(0, 1; -1 + 2 Omega, -nu) 
  $
  Since
  $
    det(A(0) - lambda I) =& det(mat(-lambda, 1; -1 + 2 Omega, -nu - lambda)) \
    =& (-lambda)(-nu - lambda) - (-1 + 2 Omega) \
    =& lambda^2 + nu lambda + (1 - 2 Omega) \
  $
  the eigenvalues of $A(0)$ are
  $
     (-nu plus.minus sqrt(nu^2 - 4(1 - 2 Omega))) / 2
  $
  +
    For $nu = 0$, the eigenvalues of $A(0)$ are
    $
      lambda = plus.minus sqrt(-1 + 2 Omega)
    $
    For the sake of Hopf bifurcation, we need $Omega < 1/2$.

    Clearly, the nonresonance condition is satisfied since this is two variables ODEs.

    (Notice that the parameter here is $nu$) For the curve $u(nu) in sigma(A(nu))$ of $u(0) = i$,
    $
      mu(nu) = (-nu + sqrt(nu^2 - 4(1 - 2 Omega))) / 2
    $
    Thus
    $
      mu'(nu) = -1/2 + 1/2 (1/(2 sqrt(nu^2 - 4(1 - 2 Omega))) 2 nu) quad "by chain rule"\
    $
    Hence,
    $
      Re(mu'(0)) = -1/2 != 0 
    $
    shows that the transverse crossing condition is satisfied.

    Therefore, with fix value $Omega = 0$, the Hopf bifurcation occurs from $(nu, theta) = (0,0)$.

  +
    
]


#problem[
  Let $H: RR^(2n) -> RR$ be smooth. Consider the Hamiltonian ODEs
  $
    dot(x) = f(x) := J nabla H(x), quad J = mat(0, cal(I)_n; -cal(I)_n, 0).
  $
  Suppose that $f(0) = 0$, $D f(0)$ has a pair of simple eigenvalues $plus.minus i$, and all other eigenvalues have nonzero real part.

  + Consider the parameter-dependent ODEs
    $
      dot(y) = g(y, lambda) := (J + lambda) nabla H(y).
    $
    Show that the Hamiltonian $H$ is decreasing (resp., increasing) along the orbit if $lambda < 0$ (resp., $lambda > 0$). Conclude that periodic orbits cannot exist for $lambda != 0$.

  + Prove that $dot(y) = g(y, lambda)$ undergoes a Hopf bifurcation at $lambda = 0$. Hint: Identify $RR^(2n) = CC^n$ and observe what $J$ is.

  + Prove that there is a two-dimensional surface in a neighborhood of $x = 0$, which consists of periodic orbits of $dot(x) = f(x)$. What do you know about the period?
]
#answer[
  +
    $
      (dif )/(dif t)H(y(t)) =& gradient H(y) dot dot(y) \
      =& gradient H(y) dot (J + lambda)gradient H(y) \
      =& gradient H(y) dot J gradient H(y) + gradient H(y) dot lambda gradient H(y)
    $
    Since
    $
      gradient H(y) dot J gradient H(y) =& (gradient H(y) dot J gradient H(y))^(T) \
      =& gradient H(y) dot (-J gradient H(y)) \ 
      =& - gradient H(y) dot J gradient H(y)
    $
    we have
    $
      gradient H(y) dot J gradient H(y) = 0
    $
    Thus
    $
      (dif )/(dif t) H(y(t)) = gradient H(y(t)) dot lambda gradient H(y(t))
      =& lambda sum_(i=1)^(2n) (partial_(y_i) H(y(t)))^2
    $

    If $H = 0$ there exist there no periodic orbit (since vector field would be 0), clearly.

    If $H != 0$, then $H$ is decreasing (resp., increasing) along the orbit if $lambda < 0$ (resp., $lambda > 0$). Assume there exist a periodic orbit $y(t)$, then there exist $t_1, t_2 in RR$ which $t_1 < t_2$ such that $y(t_1) = y(t_2)$. Then
    $
      gradient H(y(t_1)) = gradient H(y(t_2))
    $
    but this is a contradiction since is decreasing or increasing. Therefore, there no periodic orbit.

  +
    Form the assumptions we know $i$ is simple eigenvalue, and nonresonance condition is satisfied. The curve $mu(lambda) in sigma(A(lambda))$ of $mu(0) = i$ is $lambda + 1$. Hence,
    $
      Re(mu'(0)) = 1 != 0 
    $
    shows that the transverse crossing condition is satisfied. Therefore, $dot(y) = g(y, lambda)$ undergoes a Hopf bifurcation at $lambda = 0$.

  +
    Form (ii), we know $dot(y) = g(y, lambda)$ undergoes a Hopf bifurcation at $lambda = 0$. By (i), we know for $lambda != 0$ there no periodic orbit. Thus there is a $C^(oo)$ bifurcation branch of periodic orbits of $dot(x) = f(x)$ along $lambda = 0$ at $x = 0$. Since such periodic orbits can be continuous parameterize, those periodic orbits on the branch forming a two-dimensional surface. Since $lambda = 0$, all period orbit on this branch have eigenvalue $i$. That is all period orbit on this branch are need $2pi$-periodic.
]


#problem[
  Consider the van der Pol ODEs
  $
    epsilon dot(x) =& y + x - 1 / 3 x^3, \
    dot(y) =& mu - x.
  $

  + Discuss the singular limit system $epsilon = 0$ for any fixed $mu in RR$. Sketch the phase portrait for $mu > 1$ and $mu < 1$. Do periodic orbits exist?

  + Discuss bifurcation of the equilibrium $(x, y) = (mu, 1 / 3 mu^3 - mu)$ for $mu$ crossing 1 and fixed $0 < epsilon << 1$. Which solutions bifurcate?

  + (extra 2 points) How do you reconcile both effects for $mu$ close to 1 and $epsilon arrow.br 0$?
]
#answer[
  
]

