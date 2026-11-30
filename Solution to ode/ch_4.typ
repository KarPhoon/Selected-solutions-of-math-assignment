#import "preamble.typ": *

#counter(heading).update(3)
=
//exercise 4.2
#(exercise-counter.update)((4,1))
#exercise[
  Consider the equation $dot(y) = (a cos t + b)y - y^3$ in $RR$, where
  $a, b > 0$.
  + 
    Study the stability of the zero solution.
  
  + 
    Suppose it is known there is a unique $2pi$-periodic solution $y_p (t; xi_0)$ satisfying $y_p (0; xi_0) = xi_0 in [c, a + b + 1]$, $c > 0$. Show that $y_p (t; xi_0)$ is stable.
]
#answer[
  +
    Since $y = 0$ is an equilibrium, we have $y(t) > 0$ or $y(t) < 0$ for all $t >= t_0$ if $y(t_0) != 0$ by uniqueness of solution. For the sake of contradiction, assume $0 < y(t) <= epsilon < 1$ for all $t >= t_0$. Then 
    $
      -y^(3) < -delta^2 y 
    $
    Thus
    $
      dot(y) >= (a cos t + b - delta^2)y 
    $
    By differential inequality, we have
    $
      y(t) >=& y(t_0) exp(integral_(t_0)^(t) (a cos t + b - delta^2) dif t) \
      =& y(t_0) exp(a (sin t - sin t_0) + (b - delta^2)(t - t_0)) \ 
    $
    Take $epsilon$ such that $b - epsilon^2 > 0$. Then as $t -> infinity$, $y(t) -> infinity$, which is a contradiction. Therefore, $y = 0$ is unstable. 

  +

]


//exercise 4.10
#(exercise-counter.update)((4,9))
#exercise[
  Do the stability analysis of the Brusselator equations
  $
  (dif x)/(dif t) &= a - (b + 1)x + x^2 y, quad a, b > 0\
  (dif y)/(dif t) &= b x - x^2 y
  $
]
#answer[
  At the equilibrium, we have
  $
    0 =& a - (b + 1)x + x^2 y #<eq:4.10.1>\ 
    0 =& x(b - x y) #<eq:4.10.2>
  $

  Since $a > 0$, we have $x != 0$ by @eq:4.10.1. Thus, by @eq:4.10.2, we have $y = b/x$. Substituting it into @eq:4.10.1, we have
  $
    0 = a - (b + 1)x + x^2 (b/x) = a - x. 
  $
  Then $(a,b/a)$ is the unique equilibrium. 

  The Jacobian at $(a,b/a)$ is
  $
    J = mat( - (b + 1) + 2 a (b/a), a^2; b - 2 a (b/a), - a^2 ) = mat( b - 1, a^2; - b, - a^2 ).
  $
  Since $J$ is a $2 times 2$ matrix,
  $
    det(J - lambda I) = lambda^2 - tr(J) lambda + det(J).
  $
  Hence, the eigenvalues $lambda$ of $J$ is
  $
    lambda = (tr(J) plus.minus sqrt(tr(J)^2 - 4 (det(J))^2))/2.  
  $
  Since $tr(J) = b - 1 - a^2$, we have
  - 
    If $b < a^2 + 1$, $(a, b/a)$ is asymptotically stable since the real part of eigenvalues are negative.

  - 
    If $b > a^2 + 1$, $(a, b/a)$ is unstable since the real part of eigenvalues are positive.
]

