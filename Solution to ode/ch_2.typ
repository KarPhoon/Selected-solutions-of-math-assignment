#import "preamble.typ": *

#counter(heading).update(1)
=
//exercise 2.1
#(exercise-counter.update)((2,0))
#exercise[
  Find a bounded sequence ${f_m}_(m=1)^(infinity) subset.eq C(I), I = [a,b]$ such
  that there is no convergent subsequence.
]
#answer[
  Let
  $
    f_m (x) = ((x - a)/(b-a))^(m) quad x in [a,b] 
  $
  Then $0 <= f_m(x) <= 1$ for all $x in [a,b]$. However, for any subsequence ${f_(m_k)}_(k=1)^(infinity)$,
  $
    f_(m_k) (x) = 
    cases(
      0 & quad & "for" x in [a.b) ,
      1 & quad & "for" x = b
    ) 
  $
  Thus $lim_(k -> oo) f_m_k in.not C(I)$. Therefore, there is no convergent subsequence of ${f_m}_(m=1)^(infinity)$.
]

//exercise 2.2
#(exercise-counter.update)((2,1))
#exercise[
  Let $J = [a,b]$, $a,b < infinity$ and $cal(F)$ be a subset of $C(J)$. Show
  that if each sequence in $cal(F)$ contains a uniformly convergent subsequence, then $cal(F)$ is both equicontinuous and uniformly bounded.
]
#answer[
  For the sake of contradiction, assume $cal(F)$ is not equicontinuous. Then for any $epsilon > 0$ and $n > 0$ and fix $t_0 in J$, there exist $f_n in cal(F)$ and $s_n in J$ with $abs(s_n-t_0) < 1/n$ such that
  $
    abs(f_n (s_n) - f_n (t_0)) >= epsilon 
  $<eq:2.2.1>
  Since ${f_n}_(n=1)^(oo)$ contains a uniformly convergent subsequence ${f_n_k}_(k=1)^(oo)$ which converges to $f in cal(F)$, we have for any $epsilon > 0$ there exist $N$ such that $k >= N$ implies
  $
    abs(f_n_k (t) - f(t)) < epsilon/3
  $
  for any $t in J$. 

  Since $f(x)$ is continuous on compact set $J$, $f$ is uniformly continuous on $J$, we have for any $epsilon > 0$, there exist $delta > 0$ such that $abs(s - t) < delta$ implies
  $
    abs(f(s) - f(t)) < epsilon/3
  $
  

  Hence, for sufficiently large $k$ such that $1/n_k < delta$, we have 
  $
    & abs(f_n_k (s_n_k) - f_n_k (t_0)) \
    <=& abs(f_n_k (s_n_k) - f(s_n_k)) + abs(f(s_n_k) - f(t_0)) + abs(f(t_0) - f_n_k (t_0)) \
    <& epsilon #<eq:2.2.2>
  $
  This is a contradiction between @eq:2.2.1 and @eq:2.2.2. Therefore, $cal(F)$ is equicontinuous.

  For the sake of contradiction, assume $cal(F)$ is not uniformly bounded. Then for any $n$, there exist $x_n in J$ and $f_n in cal(F)$ such that
  $
    abs(f_n (x_n)) > n 
  $<eq:2.2.3>
  Since ${f_n}_(n=1)^(oo)$ contains a uniformly convergent subsequence ${f_n_k}_(k=1)^(oo)$ on $J$, ${f_n_k}_(n=1)^(oo)$ is uniformly bounded. Thus there exist $M$ such that
  $
    abs(f_n_k (x)) <= M quad "for all" x in J
  $<eq:2.2.4>
  Take $n$ sufficiently large such that $n > M$, we have a contradiction @eq:2.2.3 and @eq:2.2.4. Therefore, $cal(F)$ is uniformly bounded.  
]

#note[
    Exercise 2.2 $=>$ condiction of Arzela-Ascoli Theorem. However, the converse is not true. 
  ]

//exercise 2.3
#(exercise-counter.update)((2,2))
#exercise[
  Consider initial value problem
  $
    (dif y)/(dif t) = f(t,y) = cases(
      (4t^3 y)/(t^4 + y^2)\, & quad & (t,y) != (0,0),
      0\, & quad & (t,y) = (0,0)
    )
  $
  and $y(0) = 0$. Verify that $f(t,y)$ is continuous at $(t,y) = (0,0)$ but does
  not satisfy the Lipschitz condition. Show that the initial value problem has
  infinitely many solutions
  $
    y(t) = c^2 sqrt(-t^4 + c^4)
  $
  for $c in RR$.
]
#answer[
  For any $epsilon > 0$,
  $
    abs((4t^(3)y)/(t^(4) + y^2)) <= abs(4t^(3)y)/(2sqrt(t^4 y^2)) <= abs(2t^(3)y)/(t^2 y) = 2abs(t) <= epsilon
  $
  for any $abs((t,y)) < epsilon/2$. Hence, $f(t,y)$ is continuous at $(t,y) = (0,0)$.

  For the sake of contradiction, assume $f(t,y)$ satisfies the Lipschitz condition in $x$ at $t = 0$ . Then there exist $L > 0$ such that
  $
    abs(f(0,y) - f(0,0)) < L abs(y - 0) quad "for all" y != 0 
  $
  That is
  $
    abs(1/y) <= L abs(y) quad "for all" y != 0
  $
  or
  $
     1/L <= abs(y)^2 quad "for all" y != 0
  $
  But this contradicts for $y < 1/L^2$. Therefore, $f(t,y)$ does not satisfy the Lipschitz condition in $x$ at $t = 0$. 
]


//exercise 2.4
#(exercise-counter.update)((2,3))
#exercise[
  Show that if $g in C^1 (RR)$ and $f in C(RR)$ then the solution of
  I.V.P.
  $
    y'' + f(y)y' + g(y) = 0, quad y(t_0) = A, quad y'(t_0) = B
  $
  exists locally, is unique and can be continued so long as $y$ and $y'$ remains
  bounded.
  
  Hint: Let $z = y' + F(y)$ where $F$ is any anti-derivative of $f$, and convert
  the equation to an equation of $(y,z)$.
]
#answer[
  Let $z = dot(y) + F(y)$ where $F$ is any anti-derivative of $f$, and let $x = (y,z)$. Then the I.V.P. of this exercise is equivalent to the I.V.P. 
  $
    cases(
      dot(x) = G(x) := (z - F(y), -g(y)),
      x(t_0) = (A, B + F(A))
    )
  $<eq:2.4.1>
  Sine $G(x) in C^(1)(RR^2)$, we have local existence and uniqueness of the solution of @eq:2.4.1 on $[t_0 - epsilon, t_0 + epsilon]$ for some $epsilon > 0$ by Corollary 2.2.3. Moreover, as $y$ and $y'$ remain bounded (that is $x$ remain bounded), we can set new initial condition to continue the solution by Corollary 2.2.3.
]

