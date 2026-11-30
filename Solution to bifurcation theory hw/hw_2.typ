#import "preamble.typ": *

#counter(heading).update(1)
= Homework 2

#problem[
  Find the solution for each of the initial value problems.

  + $dot(x) = mat(-3, 0, 2;-1, -2, 5;-1, 0, 0) x$, $x(0) = mat(1;1;2)$.

  + $dot(x) = mat(5, -4, 0;1, 0, 2;0, 2, 5) x$, $x(0) = mat(0;1;2)$.
]
#answer[
  The solution of these initial value problems is
  $
    x = e^(t A)x(0)
  $
  where
  $
    A = mat(-3, 0, 2;-1, -2, 5;-1, 0, 0) quad "for part (i)"
  $
  and
  $
    A = mat(5, -4, 0;1, 0, 2;0, 2, 5) quad "for part (ii)"
  $
]

#problem[
  Let $A in M_n(CC)$. Prove the following statements.

  + $sigma(e^(t A)) = e^(t sigma(A))$, where $e^(t sigma(A)) := {e^(t lambda) : lambda in sigma(A)}$.

  + $det(e^(t A)) = e^(t tr(A))$.

  + Let $Omega subset RR^n$ be a region with the volume $"Vol"(Omega) = integral_(Omega) d V$. Let $"Vol"(e^(t A) Omega)$ be the volume evolved under the flow $e^(t A)$. Show
    $
      "Vol"(e^(t A) Omega) = e^(t tr(A)) "Vol"(Omega).
    $
    Hint: Apply the change of variables formula for integrals.

  + (extra 1 point) Let $f(x) := A x$. Show $tr(A) = "div"(f(x))$. Conclude that $"div"(f) equiv 0$ (resp., $>0$ or $<0$) implies $"Vol"(e^(t A) Omega)$ keeps the same (resp., grows or decays exponentially) for all $t in RR$.
]
#answer[
  +
    For any $lambda in sigma(A)$,
    $
      & A v = lambda v quad "for some eigenvector" v \
      => & (t A)^(n)/n! v = (t lambda)^(n)/n! v quad "for all" n \
      => & e^(t A)v = (sum_(n=0)^(oo)(t A)^(n)/n!) v = (sum_(n=0)^(oo)(t lambda)^(n)/n!) v = e^(t lambda) v \
      => & e^(t lambda) in sigma(e^(t A)) \
      => & e^(t sigma(A)) subset.eq sigma(e^(t A))
    $

    Conversely, for any $lambda in sigma(e^(t A))$,
    $
      & e^(t A) v = t lambda v quad "for some eigenvector" v \
      => & sum (t A)^(n)/n! v = e^(ln lambda) v = sum (ln lambda)^(n)/n! v \
      => & t A^(n) v = (ln lambda)^(n) v quad "for all" n \
      => & A v = (ln (lambda))/t v \
      => & (ln lambda)/t in sigma(A) \
      => & e^(t (ln lambda)\/t) in e^(t sigma(A)) \
      => & lambda in sigma(e^(t A))
    $

  +
    -
      If $A$ is upper triangular:
        $
          A = mat(lambda_1, , *;, dots.down, ;0, , lambda_n)
        $
        Then
        $
          e^(A) = sum 1/k! A^k
          = sum 1/k! mat(lambda_1^(k), , *;, dots.down, ;0, , lambda_n^(k))
          = & mat(e^(lambda_1), , *;, dots.down, ;0, , e^(lambda_n))
        $
        Thus $det e^(A) = Pi e^(lambda_i) = e^(sum lambda_1) = e^(tr A)$.
    -
      If $A$ is not upper triangular, we can use the Jordan form of $A$.
      Let $A = P J P^(-1)$, where $J$ is the Jordan form of $A$. Then
      $
        e^(t A) = & e^(t P J P^(-1)) \
        =& I + t P J P^(-1) + (t P J P^(-1))^2/2! + (t P J P^(-1))^3/3! + dots.c \
        =& I + P (t J) P^(-1) + P (t J )^2/2! P^(-1) + P (t J)^3/3! P^(-1) + dots.c \
        =& P e^(t J) P^(-1)
      $
      Hence,
      $
        det(e^(t A)) =& det(P e^(t J) P^(-1)) \
        =& det(e^(t J)) \
        =& e^(t tr(J)) & quad & "since" J "is upper triangle" \
        =& e^(t tr(A)) & quad & "since" A "and" J "are similar"
      $
  +
    (ref: Measure and Integration, p.110, Exercise 5.20 @wheeden2015measure)
    $
      "Vol"(e^(t A) Omega) = & integral_(e^(t A) Omega) dif V \
      =& det(e^(t A)) integral_(Omega) dif V & quad & "since" e^(t A) "is nonsingular" \
      =& det(e^(t A)) integral_(Omega) d V \
      =& e^(t tr(A)) "Vol"(Omega) & quad & "by part (ii)"
    $

  +
    $
      "div"f(x) = sum_(i=1)^n (partial f_i)/(partial x_i)
      = sum_(i=1)^n A_(i i)
      = tr(A)
    $
    Hence, the desired result directly follows from part (iii).
]

