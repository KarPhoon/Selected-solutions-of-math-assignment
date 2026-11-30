
#import "preamble.typ": *

#counter(heading).update(2)
= Homework 3

#problem[
  For given $a < c < d < b$, we want to construct a cutoff function $rho : RR -> [0, infinity)$ such that $rho in C^infinity(RR)$, $rho(x) = 0$ for $x in (-infinity, a) union (b, infinity)$, $rho(x) = 1$ for $x in [c, d]$, and $0 <= rho(x) <= 1$ for $x in [a, c] union [d, b]$. The key idea is to utilize the Cauchy function
  $
  phi(x) := cases(
    e^(-1/(x^2)) quad  &"," x > 0,
    0 &"," x <= 0.
  )
  $
  A fact is $phi in C^infinity(RR)$, which you shall prove if it is new to you!

  + Define
    $
    phi_(a b)(x) := (integral_(a)^(x) phi(s-a) phi(b-s) d s) / (integral_(a)^(b) phi(s-a) phi(b-s) d s) quad "for" quad x in RR.
    $
    Show $phi_(a b) in C^infinity(RR)$, $0 <= phi_(a b)(x) <= 1$, $phi_(a b)(x) = 0$ for $x in (-infinity, a]$, and $phi_(a b)(x) = 1$ for $x in [b, infinity)$.

  + Show that $rho(x) := phi_(a c)(x) (1 - phi_(d b)(x))$ is the desired cutoff function.

  + The cutoff function in the lecture note is for the case
    $
    a = -2, quad c = -1, quad d = 1, quad b = 2.
    $
    Show that there is a constant $k > 0$ such that $|rho'(x)| <= k$ for $x in RR$.
]
#answer[
  The Cauchy function
  $
    phi(x) := 
    cases(
      e^(-1/x^2) & quad &  "if" x > 0 ,
      0 & quad & "if" x <= 0
    ) 
  $ 
  is $C^(oo)(RR)$ (ref: Spivak's Calculus, p.345-347 @spivak2006calculus).

  +
    First we need to check $phi$ is well-defined. Since $s-a > 0$ and $b-s > 0$ for $s in (a,b)$,  
    $
      phi(s-a)phi(b-s) = e^(-1/(s-a)^2)e^(-1/(b-s)^2) > 0
    $
    for $s in (a,b)$. Hence, $integral_(a)^(b)phi(s-a)phi(b-s)dif s > 0$. Hence, $phi_(a b)$ is well-defined.

    - 
      By fundamental theorem of calculus, $(dif )/(dif x) integral_(a)^(x) phi(s-a)phi(b-s)dif s = phi(s-a)phi(b-s)$. Since finite product of $C^(oo)$ functions is $C^(oo)$, $phi(s-a)phi(b-s) in C^(oo)$. Therefore, $integral_(a)^(x) phi(s-a)phi(b-s)dif s in C^(oo)$.

    - 
      For $x in (-oo,a]$,
      $
        integral_(a)^(x)phi(s-a)phi(b-s)dif s = 0 & quad & "since" phi(s-a) = 0 "for" s <= a 
      $
      Thus, $phi_(a b)(x) = 0$ for $x in (-oo,a]$.

    -
      For $x in [b,oo)$,
      $
        phi_(a b)(x) =& (integral_(a)^(b)phi(s-a)phi(b-s)dif s + integral_(b)^(x)phi(s-a)phi(b-s)dif s)/(integral_(a)^(b)phi(s-a)phi(b-s)dif s) \
        =& 1 + (integral_(b)^(x)phi(s-a)phi(b-s)dif s)/(integral_(a)^(b)phi(s-a)phi(b-s)dif s) \
        =& 1 quad "since" phi(b-s) = 0 "for" s >= b
      $
      Thus, $phi_(a b)(x) = 1$ for $x in [b,oo)$.

    -
      For $x in (a,b)$, we have $[a,x] subset [a,b]$, so
      $
        &0 <= integral_(a)^(x) phi(s-a)phi(b-s)dif s <= integral_(a)^(b) phi(s-a)phi(b-s)dif s quad "since" phi > 0 \
        =>& 0 <= (integral_(a)^(x) phi(s-a)phi(b-s)dif s)/(integral_(a)^(b) phi(s-a)phi(b-s)dif s) <= 1 \
      $
      Hence, $phi_(a b)(x) in [0,1]$ for $x in (a,b)$. With previous results, we have $0 <= phi_(a b)(x) <= 1$ for all $x in RR$.  
  
  +
    - 
      For $x in [c,b]$, $phi_(a c)(x) = 1$, $phi_(d b)(x) = 0$ by part (i). Thus $rho(x) = phi_(a c)(x)(1 - phi_(d b)(x)) = 1(1-0) = 1$ on $[c,b]$.

    -
      For $x in (-oo,a)$, $phi_(a c)(x) = 0$, $phi_(d b)(x) = 0$ by part (i). Thus $rho(x) = phi_(a c)(x)(1 - phi_(d b)(x)) = 0(1-0) = 0$ on $(-oo,a)$.
    - 
      For $x in (b,oo)$, $phi_(a c)(x) = 1$, $phi_(d b)(x) = 1$ by part (i). Thus $rho(x) = phi_(a c)(x)(1 - phi_(d b)(x)) = 0(1-1) = 0$ on $(b,oo)$.
    -
      For $x in [a,c] union [d,b]$, $phi_(a c)(x), phi_(d b)(x) in [0,1]$ by part (i). Thus $rho(x) = phi_(a c)(x)(1 - phi_(d b)(x)) in [0,1]$ on $[a,c] union [d,b]$. 
    -
      $rho = phi_(a c)(x)(1 - phi_(d b)(x))$ is $C^(oo)$ since $C^(oo)$ functions are closed under finite product and sum. 

    Therefore, $rho$ is the desired cutoff function.

  +
    In this case
    $
      rho(x) = phi_(-2,-1)(x)(1 - phi_(1,2)(x))
    $ 
    By part (ii), we know $rho(x)$ is $0$ outside $(-2,2)$, so $rho'(x) = 0$ outside $(-2,2)$. 
    
    $rho'$ is continuous on $(-2,2)$ since $rho$ is $C^(oo)$ on $(-2,2)$. Since $rho'$ is continuous on compact set $[-2,2]$, $rho'$ is bounded on $[-2,2]$. Hence, $rho'$ is bounded on $RR$. We take $k = sup abs(rho'(x))$. Therefore, $abs(rho'(x)) <= k$ for $x in RR$.  
]