//exercise 2.5
#(exercise-counter.update)((2,4))
#exercise[
  If $f : W subset.eq RR^n -> RR$ is locally Lipschitz and $A subset.eq W$ is a compact set, then $f|_A$ is Lipschitz.
]
#answer[
  If $f: W subset.eq RR^(n) -> RR$ is locally Lipschitz. For any $w in W$, there exist $delta_(w) > 0$ and $L_(w)$ such that $x in B(w,delta_(w)) inter W$ implies 
  $
    abs(f(x) - f(w)) <= L_(w) abs(x - w)
  $
  Since $A$ is compact, there exist finite $w_n in A$ such that
  $
    A subset.eq union.big_(n=1)^(k) B(w_n,delta_(w_n))
  $
  By The Lebesgue covering lemma (see Royden real analysis p.201), there exist Lebesgue number $epsilon > 0$ such that for any $a in A$, we have $B(a,epsilon) subset.eq B(w_n,delta_(w_n))$ for some $n$. Thus for any $a_1,a_2 in A$,
  - 
    If $abs(a_1-a_2) < epsilon$, then there exist $n$ such that $a_1,a_2 in B(w_n, delta_w_n)$. Hence, 
    $
      abs(f(a_1) - f(a_2)) <= L_(w_n)abs(a_1 - a_2) 
    $

  -
    If $abs(a_1-a_2) >= epsilon$. Since $f$ is continuous on compact set $A$, $f$ is bounded on $A$. Let $M = sup_(x in A)f(x)$. Then
    $
      abs(f(a_1) - f(a_2)) <= 2M <= (2M)/epsilon abs(a_1 - a_2)
    $
  
  Let $L = max(max_(1<=n<=k)(L_w_n), (2M)/epsilon)$. Hence, for any $a_1, a_2 in A$,  
  $
    abs(f(a_1) - f(a_2)) <= L abs(a_1 - a_2)
  $
  Therefore, $A|_f$ is globally Lipschitz.
]


//exercise 2.6
#(exercise-counter.update)((2,5))
#exercise[
  Prove that any solution of the system $x' = f(t,x)$ can be
  extended indefinitely if $abs(f(t,x)) <= k abs(x)$ for all $t$ and all $abs(x) >= r$, $r,k > 0$.
]
#answer[
  Let $x(t)$ be the maximal solution $x' = f(t,x)$ on $(a,b)$. For the sake of contradiction, assume $b < infinity$. Since $x(t)$ on $a,b$ is the maximal solution, we have 
  $
    lim_(t -> b^-) abs(x(t)) = oo
  $<eq:2.6.1>
  Thus there exists $t_0 in (a,b)$ such that $abs(x(t)) >= r$ for all $t in [t_0,b)$. Then $abs(f(t,x)) <= k abs(x)$ for all $t in [t_0,b)$. Hence,
  $
    abs(x(t)) =& abs(x(t_0)) + abs(integral_(t_0)^(t) f(s,x(s)) dif s) \
    <=& abs(x(t_0)) + integral_(t_0)^(t) k abs(x(s)) dif s 
  $
  on $[t_0,b)$. By Gronwall inequality,
  $
    abs(x(t)) <= abs(x(t_0)) e^(k(t - t_0)) quad "for all" t in [t_0,b)
  $
  Thus, 
  $
    lim_(t -> b^(-)) abs(x(t)) <= lim_(t -> b^(-)) abs(x(t_0)) e^(k(t-t_0)) <= abs(x(t_0))e^(k(b-t_0))
  $<eq:2.6.2>
  This shows a contradiction between @eq:2.6.1 and @eq:2.6.2. Hence, $b = infinity$. Similarly, we have $a = -oo$. Therefore, any solution of the system $x' = f(t,x)$ can be extended indefinitely if $abs(f(t,x)) <= k abs(x)$ for all $t$ and all $abs(x) >= r$, $r,k > 0$.
]