#problem[
  Prove or disprove each of the following statements.

  + There exists a nonzero matrix $A in M_n(RR)$ such that $e^A = cal(I)_n$.

  + Let $A, B in M_n (RR)$. Then $A$ and $B$ commute if $e^A = e^B = e^(A+B) = cal(I)_n$.
]
#answer[
  +
    -
      For $n = 1$, such matrix does not exist.
    -
      For $n = 2$, intuitively, we guess that
      $
        e^(2pi k mat(0, -1;1, 0)) = I_2 "for all" k in ZZ
      $
      (inspired by the fact that $e^(2pi k i) = 1$ and $chevron.l 1,i chevron.r tilde.equiv chevron.l I, mat(0, -1;1, 0) chevron.r$). We verify this as follows:

      Let $J = mat(0, -1;1, 0)$, then
      $
        e^(theta J) = I_2 + theta J + (theta)^2/2! J^2 + (theta)^3/3! J^3 + dots.c
      $
      Since $J^2 = -I_2$, $J^3 = -J$ and $J^4 = I_2$, we have
      $
        e^(theta J) = & I_2 + theta J - (theta)^2/2! I_2 - (theta)^3/3! J \
        & + (theta)^4/4! I_2 + (theta)^5/5! J - (theta)^6/6! I_2 - (theta)^7/7! J \
        & + dots.c \
        = & (I_2 - (theta)^2/2! I_2 + (theta)^4/4! I_2 - (theta)^6/6! I_2 + dots.c) \
        & + (theta J - (theta)^3/3! J + (theta)^5/5! J - (theta)^7/7! J + dots.c) \
        =& cos(theta) I_2 + sin(theta) J \
        =& mat(cos(theta), -sin(theta);sin(theta), cos(theta))
      $
      Therefore, $e^(2pi k J) = I_2$ for all $k in ZZ$. If $k != 0$, this shows the desired result.

    -
      If $n >= 3$, take
      $
        A = mat(2 pi k J, O_2;O_2, O_(n-2))
      $
      Then
      $
        e^(t A) = mat(e^(2 pi k t J), O_2;O_2, I_(n-2)) =
        mat(I_2, O_2;O_2, I_(n-2)) = I_n
      $
      by case of $n=2$. If $k != 0$, this shows the desired result.
  +
    Consider the skew-symmetric matrix,
    $
      M = mat(0, a, b;-a, 0, c;-b, -c, 0)
    $
    Its characteristic polynomial is
    $
      lambda^3 + (a^2 + b^2 + c^2) lambda
    $
    or
    $
      lambda(lambda^2 + a^2 + b^2 + c^2)
    $
    If
    $
      a^2 + b^2 + c^2 = 1
    $<eq:2.2.1>
    we have the characteristic polynomial
    $
      lambda(lambda^2 + 1) = 0
    $
    Hence the eigenvalues are $0, i, -i$. Thus
    $
      M = P^(-1) D P
    $
    where $D$ is diagonal matrix with diagonal $0, i, -i$. Therefore,
    $
      e^(2pi A) = P^(-1) e^(2pi D) P = P^(-1) mat(e^(0), 0, 0;0, e^(2pi i), 0;0, 0, e^(-2pi i)) P
      = P^(-1) mat(1, 0, 0;0, 1, 0;0, 0, 1) P = I
    $
    Choose
    $
      A = mat(0, 1, 0;-1, 0, 0;0, 0, 0)
      quad "and" quad
      B = mat(0, -1/2, sqrt(3)/2;1/2, 0, 0;-sqrt(3)/2, 0, 0)
    $
    @bib:2-3,
    so
    $
      A + B = mat(0, 1/2, sqrt(3)/2;-1/2, 0, 0;-sqrt(3)/2, 0, 0)
    $
    Since $A, B, A + B$ are skew-symmetric and satisfy @eq:2.2.1, we have
    $
      e^(2pi A) = e^(2pi B) = e^(2pi(A+B)) = I
    $
    But
    $
      A B = mat(0, 1, 0;-1, 0, 0;0, 0, 0) mat(0, -1/2, sqrt(3)/2;1/2, 0, 0;-sqrt(3)/2, 0, 0) = mat(1/2, 0, 0;0, 1/2, -sqrt(3)/2;0, 0, 0)
    $
    and
    $
      A B = (-A^(T))(-B^(T)) = A^(T) B^(T) = (B A)^(T)
    $
    shows that $A B != B A$. By using block matrix, we can obtain similar counter example for $n >= 4$.

    Therefore, this shows that $A B = B A$ might be fail if $e^(A) = e^(B) = e^(A + B)$ for $n >= 3$.

]

