#import "preamble.typ": *

#counter(heading).update(5)
=

#problem[
  Let $T$ be the operator defined on $H = L^2[0,1]$ by $T f(x) = x f(x)$, $x in [0,1]$. What is the spectrum of $T$ in $cal(B)(H)$?
]
#answer[
  For any $f in H=L^2[0,1]$ and $lambda in CC$, 
  $
    ((T - lambda I)f)(x) = (x-lambda)f(x)
  $
  - 
    If $lambda in [0,1]$, then there exist $x in [0,1]$ such that $x-lambda = 0$. Since for any $f_1, f_2 in H$, 
    $
      ((T - lambda I)f_1)(x) = 0, quad "and" quad ((T - lambda I)f_2)(x) = 0  
    $
    we have $T - lambda I$ is not invertible.
    Hence, $[0,1] subset sigma(T)$.
  - 
    If $lambda in.not [0,1]$, then $x-lambda != 0$ for all $x in [0,1]$. 
    Thus,
    $
      1/(x-lambda) ((T - lambda I)f)(x) = f(x) quad "for any" quad f in H
    $
    Hence, $T - alpha I$ is invertible and 
    $
      ((T - lambda I)^(-1) f)(x) = f(x)/(x - lambda), quad "for any" quad f in H
    $

  Therefore, $sigma(T) = [0,1]$.
]

#problem[
  Assume that $a in cal(A)$ is nilpotent, that is, $a^n = 0$ for some $n in NN$. Show that $sigma(a) = {0}$.
]
#answer[
  For any $lambda in CC$, if $lambda != 0$, $lambda - a$ is invertible since
  $
    &  (lambda - a) [1/lambda (1 + a/lambda + (a/lambda)^2 + dots.c + (a/lambda)^(n-1))] \
    =& [1/lambda (1 + a/lambda + (a/lambda)^2 + dots.c + (a/lambda)^(n-1))](lambda - a) \
    =&  1
  $
  (notice $a^n = 0$).
  Hence, $sigma(a) subset {0}$. Since $sigma(a) != emptyset$, we have $sigma(a) = {0}$.
]

#problem[
  Assume that $a, b in cal(A)$. Show that $1 - a b$ is invertible if and only if $1 - b a$ is invertible.
]
#answer[
  If $1 - a b$ is invertible, let $u = (1-a b)^(-1)$. Then
  $
    (1 - b a)(1 + b u a) =&  1 - b a + b u a - b a b u a \
    =& 1 + b (-a + u a - a b u a) \
    =& 1 + b (-a + (1 - a b) u a) \
    =& 1 + b (-a + a) & quad & "since" u = (1 - a b)^(-1) \
    =& 1
  $
  and
  $
    (1 + b u a)(1 - b a) =& 1 - b a + b u a - b u a b a \
    =& 1 + b (-a + u a - u a b a) \
    =& 1 + b (-a + u (1 - a b) a) \
    =& 1 + b (-a + a) & quad & "since" u = (1 - a b)^(-1) \
    =& 1 
  $
  Hence, $1 - b a$ is invertible. By symmetry, interchange $a, b$, we have the converse result. Therefore, $1 - a b$ is invertible if and only if $1 - b a$ is invertible. 
]

#problem[
  Let $a, x in cal(A)$.
  #set enum(numbering: "(1)")
  +
    Show that
    $
      sum_(n=0)^infinity (x^n)/(n!)
    $
    defines an element in $cal(A)$. Denote this element by $exp x$.

  + 
    Show that if $norm(1 - a) < 1$, then there exists some $b in cal(A)$ so that $a = exp b$.
]
#answer[
  #set enum(numbering: "(1)")
  +
    Since $sum_(n=0)^(oo) norm(x)^(n)/n!$ converges, for any $epsilon > 0$, there exist $N in NN$ such that $k >= h >= N$ implies
    $
      sum_(n=k+1)^(h) norm(x)^(n)/n! < epsilon 
    $
    By definition of Banach algebra, we have 
    $
      norm(x^(n)) <= norm(x)^(n) 
    $
    Let $S_k = sum_(n=0)^(k) x^(n)/n!$. Then
    $
      norm(S_h - S_k) =& norm(sum_(n = k+1)^(h) x^(n)/n!) <= sum_(n = k+1)^(h) norm(x^(n))/n! <= sum_(n = k+1)^(h) norm(x)^(n)/n! < epsilon
    $
    This shows that ${S_k}$ is a Cauchy sequence in $cal(A)$. Since $cal(A)$ is complete, $sum_(n=0)^(oo) x^(n)/n!$ defines an element in $cal(A)$.

  +
    Let 
    $
      b = - sum_(n = 1)^(oo) ((1-a)^n)/n
    $ 
    Since $norm(1-alpha) < 1$, $sum_(n=1)^(oo) norm(1-alpha)^(n)/n$ it converges. Thus, by similar method as in part (1), we have $b in cal(A)$. Then 
    $
      & exp(b) \
      =& 1 + sum_(n=1)^(oo) (b^n)/(n!) \
      =& 1 + sum_(n=1)^(oo) (1)/(n!) (-sum_(k=1)^(oo) ((1-a)^k)/k)^n \
      =&  1 - 1 + a & quad & "by expanding the series and rearrangement" \
      =& a
    $
]

#problem[
  Let $f : CC -> cal(A)$ be an analytic function (i.e., $f$ is an $cal(A)$-valued entire function). Show that if $f$ is bounded, then $f$ is a constant.
]
#answer[
  Since $f$ is analytic, we have
  $
    f(z) = sum_(n=0)^(oo)a_n z^n quad "where" a_n in cal(A) 
  $
  By Cauchy's Integral Formula, we have
  $
    a_n = n!/(2 pi i) integral.cont_(abs(z) = R) (f(z))/(z^(n+1)) dif z
  $
  where $R > 0$ is arbitrary. 
  Then
  $
    norm(a_n) =& norm(n!/(2 pi i) integral.cont_(abs(z) = R) (f(z))/(z^(n+1)) dif z) \
    <=& n!/(2 pi) integral.cont_(abs(z) = R) norm(f(z))/(abs(z)^(n+1)) dif z \
    =& n!/(2 pi) integral_(0)^(2 pi) norm(f(Re^(i theta)))/(R^(n+1)) R dif theta & quad & "let" z = R e^(i theta)\
    <=& n!/(2 pi) (2 pi) (M)/(R^n) & quad & "where" M = sup_(theta in [0,2pi]) norm(f(R e^(i theta))) < oo \
    =& n! M/(R^n)
  $
  Since $R > 0$ is arbitrary, then $a_n = 0$ for all $n >= 1$. Therefore, $f(z) = a_0$ is a constant function.
]

 