//exercise 2.7
#(exercise-counter.update)((2,6))
#exercise[
  Let $K = K(x, y) : [a, b] times [a, b] -> RR$ be continuous with $0 <= K(x, y) <= d$ for all $x, y in [a, b]$. Let $2(b - a)d <= 1$ along with $u_0(x) equiv 0$ and $v_0(x) equiv 2$. Then the iterates

  $ u_(n+1)(x) = integral_a^b K(x, y)u_n (y) dif y + 1, $

  $ v_(n+1)(x) = integral_a^b K(x, y)v_n (y) dif y + 1, $

  converge uniformly on $[a, b]$ to an unique solution $u in X = C[a, b]$ of the integral equation

  $ u(x) = integral_a^b K(x, y)u(y) dif y + 1, quad x in [a, b] $

  where $u_0(x) <= u_1(x) <= ... <= u_1(x) <= v_0(x)$.
]
#answer[
  Let $T:X->X$ be the map defined by
  $
    (T w)(x) = integral_(a)^(b) K(x,y)w(y)dif y 
  $
  For any $w_1, w_2 in X$ and $x in [a,b]$,
  $
    abs((T w_1)(x) - (T w_2)(x)) \=& abs(integral_a^b K(x,y)(w_1(y) - w_2(y)) dif y) \
    <=& integral_(a)^(b) d abs(w_1(y) - w_2(y)) dif y & quad & "since" 0 <= K(x,y) <= d \
    <=& integral_(a)^(b) d norm(w_1 - w_2)_(oo) dif y \
    <=& 1/2 norm(w_1 - w_2)_(oo) & quad & "since" 2(b-a)d <= 1
  $
  Thus 
  $
    norm(T w_1 - T w_2)_(oo) <= 1/2 norm(w_1 - w_2)_(oo)
  $<eq:2.7.1>
  Since $T$ is a contraction map, there exist a unique $w in X$ such that $T w = w$ by Banach fixed-point theorem.

  For any $w_0 in X$, let $w_n = T^(n) w_0$, we have
  $
    abs(w_n (x) - w(x)) =& abs(T^(n)w_(0)(x) - w(x)) \
    <=& norm(T^(n)w_(0) - w)_(oo) \
    =& norm(T^(n)w_(0) - T^(n)w)_(oo) & quad & "since" w "is fixed point" \
    <=& 1/2 norm(T^(n-1)w_(0) - T^(n-1)w)_(oo) & quad & "by" #ref(<eq:2.7.1>) \
    dots.v#h(0.25em)& \
    <=& 1/2^n norm(w_(0) - w)_(oo)
  $
  This shows that $w_n$ converges uniformly to $w$ on $[a,b]$. Hence, $u_n, v_n$ converge uniformly to an unique solution $w$ with the integral equation
  $ 
    w(x) = integral_a^b K(x, y)w(y) dif y + 1 
  $
  Moreover, if $u <= v$ for $u, v in X$, we have
  $
    && integral_a^b K(x,y)u(y) dif y + 1 <=& integral_a^b K(x,y)v(y) dif y + 1 & quad & "since" K(x,y) >= 0 \
    =>&& (T u)(x) <=& (T v)(x) \
  $
  Thus $T$ is monotonicity increasing operator pointwise on $[a,b]$. For $ n = 1$,
  $
    u_1(x) =& T u_0(x) \
    =& integral_a^b K(x,y)u_0(y) dif y + 1 \
    =& integral_a^b K(x,y) 0 dif y + 1 \
    =& 1
  $
  and
  $
    v_1 =& T v_0(x) \
    =& integral_a^b K(x,y)v_0(y) dif y + 1\
    =& 2 integral_a^b K(x,y) dif y + 1 \
    <=& 2 & quad & "since" K(x,y) <= d "and" 2(b-a)d <= 1
  $
  Therefore, by monotonicity of $T$ and induction, we have
  $
    u_0(x) <= u_1(x) <= ... <= u_1(x) <= v_0(x)
  $
  
]

//exercise 2.8
#(exercise-counter.update)((2,7))
#exercise[
  Consider the pendulum equation with constant torque
  $
    theta'' = a - sin theta, quad theta(0,a) = 0, quad theta'(0,a) = 0
  $
  Compute $lr(frac(partial, partial a)theta(t,a)|)_(a=0)$.
]
#answer[
  Let $phi(t) = lr((partial )/(partial a)theta(t,a)|)_(a=0)$. Then
  $
    phi(0) = lr((partial )/(partial a)theta(0,a)|)_(a=0) = (partial )/(partial a) 0 =0, quad phi'(0) = lr((partial )/(partial a)theta'(0,a)|)_(a=0) = (partial )/(partial a) 0 = 0
  $
  and
  $
    phi''(t) =& lr((partial^2)/(partial t^2 partial a) theta(t,a)|)_(a=0) \ 
    =& lr((partial^2)/(partial a partial t^2 )theta(t,a)|)_(a=0) \
    =& lr((partial )/(partial a)(a - sin (theta(t,a)))|)_(a=0) \
    =& 1 - cos (theta(t,0)) [(partial )/(partial a) theta(t,a)]_(a=0) \
    =& 1 - cos (theta(t,0)) phi(t) #<eq:2.8.1>
  $

  For $a = 0$,
  $
    theta'' = - sin theta(t,0), quad theta(0,0) = 0, quad theta'(0,0) = 0
  $
  Assume the solution $theta(t,0)$ is constant in $t$. Then $theta(t,0) = 0$ by $theta(0,0) = 0$. Since 
  $
    abs((sin theta_1 - sin theta_2)/(theta_1 - theta_2)) = abs(cos(c)) < 1 quad "for some" c "between" theta_1 "and" theta_2
  $ 
  by mean value theorem, $-sin theta$ is Lipschitz continuous. Thus $theta(t,0) = 0$ is the unique solution by Picard–Lindelöf theorem. Hence, @eq:2.8.1 becomes
  $
    phi''(t) = 1 - phi(t) 
  $
  or
  $
    phi''(t) + phi(t) = 1 
  $
  The general solution of this equation is
  $
    phi(t) = 1 + A cos t + B sin t 
  $
  Substituting $phi(0) = 0$ and $phi'(0) = 0$, we have $A = -1$, $B = 0$. Hence, $phi = 1 - cos t$. Therefore,
  $
    lr((partial )/(partial a)theta(t,a)|)_(a=0) = 1 - cos t
  $
]


//exercise 2.9
#(exercise-counter.update)((2,8))
#exercise[
  Let $f : RR -> RR$ be $C^k$ with $f(0) = 0$. Then $f(x) = x g(x)$,
  $g in C^(k-1)$.
]
#answer[
  For any $x in RR$,
  $
    f(x) - f(0) = integral_0^(x) f'(t)dif t 
  $
  Since $f(0)=0$, 
  $
    f(x) = integral_0^(x) f'(t)dif t  
  $
  Let $t = s x$, we have
  $
    f(x) =& integral_(0)^(1) f'(s x) x dif s \
    =& x integral_(0)^(1) f'(s x) dif s \
  $
  Let $g(x) = integral_(0)^(1)f'(s x)dif s$. Then $f(x) = x g(x)$. Moreover,
  $
    g^((k-1))(x) =& integral_(0)^(1) (partial^(k-1))/(partial x^(k-1)) f^((1))(s x) dif s & quad & "by the Leibniz integral rule" \
    =& integral_(0)^(1) s^(k-1) f^((k))(s x) dif s \
    in& C^(0) & quad & "since" f in C^(k)
  $
  Hence, by induction, $g in C^(k-1)$.
]

//exercise 2.10
#(exercise-counter.update)((2,9))
#exercise[
  Prove the second part of Theorem 2.6.1.
]