#problem[
  Consider the linear ODEs
  $
  dot(x) = -lambda_1 x, \
  dot(y) = -lambda_2 y,
  $
  with $0 < lambda_1 < lambda_2$. Depending on $lambda_1$ and $lambda_2$, determine all flow-invariant one-dimensional manifolds that are tangent to the $x$-axis and determine their smoothness class.
]
#answer[
  
]


#problem[
  Calculate the Taylor expansion of the stable manifold and unstable manifold of $(0,0)$ for the ODEs
  $
  dot(x) =& -x - y^2, \
  dot(y) =& y + x^2,
  $
  up to the fifth order.
]
#answer[
  
]


#problem[
  Consider the upside-down damped pendulum ODE with damping $alpha > 0$,
  $
  dot(phi.alt) + alpha dot(phi.alt) - sin(phi.alt) = 0.
  $

  + Let $W_("loc")^s = {(phi.alt, dot(phi.alt)) = (phi.alt, h(phi.alt)) : -epsilon < phi.alt < epsilon}$ be the local stable manifold of the equilibrium $(phi.alt, dot(phi.alt)) = (0,0)$. Determine the expansion of
    $
    h(phi.alt) = sum_(k=0)^(N) h_k phi.alt^k + O(phi.alt^(N+1)) quad "for" quad N = 3.
    $

  + Use a computer to plot the phase portrait for $phi.alt in [-10 pi, 10 pi]$ for $alpha = 1$ and $alpha = 10$, respectively. Specify the global stable manifold of $(0,0)$. Explain the features of the phase portrait.

  + (extra 1 point) Describe the behavior of solutions as $alpha -> 0^+$.

  + (extra 2 points) How does the large-time behavior of orbits differ above and below the global stable manifold? Prove it and give your interpretation. Hint: Check that $V(phi.alt, dot(phi.alt)) := 1/2 dot(phi.alt)^2 + cos(phi.alt)$ is a Lyapunov function, since it decreases along every orbit. Use LaSalle's invariance principle to conclude that every orbit converges to one of the equilibria as $t -> infinity$.
]
#answer[
  
]
