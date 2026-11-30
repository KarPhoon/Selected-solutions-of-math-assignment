#import "preamble.typ": *

#counter(heading).update(6)
=

#problem[
  Let $a, b in cal(A)$. Show that $sigma(a b) union {0} = sigma(b a) union {0}$. Give an example such that $sigma(a b) != sigma(b a)$.
]
#answer[
  Suppose $lambda in.not sigma(A)\\{0}$, then $a b - lambda I$ is invertible. Since 
  $
    (b a - lambda I) b = b(a b - lambda I)
  $
  then
  $
    && (b a - lambda I) b (a b - lambda I)^(-1) =& b\
    && (b a - lambda I) b (a b - lambda I)^(-1) a =& b a \
    && (b a - lambda I) (b (a b - lambda I)^(-1) a - I) =& lambda I \
    && (b a - lambda I) 1/lambda (b (a b - lambda I)^(-1) a - I) =& I \
  $
  Therefore, if $lambda in.not sigma(A)\\{0}$, then $lambda in.not sigma(B)\\{0}$. By symmetry, 
  $
    sigma(a b) union {0} = sigma(b a) union {0}
  $
  
  Consider $cal(A) = B(ell^2)$, let $a$ be the right shift operator and $b$ be the left shift operator. Then for ${x_1,x_2,x_3,...} in ell^2$, 
  $
    a b {x_1,x_2,x_3,...} =& {x_1,x_2,x_3,...} \
    b a {x_1,x_2,x_3,...} =& {0, x_2,x_3,...}
  $
  Hence, $a b = I$, so $0 in.not sigma(a b)$. However, $b a$ is not invertible, so $0 in sigma(b a)$. Therefore, $sigma(a b) != sigma(b a)$.
]

#problem[
  Assume that $a, b in cal(A)$ so that $a b = b a$. Let $f in "Hol"(sigma(a))$. Show that $f(a) b = b f(a)$.
]
#answer[
  Since $f in "Hol"(sigma(a))$,
  $
    f(a) = 1/(2 pi i) integral_(Gamma)f(z)(z-a)^(-1) dif z  
  $
  Since $a b = b a$, we have 
  $
    (z-a)b = b (z-a) quad "for all" z in CC
  $
  Thus
  $
    (z-a)^(-1) b = b (z-a)^(-1) quad "for all" z in CC\\sigma(a)
  $
  Therefore,
  $
    f(a)b =& 1/(2 pi i) integral_(Gamma)f(z)(z-a)^(-1)b dif z \
    =& 1/(2 pi i) integral_(Gamma)f(z)b(z-a)^(-1) dif z \
    =& b 1/(2 pi i) integral_(Gamma)f(z)(z-a)^(-1) dif z \
    =& b f(a) \  
  $
]

#problem[
  Let $d >= 1$ and let $A in M_d (CC)$. Give a necessary and sufficient condition on $f in "Hol"(sigma(A))$ such that $f(A) = 0$.
]
#answer[
  Since $A in M_(d)(CC)$, $sigma(A)$ collects all eigenvalues of $A$. There exist invertible matrix $P$ such that
  $
    A = P J P^(-1) 
  $
  where $J = plus.o.big_(lambda in sigma(A)) J_(lambda) $ is the Jordan normal form of $A$ with Jordan block $J_(lambda) = lambda I + N$ where $N$ is a nilpotent. Hence
  $
    f(A) = 0 <==> f(J) = 0 
  $
  
  
  Suppose the size of $J_(lambda)$ is $m_lambda$. Since $f$ is analytic at $lambda in sigma(A)$, 
  $
    f(J_(lambda)) = sum_(j=0)^(oo) (f^(j)(lambda))/j! N^j = sum_(j=0)^(m_lambda-1) (f^(j)(lambda))/j! N^j
  $
  Therefore,
  $
    f(J_(lambda)) = 0 quad <==> quad f^(j)(lambda) = 0 " for all " 0 <= j <= m_lambda - 1 
  $
  Therefore,
  $
    f(A) = 0 quad <==> quad f^(j)(lambda) = 0 " for all " lambda in sigma(A), 0 <= j <= m_lambda - 1 
  $
  where $m_lambda$ is the size of the Jordan block of eigenvalue $lambda$. 
]