//exercise 2.11
#(exercise-counter.update)((2,10))
#exercise[
  Let the continuous function $f(t,x)$ be nondecreasing in $x$ for
  each fixed value of $t$ and let $x(t)$ be a unique solution of the differential
  equation $frac(dif x, dif t) = f(t,x)$ on an interval $[a,b]$. If the continuous function $y(t)$
  satisfies the integral inequality
  $
    y(t) <= x(a) + integral_a^t f(s,y(s)) dif s
  $
  for $a <= t <= b$, then $y(t) <= x(t)$ on $[a,b]$.
  
  A solution $x(t)$ is said to be a unique solution of the differential equation $frac(dif x, dif t) = f(t,x)$ on a interval $[a,b]$ if for every solution $y$ on $[a,b]$ of
  this equation with $y(a) = x(a)$, we have that $y(b) <= x(b)$.
]
#answer[
  Let 
  $
    z(t) = x(a) + integral_(a)^(t)f(s,y(s))dif s  
  $
  Since $f(t,x)$ is nondecreasing in $x$ and $y(t) <= z(t)$, we have
  $
    f(t,y(t)) <= f(t,z(t)) 
  $
  Thus
  $
    z'(t) <= f(t,z(t)) "for" t in $[a,b]$  
  $<eq:2.11.1>
  Let
  $
    x'_n =& f(t,x_n) + 1/n \
    x_n (a) =& x(a)
  $
  Then from the continuously dependence on initial conditions and parameters, we have $x_n (t) -> x(t)$ uniformly on $[a,b]$. It is suffices to show that $z(t) <= x_n (t)$ for $n$ sufficiently large (since 
  $lim_(n -> oo) x_n (t) = x(t)$ uniformly on $[a,b]$). 

  For the sake of contradiction, assume there exists large $n$ such that there exist $t_1, t_2$ with $a < t_1 < t_2 < b$ satisfying
  $
    z(t) >& x_n (t) quad "for" t in (t_1,t_2) \
    z(t_1) =& x_n (t_1) \
  $
  Then for $t > t_1$ and $t$ near $t_1$, we have 
  $
    (z(t) - z(t_1))/(t - t_1) > (x_n (t) - x_n (t_1))/(t - t_1) 
  $<eq:2.11.2>
  Let $t -> t_1$ in @eq:2.11.2, then it follows that
  $
    z'(t_1) >=& x'_n (t_1) \
    =& f(t, x_n (t_1)) + 1/n \
    =& f(t, z(t_1)) + 1/n\ 
    >& f(t, z(t_1)) 
  $
  This contracts to @eq:2.11.1. Thus $z(t) <= x_n (t)$ on $[a,b]$ for sufficiently large $n$. Hence,
  $
    z(t) <= lim_(n -> oo) x_n (t) = x(t) "for" t in [a,b] 
  $
  Therefore, $y(t) <= x(t)$ for $t in [a,b]$. 
]


//exercise 2.12
#(exercise-counter.update)((2,11))
#exercise[
  Consider $dot(x) = f(x)$, $f : D subset.eq RR^n -> RR^n$ is of K-type on $D$ and
  $x_0, y_0 in D$. Let $<_r$ denote any of the relations $<=$, $<$, or $<<$. If $x_0 <_r y_0$, $t > 0$
  and the solutions $phi(t,x_0)$, $phi(t,y_0)$ are defined then $phi(t,x_0) <_r phi(t,y_0)$.
]
#answer[
  
]


//exercise 2.13
#(exercise-counter.update)((2,12))
#exercise[
  Consider the system $frac(dif x, dif t) = f(x)$, where $f : D -> RR^n$, $D$ is
  a convex domain in $RR^n$. We say that the system is a cooperative system if $frac(partial f_i, partial x_j)(x) >= 0$, $i != j$, $x in D$ and a competitive system if $frac(partial f_i, partial x_j)(x) <= 0$, $i != j$,
  $x in D$. Show that
  #set enum(numbering: "(1)")
  + 
    if $phi(t)$ and $psi(t)$ are solutions of a cooperative system $frac(dif x, dif t) = f(x)$ and $phi(0) <= psi(0)$, then $phi(t) <= psi(t)$ for all $t >= 0$.
    
  + 
    if $n = 2$ and $phi(t), psi(t)$ are solutions of competitive system $frac(dif x, dif t) = f(x)$, $phi_1(0) <= psi_1(0)$, $phi_2(0) >= psi_2(0)$, then $phi_1(t) <= psi_1(t)$, $phi_2(t) >= psi_2(t)$ for all $t > 0$.
]
#answer[
  #set enum(numbering: "(1)")
  +
    For any $phi, psi$, let 
    $
      G(r) = f_i (phi + r(psi - phi))
    $
    Then 
    $
      G'(r) =& sum_(j=1)^(n) (partial f_i)/(partial x_j)(phi + r(psi - phi))dot.c (dif )/(dif r)(phi_(j) + r(psi_j - phi_j)) \
      =& sum_(j=1)^(n) (partial f_i)/(partial x_j)(phi + r(psi - phi))(psi_j - phi_j)
    $
    Then by fundamental theorem of calculus, we have
    $
      f_i (psi) - f_i (phi) =& G(1) - G(0) = integral_(0)^(1) sum_(j=1)^(n) (partial f_i)/(partial x_j)(phi + r(psi - phi))(psi_j - phi_j) dif r \
    $
    If $phi <= psi$ and $phi_i = psi_i$, then
    $
      f_i (psi) - f_i (phi) =& integral_(0)^(1) sum_(j != i)^(n) (partial f_i)/(partial x_j)(phi + r(psi - phi))(psi_j - phi_j) dif r \
      >=& 0 quad  "since" (partial f_i)/(partial x_j)(x) >= 0 "for" i != j \
    $
    Therefore, $f(x)$ is type $K$. By Kamke theorem (Theorem 2.6.3), if $phi(t)$ and $psi(t)$ are solutions of a cooperative system $frac(dif x, dif t) = f(x)$ and $phi(0) <= psi(0)$, then $phi(t) <= psi(t)$ for all $t >= 0$.

  +
    Let $P: RR^2 -> RR^2$ be defined by $P(x_1,x_2) = (x_1, -x_2)$. By change of variables $(y_1,y_2) = P(x_1,x_2)$, we have system
    $
      y'_1 = f_1(y_1, -y_2), quad y'_2 = -f_2(y_1, -y_2)
    $<eq:2.13.1>
    For any $phi(t), psi(t)$ of competitive system $frac(dif x, dif t) = f(x)$ with $phi_1(0) <= psi_1(0)$, $phi_2(0) >= psi_2(0)$, we have $P(phi(0)) <= P(psi(0))$. Moreover, $P(phi(t)), P(psi(t))$ are solutions of @eq:2.13.1. Hence, by part (1), we have $P(phi(t)) <= P(psi(t))$ for all $t >= 0$. That is $phi_1(t) <= psi_1(t)$, $phi_2(t) >= psi_2(t)$ for all $t > 0$.   
]