#exercise[
  Suppose $a, b, c$ are nonnegative continuous functions on $[0, infinity)$, $u$ is a nonnegative bounded continuous solution of the inequality
  $
  u(t) <= a(t) + integral_0^t b(t - s)u(s) dif s + integral_0^infinity c(s)u(t + s) dif s, quad t >= 0,
  $
  and $a(t) -> 0$, $b(t) -> 0$ as $t -> infinity$, $integral_0^infinity b(s) dif s < infinity$, $integral_0^infinity c(s) dif s < infinity$. Prove that $u(t) -> 0$ as $t -> infinity$ if
  $
  integral_0^infinity b(s) dif s + integral_0^infinity c(s) dif s < 1.
  $
]
#answer[
  
  
  Since $u$ is nonnegative, it is sufficient to show that $limsup_(t -> oo) u(t) = 0$. Let $L = limsup_(t -> oo) u(t)$. Then for any $epsilon > 0$, there exists $T > 0$ such that $t >= T$ implies
  $
    u(t) < L + epsilon 
  $
  Since $u$ is bounded, there exist $M in RR$ such that $u(t) <= M$ for all $t >= 0$. 

  Hence,
  $
    integral_0^(t)b(t-s)u(s)dif s =& integral_0^(T) b(t-s)u(s)dif s + integral_(T)^(t)b(t-s)u(s)dif s \
    <=& M integral_0^(T) b(t-s) dif s + (L + epsilon) integral_(T)^(t) b(t-s) dif s 
  $<eq:4.11.1>
  Let $tau = t - s$. Then
  $
    integral_0^(T) b(t-s) dif s = integral_(t-T)^(t) b(tau) dif tau -> 0 quad "as" quad t -> infinity
  $
  since $b(t) -> 0$ as $t -> oo$. Moreover,
  $
    integral_(T)^(t)b(t-s)dif s  = integral_0^(t-T) b(tau) dif tau -> integral_0^infinity b(tau) dif tau quad "as" quad t -> infinity.
  $
  Hence, @eq:4.11.1 becomes
  $
    integral_0^(t)b(t-s)u(s)dif s <=& (L + epsilon) integral_0^infinity b(tau) dif tau
  $<eq:4.11.2>
  
  Furthermore, as $t >= T$, 
  $
    integral_0^(oo)c(s)u(t+s)dif s = (L + epsilon) integral_0^(oo)c(s) dif s
  $<eq:4.11.3>
  Therefore, by the given inequality and @eq:4.11.2, @eq:4.11.3, we have for $t >= T$,
  $
    u(t) <= a(t) + (L + epsilon) (integral_0^(oo)b(tau)dif tau +  integral_0^(oo)c(s) dif s )
  $
  Since $a(t) -> 0$ as $t -> oo$ and $epsilon$ is arbitrary, we have
  $
    limsup_(t -> oo) u(t) <= L (integral_0^(oo)b(tau)dif tau +  integral_0^(oo)c(s) dif s )
  $
  That is
  $
    L(1 - integral_0^(oo) b(tau)dif tau -  integral_0^(oo)c(s) dif s ) <= 0.
  $
  Since $0 <= integral_0^oo b(s) dif s + integral_0^oo c(s) dif s < 1$ and $u$ is nonnegative, we have $limsup_(t -> oo) u(t) = L = 0$. Therefore, $u(t) -> 0$ as $t -> oo$.
]