#problem[
  Assume that $a in cal(A)$ with $sigma(a) subset (0, infinity)$. Show that there exists a unique element $b in cal(A)$ with $sigma(b) subset (0, infinity)$ so that $b^2 = a$.
]
#answer[
  Define $f: CC\\(0,oo] -> CC, x |-> x^(1/2)$. Then $f in "Hol"(a)$. Define $b = f(a)$. Then
  $
    b^2 = (f(a))^2 = (f^2)(a) = a
  $
  Then
  $ 
    sigma(f(a)) =& f(sigma(a)) & quad & "by spectral mapping theorem"\
    subset& (0, infinity) & quad & "by definition of" f "and" sigma(a) subset (0, infinity)
  $
  Therefore, $sigma(b) subset (0,oo)$. 
  
  Assume there exist $c in cal(A)$ with $sigma(c) subset (0,oo)$ such that $c^2 = a$. Then
  $
    a c = c^3 = c a 
  $<eq:6.4.1>
  By Problem 2, $b = f(a)$ and @eq:6.4.1, we have
  $
    b c = c b 
  $
  so $b,c$ are commutative. Then
  $
    sigma(b + c) subset& sigma(b) + sigma(c) & quad & "since" b,c "are commutative"\
    subset& (0,oo) 
  $
  Hence, for any $lambda in sigma(b + c)$, $lambda = lambda_(b) + lambda_(c)$ where $lambda_(b) in sigma(b), lambda_c in sigma(c)$. Since $lambda(b),sigma(c) subset (0,oo)$, $lambda > 0$. Therefore, $0 in.not sigma(b + c)$. Therefore, $b + c$ is invertible. 

  Notice that
  $
    (b - c)(b + c) = b^2 + b c - c b + c^2 = a - a = 0 
  $
  We have
  $
    b-c = 0 quad => quad b = c 
  $
  since $b + c$ is invertible.
  Therefore, such $b$ is unique.
]

#problem[
  Let $a in cal(A)$. Show that if $norm(1 - a) < 1$, then there exists some $b in cal(A)$ so that $a = exp(b)$.
]
#answer[
  Let 
    $
      b = - sum_(n = 1)^(oo) ((1-a)^n)/n
    $ 
    Since $norm(1-a) < 1$, $sum_(n=1)^(oo) norm(1-a)^(n)/n$ it converges. There exist $N in NN$ such that $k >= h >= N$ implies
    $
      sum_(n=k+1)^(h) norm(1-a)^(n)/n! < epsilon 
    $
    By definition of Banach algebra, we have
    $
      norm((1-a)^(n)) <= norm(1-a)^(n) 
    $
    Let $S_k = sum_(n=0)^(k) (1-a)^(n)/n!$. Then
    $
      norm(S_h - S_k) =& norm(sum_(n = k+1)^(h) (1-a)^(n)/n!) <= sum_(n = k+1)^(h) norm((1-a)^(n))/n! <= sum_(n = k+1)^(h) norm(1-a)^(n)/n! < epsilon
    $
    This shows that ${S_k}$ is a Cauchy sequence in $cal(A)$. Since $cal(A)$ is complete, $b in cal(A)$.

    Moreover, 
    $
      & exp(b) \
      =& 1 + sum_(n=1)^(oo) (b^n)/(n!) \
      =& 1 + sum_(n=1)^(oo) (1)/(n!) (-sum_(k=1)^(oo) ((1-a)^k)/k)^n \
      =&  1 - 1 + a quad  "by expanding the series and rearrangement" \
      =& a
    $
]