//exercise 2.14
#(exercise-counter.update)((2,13))
#exercise[
  Let $f in C(D)$, $D subset.eq RR^n$ and let $f$ be smooth enough so that
  solutions $psi(t,tau,xi)$ of
  $
    x' = f(x), quad x(tau) = xi
  $<eq:2.14.1>
  are unique. Show that $psi(t,tau,xi) = psi(t-tau,0,xi)$ for all $xi in D$, all $tau in RR$ and all $t$ such that $psi$ is defined.
]
#answer[
  For any $t$ such that $psi(t, tau, xi)$ is defined, we let
  $
    y(t) =& psi(t,tau,xi) \
    z(t-tau) =& y(t) \
  $  
  Then $y(t)$ is the unique solution of
  $
    y(tau) =& xi \
    y'(t) =& f(y(t)) 
  $
  Thus $y(t) = psi(t,tau,xi)$ when $psi(t,tau,xi)$ is defined.

  
  Moreover,
  $
    z(0) =& y(tau) = xi \
    z'(t-tau) =& y'(t) = f(y(t)) = f(z(t-tau)) = f(z(s))
  $
  Hence,$z(t-tau)$ is the unique solution of
  $
    x' = f(x), quad x(0) = xi
  $
  This implies $z(t-tau) = psi(t-tau, 0 ,xi)$. Therefore,
  $
    psi(t, tau, xi) = y(t) = z(t - tau) = psi(t - tau, 0, xi) 
  $
  for all $xi in D$, all $tau in RR$ and all $t$ such that $psi$ is defined.
]

//exercise 2.15
#(exercise-counter.update)((2,14))
#exercise[
  Let $f in C(D)$ and $f(t+ T,x) = f(t,x)$, i.e. $f$ is periodic in
  $t$ with period $T$ and let $f$ be smooth. Show that for any integer $m$
  $
    phi(t,t_0,xi) = phi(t+ m T, t_0 + m T, xi),
  $
  where $phi(t,t_0,xi)$ regarded as a function in $t$ is the unique solution of the
  I.V.P.
  $
    cases((dif x)/(dif t) = f(t,x),  x(t_0) = xi)
  $
]


//exercise 2.16
#(exercise-counter.update)((2,15))
#exercise[
  Let $x : RR^+ -> [a,infinity)$, $y : RR^+ -> [b,infinity)$ and $f : [a,infinity) times [b,infinity) -> RR$ be continuously differentiable and satisfy
  $
    x'(t) <= f(x(t),y(t)), quad t >= 0.
  $
  Suppose $frac(partial f, partial x)(x,y) < 0$, $frac(partial f, partial y)(x,y) > 0$ and for each $y in [b,infinity)$, there exists a unique solution $x^* = x^*(y) in [a,infinity)$ of $f(x,y) = 0$. Show that if $limsup_(t -> infinity) y(t) <= alpha$ then $limsup_(t -> infinity) x(t) <= x^*(alpha)$.
]
#answer[
  Since $limsup_(t -> oo) y(t) < alpha$, there exist $T_0 > 0$ such that 
  $
    y(t) < alpha + epsilon "for" t >= T_0
  $
  Since $(partial f)/(partial y) > 0$, we have
  $
    f(x(t),y(t)) < f(x(t), alpha + epsilon) 
  $


  Since $(partial f)/(partial x) != 0$, we have $x^*(y)$ is a continuously differentiable function by implicit function theorem. By differentiating  $f(x^*(y), y) = 0$ with respect to $y$, we have
  $
    (partial f)/(partial x) (dif x^*)/(dif y) + (partial f)/(partial y)(dif y)/(dif y) = 0 \
  $
  Then
  $
    (dif x^*)/(dif y) = ((partial f)\/(partial y))/(-(partial f)\/(partial x)) > 0 
  $
  It is equivalent to show that for any $epsilon > 0$, there exist $T > T_0$  such that $x(t) < x^*(alpha + epsilon)$ for all $t >= T$ since $x^*(y)$ is strictly increasing in $y$. 

  For the sake of contraction, assume $limsup_(t -> oo) x(t) > x^*(alpha)$. Let $M_1, M_2$ such that 
  $
    limsup_(t -> oo) x(t) > M_2 > M_1 > x^*(alpha)
  $ 
  Whenever $x(t) >= M_1$ and $t >= T_0$, we have 
  $
    x'(t) <= f(x(t), y(t)) <= f(x(t), alpha+epsilon) <= f(M_1, alpha+epsilon) =: - delta < 0 = f(x^*(alpha+epsilon), alpha+epsilon) 
  $
  If $x(t_0) > M_2$, then there exist $t_1 > 0$ such that $x(t_1) <= M_2$. (Otherwise, we have $x(t) < x(t_0) - delta(t - t_0)$ for all $t >= t_0$ which contradicts to the fact that $x(t) >= M_2$ for all $t >= t_0$.)

  If $x(t_1) <= M_2$, then $x(t) <= M_2$ for all $t >= t_1$. (Otherwise, there exist $t > t_1$ such that $x(t) > M_1$ and $x'(t) > 0$.)

  Hence, $limsup_(t -> oo) x(t) <= M_2$, which is a contradiction. Therefore, $limsup_(t -> oo) x(t) <= x^*(alpha)$. 
]