//exercise 4.17
#(exercise-counter.update)((4,16))
#exercise[
  Consider the following Predator-Prey system
  $
  (dif x)/(dif t) &= x(gamma(1 - x/K) - alpha y),\
  (dif y)/(dif t) &= (beta x - d - delta y)y, quad gamma, K, alpha, beta, d, delta > 0.\
  x(0) &> 0, quad y(0) > 0.
  $
  For various possible cases, do the following:
  + Find all equilibria with nonnegative components.
  + Do stability analysis for each equilibrium.
  + Find the stable manifold of each saddle point.
  + Predict the global asymptotic behavior.
]
#answer[
  +
    At the equilibrium, we have
    $
      0 =& x(gamma(1 - x/K) - alpha y) #<eq:4.17.1.a>\
      0 =& (beta x - d - delta y)y #<eq:4.17.1.b>
    $<eq:4.17.1>

    - 
      If $x = 0$. Then @eq:4.17.1.a satisfied. Then @eq:4.17.1.b becomes
      $
        0 = -y(d + delta y) 
      $
      Since $d, delta > 0$, we have $y = 0$. Thus, $(0,0)$ is an equilibrium.
    - 
      If $y = 0$. Then @eq:4.17.1.b satisfied. Then @eq:4.17.1.a becomes
      $
        0 = x(gamma(1 - x/K))
      $
      Then $(K,0)$ is an equilibrium.
    -
      If $x,y != 0$. By @eq:4.17.1 we have
      $
        0 =& gamma(1 - x/K) - alpha y #<eq:4.17.2.a>\
        0 =& beta x - d - delta y #<eq:4.17.2.b>
      $<eq:4.17.2>
      By @eq:4.17.2.b, $y = (beta x - d)/delta$. Substituting this into @eq:4.17.2.a,
      $
        && 0 =& gamma(1 - x/K) - alpha (beta x - d)/delta \
        && =& gamma K delta - gamma x delta - alpha beta K x + alpha d K \
        =>&& x =& K(gamma delta + alpha d)/(gamma delta + alpha beta K)
      $
      Let $x^* = K(gamma delta + alpha d)/(gamma delta + alpha beta K)$. Then if $beta x^* - d >= 0$, $(x^*, (beta x^* - d)/delta)$ is an nonnegative equilibrium. That is, for the sake of nonnegative equilibrium, we have
      $
        beta K(gamma delta + alpha d)/(gamma delta + alpha beta K) - d >= 0 
      $
      Then
      $
        && beta K gamma delta + alpha beta d K - d gamma delta - alpha beta d K >= 0 \
        =>&& beta K gamma delta  - d gamma delta >= 0 \
        =>&& beta K >= d
      $
      Therefore, if $beta K >= d$, $(x^*, y^*)$ is a nonnegative equilibrium, where $x^* = K(gamma delta + alpha d)/(gamma delta + alpha beta K)$ and $y^* = (beta x^* - d)/delta$. 
      
  +
    The Jacobian of the system is
    $
      J(x,y) = mat(gamma - 2x/K -alpha y, - alpha x; beta y, beta x - d - 2 delta y)
    $
    - 
      At $(x,y) = (0,0)$, 
      $
        J(0,0) = mat(gamma, 0; 0, - d).
      $
      Then the eigenvalues are $lambda_1 = gamma > 0$ and $lambda_2 = - d < 0$. Thus $(0,0)$ is unstable and its saddle point

    -
      At $(x,y) = (K,0)$,
      $
        J(K,0) = mat(gamma - 2gamma, -alpha K; 0, beta K - d) 
      $
      Then the eigenvalues are $lambda_1 = - gamma < 0$ and $lambda_2 = beta K - d$. Hence, if $beta K < d$, we have $(K,0)$ is locally asymptotically stable. Otherwise, if $beta K > d$, we have $(K,0)$ is a unstable and its saddle point.
      
    -
      At $(x,y) = (x^*, y^*)$, where $x^* = K(gamma delta + alpha d)/(gamma delta + alpha beta K), y^* = (beta x^* - d)/delta$ and $beta K >= d$, we have
      $
        J := J(x^*, y^*) =& mat( gamma - 2 x^(*)/K - alpha y^*, - alpha x^*; beta y^*, beta x^* - d - 2 delta y^* ) \
        =& mat(-(gamma x^(*))/K, - alpha x^*; beta y^*, -delta y) & quad & "by" #ref(<eq:4.17.2>)\
      $
      Suppose $lambda_1, lambda_2$ are the eigenvalues of $J$. Then
      $
        lambda_1 + lambda_2 = tr(J) = - (gamma x^(*))/K - delta y^(*) < 0
      $
      and
      $
        lambda_1 lambda_2 = det(J) = (gamma x^(*))/K delta y^(*) + alpha beta x^(*) y^(*) > 0. 
      $
      Therefore, $lambda_1, lambda_2$ are have negative real parts. Thus, $(x^*, y^*)$ is locally asymptotically stable.
    
  +
    - 
      At the saddle point $(0,0)$, the stable manifold is the $y$-axis, clearly. 

    - 
      At the saddle point $(K,0)$ where $beta K > d$, the eigenvector $v = mat(display(v_1),display(v_2))^T$  of $-gamma$ satisfied
      $
        (J(K,0) + gamma I)v = mat(0, - alpha K; 0, beta K - d + gamma)mat(v_1; v_2) = mat(0;0)
      $
      Then $-alpha K v_2 = 0 => v_2 = 0$. Thus, the stable manifold is the $x$-axis.

  +
    - 
      If $beta K - d < 0$, then $(K,0)$ is the unique stable equilibrium. Since $x(t) < K$ when $t >= T$ for some $T >= 0$, we have
      $
        beta x - d <  beta K - d < 0 "for" t >= T
      $
      Then 
      $
        (dif y)/(dif t) <= - delta y^2
      $
      This implies that $y(t) -> 0$ as $t -> infinity$. Hence, $(x(t), y(t)) -> (K,0)$ as $t -> infinity$. Therefore, $(K,0)$ is globally asymptotically stable.

    -
      If $beta K - d > 0$, 
]