#problem[
  Consider the linear damped pendulum ODE
  $
    cases(dot.double(x) + 2 nu dot(x) + omega_0^2 x = 0, x(0) = 0"," quad dot(x)(0) = 1)
  $
  with parameters $nu > 0$ and $omega_0 > 0$.

  + 
    Determine the explicit solution for all $nu, omega_0$. Sketch phase portraits and a diagram of the $(nu, omega_0)$-plane indicating different qualitative behavior.

  + 
    How does the phase portrait change at the boundary between different zones in the $(nu, omega_0)$-plane, for instance due to a change of the damping $nu$? How do you reconcile the discontinuities in the phase portraits of the Jordan form with differentiable dependence of the flow on the parameters $nu, omega_0$?
]
#answer[
  +
    The characteristic equation of the ODE is
    $
      lambda^2 + 2 nu lambda + omega_0^2 = 0
    $
    The roots are
    $
      lambda = -nu plus.minus sqrt(nu^2 - omega_0^2)
    $
    Hence, we have the following cases:
    -
      If $nu^2 > omega_0^2$, the general solution is
      $
        x = A e^((nu + sqrt(nu^2 - omega_0^2)) t) + B e^((nu -sqrt(nu^2 - omega_0^2)) t))
      $
      Substituting the initial conditions, we have
      $
        A + B = 0
      $
      and
      $
            && 1 = & A (nu + sqrt(nu^2 - omega_0^2)) + B (nu - sqrt(nu^2 - omega_0^2)) \
        => && 1 = & A (nu + sqrt(nu^2 - omega_0^2)) - A (nu - sqrt(nu^2 - omega_0^2)) \
        => && 1 = & 2 A sqrt(nu^2 - omega_0^2) \
        => && A = & 1/(2 sqrt(nu^2 - omega_0^2)) \
        => && B = & -1/(2 sqrt(nu^2 - omega_0^2) )
      $
      Therefore, the solution is
      $
        x = 1/(2 sqrt(nu^2 - omega_0^2)) e^((nu + sqrt(nu^2 - omega_0^2)) t) - 1/(2 sqrt(nu^2 - omega_0^2)) e^((nu -sqrt(nu^2 - omega_0^2)) t)
      $

    -
      If $v = omega_0$, the general solution is
      $
        x = A e^(-nu t) + B t e^(-nu t)
      $
      Substituting the initial conditions, we have
      $
        A = 0, quad B =1
      $
      Therefore, the solution is
      $
        x = t e^(-nu t)
      $

    -
      If $nu^2 < omega_0^2$, the general solution is
      $
        x = e^(-nu t) (A cos(sqrt(omega_0^2 - nu^2) t) + B sin(sqrt(omega_0^2 - nu^2) t))
      $
      Substituting the initial conditions, we have
      $
        A = 0, quad B = & 1/(sqrt(omega_0^2 - nu^2))
      $
      Therefore, the solution is
      $
        x = 1/(sqrt(omega_0^2 - nu^2)) e^(-nu t) sin(sqrt(omega_0^2 - nu^2) t)
      $

    #let x_quiver = lq.arange(-10, 11, step: 1.5)
    #let y_quiver = lq.arange(-10, 11, step: 1.5)
    #let quiver-diagram = lq.diagram.with(
      xaxis: (tick-distance: 5, label: [$x$]),
      yaxis: (tick-distance: 5, label: [$dot(x)$]),
      xlim: (-8, 8),
      ylim: (-8, 8),
      width: 3.5cm,
      height: 3.5cm,
    )
    #let scale = 0.25

    #let x = lq.linspace(0, 10)
    #figure(lq.diagram(
      lq.plot(x, x.map(x => x), mark: none, label: [$nu = omega_0$]),
      xaxis: (tick-distance: 0.5, label: [$nu$]),
      yaxis: (tick-distance: 0.5, label: [$omega_0$]),
      xlim: (0, 1),
      ylim: (0, 1),
      width: 12cm,
      height: 12cm,
      lq.place(72%, 100% - 0.25em, align: bottom, quiver-diagram(
        title: [$nu > omega_0$],
        lq.quiver(x_quiver, y_quiver, (x, y) => (y, -2 * 0.75 * y - (0.25 * 0.25) * x), pivot: start, scale: scale),
      )),
      lq.place(72%, 50% - 0.25em, align: bottom, quiver-diagram(
        title: [$nu = omega_0$],
        lq.quiver(x_quiver, y_quiver, (x, y) => (y, -2 * 0.75 * y - 0.75 * 0.75 * x), pivot: start, scale: scale),
      )),
      lq.place(22%, 50% - 0.25em, align: bottom, quiver-diagram(
        title: [$nu < omega_0$],
        lq.quiver(x_quiver, y_quiver, (x, y) => (y, -2 * 0.25 * y - 0.75 * 0.75 * x), pivot: start, scale: scale),
      )),
    ), caption: [Phase portrait of the linear damped pendulum ODE])

    
  +
    -
      When crossing the boundary $nu = omega_0$, the vibration behavior changes. There is no vibration when $nu > omega_0$, while there is vibration when $nu <= omega_0$.

    -
      
]