//exercise 2.17
#(exercise-counter.update)((2,16))
#exercise[
  Consider the following predator-prey system
  $ 
    cases(
      x' = gamma x (1 - x/K) - alpha x y\,,
      
      y' = y(beta x - d)\,,
      
      x(0) > 0\, quad y(0) > 0.
    ) quad gamma, K, alpha, beta, d > 0 
  $<eq:2.17.1>
  Show that the solutions $x(t)$, $y(t)$ are defined for all $t > 0$ and the solutions are positive and bounded for all $t > 0$.
]
#answer[
  Since the vector field of @eq:2.17.1 is in $C^1$, the vector field of @eq:2.17.1 is locally Lipschitz. Hence, there exist a unique maximal solution $phi(t) = (x(t), y(t))$ of @eq:2.17.1. We suppose $x(0) = x_0$ and $y(0) = y_0$.
  
  For the sake of contradiction, assume $y(t_1) < 0$ for some $t_1 > 0$. Then $y(t_0) = 0$ for some $t_0 in (0, t_1)$. Let $x_(t_0) = x(t_0)$ .Notice that $phi^*(t) := phi(t-t_0)$ is a solution of 
  $
    cases(
      x' = gamma x (1 - x/K) - alpha x y\,,
      
      y' = y(beta x - d)\,,
      
      x(0) = x_(t_0)\, quad y(0) = 0.
    ) quad gamma, K, alpha, beta, d > 0 
  $<eq:2.17.2>
  Let $z(t)$ be the solution of $x' = gamma x (1 - x/K), x(0)=0$. Then $(z(t),0)$ also a solution of @eq:2.17.2. Since the vector field of @eq:2.17.2 is continueous, vector field of @eq:2.17.2 is locally Lipschitz. Hence, there exist a unique maximal solution of @eq:2.17.2. However, the $phi^*(t) = (x(t), y(t))$ and $(z(t),0)$ are distinct since $y(t_1) < 0$. This is a contradiction. Therefore, $y(t) > 0$ for all $t > 0$. Similarly, we can show that $x(t) > 0$ for all $t > 0$. Therefore, the solutions $x(t)$, $y(t)$ are positive for all $t > 0$.

  Let $phi.alt(t)$ be the solution of $x' = gamma x(t)(1-x(t)/K), x(0) = x_0$. Then the solution $phi.alt(t)$ of the logistic equation has the following explicit expression:
  $
    phi.alt(t) = (K x_0)/((K-x_0)e^(-gamma t) + x_0) 
  $
  Since $lim_(t -> oo) phi.alt(t) = K$, $phi.alt$ is bounded by some $M$. Since $x(t)$ and $y(t)$ are nonnegative for all $t >= 0$, we have  
  $
    x'(t) <=& gamma x(t) (1-x(t)/K)  & quad & "for all" t >= 0 \
    x(0) <=&  x_0
  $
  Thus $x(t) <= phi.alt_1(t) <= M$ for all $t >= 0$.

  Let $V = beta x + alpha y$, then 
  $
    V' =& beta x' + alpha y' \
    =& beta (gamma x - gamma/K x^2 - alpha x y) + alpha y (beta x - d) \
    =& beta gamma x - (beta gamma)/K x^2  - alpha y d \
  $
  Since the quadratic term $beta gamma x - (beta gamma)/K x^2$ reach its maximun at $x = K/2$, we have
  $
    V' <=& beta gamma K/2 - beta gamma K /4 - alpha y d \
    =& (beta gamma K)/4 - alpha y d \
    <=& (beta gamma K)/4 - d (V-beta x) & quad & "since" V = beta x + alpha y\
    <=& beta gamma K /4 - d V + d beta M& quad & "since" x "is bounded by" M \
  $
  Thus for sufficiently large $V$, we have $V' < 0$. Then $V(t)$ is bounded above by some $M_V$. Hence,
  $
    && V(t) = beta x(t) + alpha y(t) <= M_(V) \
    =>&& alpha y(t) <= M_(V) & quad & "since" beta x(t) >= 0 "for all" t > =0 \
    =>&& y(t) <= M_(V)/alpha \ 
  $
  for all $t >= 0$. Therefore, $y(t)$ is bounded for all $t >= 0$. 
   
  Since the solutions $(x(t), y(t))$ of @eq:2.17.1 has a apriori bounded for $t >= 0$, $(x(t), y(t))$ is defined for all $t>=0$. 
]


//exercise 2.18
#(exercise-counter.update)((2,17))
#exercise[
  Consider the equation $dot(x) = f(t, x)$ where $f$ is continuous on $RR times RR^n$. Suppose $abs(f(t, x)) <= phi(t) abs(x)$ for all $t, x$, where $phi$ is a non-negative continuous function defined on $RR$ satisfying $integral_c^infinity phi(t) dif t < infinity$ for every $c in RR$.

  #set enum(numbering: "(1)")
  + Prove that every solution approaches to a constant as $t -> infinity$.

  + If, in addition,
    $ abs(f(t, x) - f(t, y)) <= phi abs(x - y) "for all" x, y in RR^n $
    prove that there is a one-to-one correspondence between the initial values and the limit value of the solution, that is, the map which sends the value of a solution $x$ at a fixed $t_0$ to the limit of $x$ at infinity is a bijection on $RR^n$.

    (Hint: First, take the initial time sufficient large to obtain the desired correspondence.)

  + Does the above result imply anything for the equation
    $ dot(x) = -x + a(t)x, $
    where $a$ is a continuous function satisfying
    $ integral_c^infinity abs(a(t)) dif t < infinity "for every" c in RR? $
    (Hint: Consider the transformation $x = e^(-t)y$.)

  + Does this imply anything about the system
    $ dot(x)_1 &= x_2, \
    dot(x)_2 &= -x_1 + a(t)x, $
    where $x_1$ and $x_2$ are scalar functions, and $a$ is a continuous function satisfying
    $ integral_c^infinity abs(a(t)) dif t < infinity "for every" c in RR? $
]

//exercise 2.19
#(exercise-counter.update)((2,18))
#exercise[
  Consider the population model
  $
    (dif x)/(dif t) =& r x (1 - x/k) - (m x)/(a + x) y, \
    (dif y)/(dif t) =& s y (1 - y/(h x)), \
    x(0) >& 0, quad y(0) > 0, quad  a, h, k, m, r, s > 0.
  $
  Show that the solutions $x(t)$, $y(t)$ are positive and bounded.
]

//exercise 2.20
#(exercise-counter.update)((2,19))
#exercise[
  Consider the initial value problem
  $ 
    dot.double(z) + alpha(z, dot(z))dot(z) + beta(z) = u(t), quad z(0) = xi, quad dot(z)(0) = eta, 
  $
  where $alpha$, $beta$ together with all of their first partial derivatives are continuous, and $u$ is a bounded, continuous function defined on $RR$. Suppose $alpha >= 0$ on $RR^2$ and $z beta(z) >= 0$ for all $z in RR$. Show that there is one and only one solution to this problem and the solution can be defined on $[0, infinity)$. (Hint: Write the equations as a system by letting $z = x$, $dot(z) = y$, define $V(x, y) = y^2\/2 + integral_0^x beta(s) dif s$ and study the rate of change of $V(x(t), y(t))$ along the solutions of the two-dimensional system.)
]
#answer[
  (Extra assumption: $u(t)$ is differentiable for Lipschitz condiction.)

  Let $x = z$ and $y = dot(z)$. Then the initial value problem becomes
  $
    cases(
      dot(x) = y ,
      dot(y) = u(t) - alpha(x,y)y - beta(x),
      x(0) = xi\, quad y(0) = eta,
    ) 
  $<eq:2.20.1>
  Since $alpha, beta$ together with all of their first partial derivatives are continuous, $alpha, beta$ are $C^(1)$. Thus, $alpha(x,y)y, beta(x)$ are locally Lipschitz.  Since $u(t)$ is differentiable and bounded, then $u(t)$ is Lipschitz by mean value theorem. Since the sum of (locally) Lipschitz functions is still (locally) Lipschitz, $u(t) - alpha(x,y)y$ is locally Lipschitz. Thus, there exist a unique maximal solution $(x(t), y(t))$ on an interval $[0,T_(max))$ for some $T_(max) > 0$. 

  Define
  $
    V(x,y) = y^2/2 + integral_0^x beta(s) dif s
  $<eq:2.20.2>
  Then $V(x,y) >= 0$ since $z beta(z)$ for all $z in RR$, and
  $
    V'(x,y) =& (partial V)/(partial x)x' + (partial V)/(partial y)y' \
    =& beta(x) x' + y y' \
    =& beta(x) y +  y (u(t) - alpha(x,y)y - beta(x)) & quad & "substituting" #ref(<eq:2.20.1>) \
    =& y u(t) - alpha(x,y)y^2\
    <=& y u(t) & quad & "since" alpha >= 0 "on" RR^2\
    <=& y sup_(t in RR) u(t) & quad & "since" u(t) "is bounded" \
    <=& abs(y) sup_(t in RR) u(t) \
    <=& sqrt(2 V(x,y) - 2 integral_0^(x) beta(s) dif s) sup_(t in RR) u(t) & quad & "by" #ref(<eq:2.20.2>) \
    <=& sqrt(2 V(x,y)) sup_(t in RR) u(t) & quad & "since" z beta(z) >= 0 "for all" z in RR \
  $
  Let $W(t) = V(x(t),y(t))$ and $M = sup_(t in RR)u(t) sqrt(2)$, then
  $
    W' <= M sqrt(W) 
  $
  Let $w(t)$ be the solution of $w' = M sqrt(w), w(0) = W(0) = V(xi,eta)$, then
  $
    W(t) <= w(t) 
  $
  Solve $w$:
  $
    && w' =& M sqrt(w) \
    =>&& (dif w)/(sqrt(w)) =& M dif t \
    =>&& integral_(w(0))^(w(t)) (dif s)/(sqrt(s)) =& integral_(0)^(t) M dif t \
    =>&& 2 (sqrt(w(t)) - sqrt(w(0))) =& M t \
    =>&& sqrt(w(t)) =& (M t)/2 + sqrt(w(0)) \
    =>&& w(t) =& ((M t)/2 + sqrt(w(0)))^(2) \
  $
  Thus
  $
    V(x(t),y(t)) <= ((M t)/2 + sqrt(V(xi,eta)))^(2) quad "for all" t in [0,T_(max))
  $
  For the sake of contradiction, assume $T_(max) < infinity$. Then
  $
    V(x(t), y(t)) <= ((M T_(max))/2 + sqrt(V(xi,eta)))^(2)
  $<eq:2.20.3>
  By definition @eq:2.20.2 and @eq:2.20.3, we have
  $
    && y^2(t) <=& 2 ((M T_(max))/2 + sqrt(V(xi,eta)))^2 \
    =>&& abs(y(t)) <=&  sqrt(2) ((M T_(max))/2 + sqrt(V(xi,eta)))
  $
  This shows $y$ is bounded. Then
  $
    && x' =& y \
    =>&& x(t) =& x(0) + integral_0^(t) y(s) dif s \
    =>&& abs(x(t)) <=& abs(x(0)) + integral_0^(t) abs(y(s)) dif s \
    =>&& abs(x(t)) <=& abs(xi) + integral_0^(T_(max))sqrt(2)((M T_(max))/2 + sqrt(V(xi,eta))) dif s\
  $
  This shows $x$ is bounded. Therefore, the solution $(x(t), y(t))$ is bounded on $[0,T_(max))$. However, we know for $T_(max) < oo$, $lim_(t -> T_(max)^-) abs((x(t), y(t))) = oo $. This is a contradiction. Hence, $T_(max) = infinity$. Therefore, there is one and only one solution to this problem and the solution can be defined on $[0, infinity)$.
]


//exercise 2.21
#(exercise-counter.update)((2,20))
#exercise[
  Let $g : RR -> RR$ be Lipschitz and $f : RR -> RR$ continuous.
  Show that the system
  $
    x' &= g(x), \
    y' &= f(x)y,
  $
  has at most one solution on any interval for a given initial value.\
  (Hint: Use Gronwall's inequality.)
]
#answer[
  Let $L$ be the Lipschitz constant of $g$. Suppose $(x_1,y_1), (x_2,y_2)$ are solutions on $[a,b]$ for a given initial value $(x_0,y_0)$ at $t = 0$. Notice that $x$ is decouple form $y$, so we can first show the uniqueness of solution $x$. The solution of $x_1,x_2$ satisfy
  $
    x_1(t) =& x_0 + integral_(t_0)^(t) g(x_1(s)) dif s \
    x_2(t) =& x_0 + integral_(t_0)^(t) g(x_2(s)) dif s \
  $
  For any $t in [a,b]$,
  $
    abs(x_1(t) - x_2(t)) =& abs(integral_(t_0)^(t)(g(x_1(s)) - g(x_2(s)))) \
    <=& integral_(t_0)^(t)abs(g(x_1(s)) - g(x_2(s)))dif s \
    <=& integral_(t_0)^(t) L abs(x_1(s) - x_2(s))dif s \
  $
  By Gronwall inequality, we have
  $
    abs(x_1(t) - x_2(t)) = 0  
  $
  This shows the uniqueness of solution of $x' = g(x)$.

  Similarly, the solution of $y_1,y_2$ satisfy
  $
    y_1(t) =& y_0 + integral_(t_0)^(t)f(x(s))y_1(s) dif s \
    y_2(t) =& y_0 + integral_(t_0)^(t)f(x(s))y_2(s) dif s \
  $
  (Notice that we already shows that $x$ is uniqueness.) For any $t in [a,b]$, 
  $
    abs(y_1(t) - y_2(t)) =& abs(integral_(t_0)^(t)f(x(s))(y_1(s) - y_2(s))dif s) \
    <=& integral_(t_0)^(t)abs(f(x(s)))abs(y_1(s) - y_2(s))dif s \
    <=& integral_(t_0)^(t)(sup_(s in [t_0, t])abs(f(x(s))))abs(y_1(s) - y_2(s))dif s & quad & "since" f "is continuous"\
  $
  By Gronwall inequality, we have
  $
    abs(y_1(t) - y_2(t)) = 0 
  $
  This show the uniqueness of solution of $y' = f(x)y$.

  Therefore, the system has at most one solution on any interval for a given initial value.
]

//exercise 2.22
#(exercise-counter.update)((2,21))
#exercise[
  Consider the differential equation $x' = x^(2\/3)$.
  #set enum(numbering: "(1)")
  + 
    There are infinitely many solutions satisfying $x(0) = 0$ on every interval $[0, beta]$.
 
  + 
    For what values of $alpha$ are there infinitely many solutions on $[0, alpha]$ satisfying $x(0) = -1$.
]
#answer[
  $
    && (dif x)/(dif t) =& x^(2\/3) \
    =>&& x^(-2\/3)dif x =& dif t \
    =>&& 3 x^(1\/3) =& t + c \
    =>&& x =&  ((t+c)/3)^(3) #<eq:2.22.1>
  $
  #set enum(numbering: "(1)")
  +
    
    We have infinitely many solution of $x' = x^(2\/3)$ on $[0,beta]$ with $x(0)= 0$ as follows
    $
      x = cases(
        0 & quad & t in [0, c],
        display(((t-c)/3)^(3)) & quad & t in [c,beta] ,
      ) 
    $
    where $c in [0,beta]$.
  +
    Substituting $x(0) = -1$ into @eq:2.22.1, we have $c = -3$. Thus $x' = x^(2\/3), x(0) = -1$ has solution
    $
      x = ((t-3)/3)^(3) 
    $
    on $[0,3]$ and $x(3) = 0$.  
    
    We can construct infinity solution like part (1). For $alpha > 3$, we have infinitely many solution of $x' = x^(2\/3)$ on $[0,beta]$ with $x(0)= -1$ as follows
    $
      x = cases(
        display(((t-3)/3)^(3)) & quad & t in [0,3] ,
        0 & quad & t in [3,c] ,
        display(((t-c)/3)^(3)) & quad & t in [c,alpha] ,
      )
    $
    where $c in [3,alpha]$.
]

//exercise 2.23
#(exercise-counter.update)((2,22))
#exercise[
  Let $f in C^1$ on the $(t, x, y)$ set given by $0 <= t <= 1$, and all $x, y$. Let $phi$ be a solution of the second-order equation $x'' = f(t, x, x')$ on $[0, 1]$, and let $phi(0) = a$, $phi(1) = b$. Suppose $partial f \/ partial x > 0$ for $t in [0, 1]$ and for all $x, y$. Prove that if $beta$ is near $b$ then there exists a solution $psi$ of $x'' = f(t, x, x')$ such that $psi(0) = a$, $psi(1) = beta$.

  Hint: Consider the solution $theta$ (as a function of $(t, alpha)$) with initial values $theta(0, alpha) = a$, $theta'(0, alpha) = alpha$. Let $phi'(0) = alpha_0$. Then for $|alpha - alpha_0|$ small, $theta$ exists for $t in [0, 1]$. Let

  $ u(t) = (partial theta) / (partial alpha) (t, alpha_0). $

  Then

  $ u'' - (partial f) / (partial y) (t, phi(t), phi'(t)) u' - (partial f) / (partial x) (t, phi(t), phi'(t)) u = 0, $

  where $u(0) = 0$, $u'(0) = 1$. Since $partial f \/ partial x > 0$, $u$ is monotone nondecreasing and thus $u(1) = (partial theta \/ partial alpha) > 0$. Thus the equation $theta(1, alpha) - beta = 0$ can be solved for $alpha$ as a function of $beta$ for $(alpha, beta)$ in a neighborhood of $(alpha_0, b)$.
]

//exercise 2.24
#(exercise-counter.update)((2,23))
#exercise[
  Let $"Lip"(phi)$ be defined as
  $ "Lip"(phi) = sup_(x,y in E, x != y) (norm(phi(x) - phi(y))) / (norm(x - y)), $
  where $phi : E arrow E$ is Lipschitz continuous, $E$ is a Banach space. Assume $L : E arrow E$ to be a linear, invertible operator. Show that if $"Lip"(phi) < 1 / (norm(L^(-1)))$ then $L + phi$ is invertible with
  $ "Lip"((L + phi)^(-1)) < 1 / ((norm(L^(-1))^(-1) - "Lip"(phi))). $
  Hint:
  #set enum(numbering: "(i)")

  + Show that $L + phi$ is $1$-$1$ by

    $ norm((L + phi)x - (L + phi)y) >= (1 / (norm(L^(-1))) - "Lip"(phi)) norm(x - y). $

  + Prove that $L + phi$ is onto by solving $(L + phi)(x) = y$, given $y in E$. Apply the contraction mapping principle.
]

//exercise 2.25
#(exercise-counter.update)((2,24))
#exercise[
  Prove that the Initial Value Problem

  $ cases(
    (d x)/(d t) = f(t\, x)\,,
    x(t_0) = x_0\,
  ) $

  has a unique solution defined on the interval $[t_0, t_1]$ if $f(t, x)$ is continuous in the strip $t_0 <= t <= t_1$, $|x| < infinity$ and satisfies

  $ |f(t, x_1) - f(t, x_2)| <= L|x_1 - x_2| "for some" L > 0. $

  Hint: Let $X$ be $C(I)$, $I = [t_0, t_1]$, $K > L$ and define the norm

  $ ||x||_K = sup_(t_0 <= t <= t_1) {e^(-K(t - t_0)) |x(t)|}. $

  Then $(X, || ||_K)$ is a Banach space and apply the contraction mapping principle.
]
