#import "preamble.typ": *

#counter(heading).update(14)
=
#problem(title: [Examples of Hilbert spaces])[
  + Let $RR^(n times n)$ be the space of real $n times n$ matrices and set
    $
      (A,B) := "tr"(A B^T) quad "for all" A,B in RR^(n times n)
    $
    where $"tr" M$ is the trace and $M^T$ the transposed matrix of $M in RR^(n times n)$. Show that this
    defines a Hilbert space. Deduce from this that
    $
      |"tr"(A B^T)|^2 <= "tr"(A A^T) "tr"(B B^T) quad "for all" A,B in RR^(n times n)
    $
  
  + Show that $(ell^p (FF), norm(dot)_p)$ is a Hilbert space if and only if $p = 2$.
  
  + Show that $(C([a,b]), norm(dot)_infinity)$ is not a Hilbert space.
]
#solution[
  +
    - 
      For all $A_1, A_2, B in RR^(n times n)$ and $lambda in FF$,
      $
        (lambda A_1 + A_2, B) =& tr((lambda A_1 + A_2)B^(T)) \

        =&  lambda tr(A_1 B^(T)) + tr(A_2 B^(T)) \
        =& lambda (A_1, B) + (A_2, B) \
      $
    - 
      For all $A, B in RR^(n times n)$, 
      $
        (A, B) =& tr(A B^(T)) = overline(tr(overline(A B^(T)))) = overline(tr(B A^(T))) = overline((B, A)) \
      $
    - 
      For all $A in RR^(n times n)$,
      $
        (A, A) =& tr(A A^(T)) = sum_(i=1)^(n) sum_(k=1)^(n) a_(i k)^(2) >= 0 
      $
      If $(A, A) = 0$, then $a_(i k) = 0$ for all $i, k$, hence $A = 0$. Conversely, if $A = 0$, then $(A, A) = 0$, clearly.

    Thus $(RR^(n times n), (dot, dot))$ is an inner product space. Since $RR^(n times n)$ is finite-dimensional, it is complete (by Corollary 3.9). Therefore, $(RR^(n times n), norm(dot))$ is a Hilbert space.  

    Moreover, by Cauchy-Schwarz inequality,
    $
      && abs((A, B))^2 <=& (A, A)(B, B) \
      =>&& abs(tr(A B^(T)))^2 <=& tr(A A^(T)) tr(B B^(T)) \
    $
    for all $A, B in RR^(n times n)$.
  +
    For $p = 2$, we check that $(x,y)_(ell^2) = sum_(k=1)^(oo) x_n overline(y_n)$ defines an inner product. 
    -
      For all $x, y, z in ell^(2)(FF)$ and $lambda in FF$,
      $
        (lambda x + y, z)_(ell^2) =& sum_(k=1)^(oo) (lambda x_k + y_k) overline(z_k) \
        =& lambda sum_(k=1)^(oo) x_k overline(z_k) + sum_(k=1)^(oo) y_k overline(z_k) \
        =& lambda (x, z)_(ell^2) + (y, z)_(ell^2) \
      $

    - For all $x, y in ell^(2)(FF)$,
      $
        (x,y)_(ell^2) =sum_(k=1)^(oo)x_k overline(y_k) = sum_(k=1)^(oo) overline(y_k)x_k = overline(sum_(k=1^(oo))y_k overline(x_k)) = overline((y,x)_(ell^2))
      $

    - For all $x in ell^(2)(FF)$,
      $
        (x,x)_(ell^2) = sum_(k=1)^(oo) x_k overline(x_k) = sum_(k=1)^(oo) |x_k|^2
      $  
      shows that $(x,x)_(ell^2) >= 0$, with $(x,x)_(ell^2) = 0$ if and only if $x = 0$.   
    
    Thus $(dot, dot)_(ell^2)$ defines an inner product on $ell^(2)(FF)$. 

    Since $ell^(2)(FF)$ is a Banach space (by Theorem 3.14), so $ell^(2)(FF)$ is complete. Therefore, $(ell^(2)(FF), norm(dot)_2)$ is a Hilbert space.

    For the sake of contradiction, assume $(ell^(p), norm(dot)_p)$ is a Hilbert space for some $p != 2$. Take $e_1 = {1,0,0,...}$ and $e_2 = {0,1,0,...}$. Then by parallelogram identity, we have
    $
      && norm(e_1 + e_2)_(p)^2 + norm(e_1 - e_2)_(p)^2 =& 2(norm(e_1)_(p)^2 + norm(e_2)_(p)^2) \
      =>&& (abs(1)^(p) + abs(1^(p)))^(2\/p) + (abs(1)^(p) + abs(-1^(p)))^(2\/p) =& 2(1+1)\
      =>&& 2^(2\/p) + 2^(2\/p) =& 4 \
      =>&& 2^(2\/p) =& 2 \
      =>&& 2^(2\/p - 1) =& 1 
    $
    This is a contradiction for $p !=2 $.

    Therefore, $(ell^(p)(FF), norm(dot)_p)$ is a Hilbert space if and only if $p = 2$.

  +
    For the sake of contradiction, assume $(C([a,b]), norm(dot)_infinity)$ is a Hilbert space. Take $f(x) = 1$ and $g(x) = (x-a)\/(b-a)$ on $[a,b]$. Then by parallelogram identity, we have
    $
      && norm(f + g)_(infinity)^(2) + norm(f - g)_(infinity)^(2) =& 2(norm(f)_(infinity)^(2) + norm(g)_(infinity)^(2)) \
      =>&& sup_(x in [a,b]) abs(1 + (x - a)/(b-a))^(2) + sup_(x in [a,b])abs(1 - (x - a)/(b-a))^(2) =& 2(sup_(x in [a,b]) abs(1)^(2) + sup_(x in [a,b]) abs((x - a)/(b-a))^(2)) \
      =>&& (1 + 1)^2 + 1 =& 2(1 + 1) \
      =>&& 5 =& 4
    $
    This is a contradiction. Therefore, $(C([a,b]), norm(dot)_infinity)$ is not a Hilbert space.
]

#problem(title: [Orthogonality via norm])[
  Let $X$ be a Hilbert space (not necessarily over $RR$) and $x,y in X$. Show that $(x,y)_X = 0$ if
  and only if
  $
    norm(x + alpha y)_X = norm(x - alpha y)_X quad  "for all" alpha in FF
  $
]
#solution[
  If $(x,y)_(X) = 0$, then for any $alpha in FF$,
  $
    norm(x + alpha y)^2 =& (x + alpha y, x + alpha y)_X \
    =& (x,x)_(X) + 2 Re(x, alpha y)_X + (alpha y, alpha y)_X \
    =& (x,x)_(X) + 2 Re(overline(alpha)(x, y)_X) + (alpha y, alpha y)_X \
    =& (x,x)_(X) - 2 Re(overline(alpha)(x, y)_X) + (alpha y, alpha y)_X & quad & "since" (x,y)_(X) = 0\
    =& (x,x)_(X) + 2 Re((x, -alpha y)_X) + (-alpha y, -alpha y)_X \
    =& (x - alpha y, x - alpha y)_X \
    =& norm(x - alpha y)^2 \
  $
  Thus $norm(x + alpha y)_X = norm(x - alpha y)_X$ for all $alpha in FF$.

  Conversely, if $norm(x + alpha y)_X = norm(x - alpha y)_X$ for all $alpha in FF$, then
  $
    && (x + alpha y, x + alpha y)_X =& (x - alpha y, x - alpha y)_X \
    =>&& (x,x)_X + 2 Re(overline(alpha)(x, y)_X) + (alpha y, alpha y)_X =& (x,x)_X - 2 Re(overline(alpha)(x, y)_X) + (alpha y, alpha y)_X \
    =>&& 4 Re(overline(alpha)(x, y)_X) =& 0 \
    =>&& Re(overline(alpha)(x, y)_X) =& 0 \
  $
  Take $alpha = 1$ and $alpha = i$, we have 
  $
    Re(x, y)_X = 0 quad "and" quad Im(x, y)_X = 0
  $
  Therefore, $(x, y)_X = 0$.
]

#problem(title: [Convergence and angles])[
  Let $X$ be a Hilbert space and ${x_n}_(n in NN), {y_n}_(n in NN) subset B_X$. Show that if $(x_n, y_n)_X -> 1$, then
  $norm(x_n - y_n)_X -> 0$.
]
#solution[
  $
    norm(x_n - y_n)^2 =& (x_n - y_n, x_n - y_n)_X \
    =& (x_n, x_n)_X - 2 Re(x_n, y_n)_X + (y_n, y_n)_X \
    =& norm(x_n)^2_X - 2 Re(x_n, y_n)_X + norm(y_n)^2_X \
    <=& 2 - 2 Re(x_n, y_n)_X quad "since" x_n, y_n in B_X \
  $
  This show that $norm(x_n - y_n) -> 0$ if $(x_n,y_n) -> 1$. 
]

#problem(title: [Projections are nonexpansive])[
  Let $X$ be a Hilbert space and let $K subset X$ be nonempty, convex, and closed. Show that
  $
    norm(P_K (x) - P_K (tilde(x)))_X <= norm(x - tilde(x))_X quad "for all" x, tilde(x) in X
  $
]
#solution[
  By Lemma 15.7.(ii),
  $
      && Re (P_(K)(tilde(x))-tilde(x), P_(K)(x) - P_(K)(tilde(x)))_X >= 0 \
      
  $<eq:15.4.1>
  and
  #equate(number-mode: "label", sub-numbering: false,
  $
    && Re (P_(K)(x) - x, P_(K)(tilde(x)) - P_(K)(x))_X >= 0 \
    =>&& Re (x - P_(K)(x), P_(K)(x) - P_(K)(tilde(x)))_X >= 0 #<eq:15.4.2>
  $
  )
  Adding @eq:15.4.1 and @eq:15.4.2, we have
  $
    Re(P_(K)(tilde(x)) - P_(K)(x) + (x - tilde(x)), P_(K)(x) - P_(K)(tilde(x)))_X >= 0 \
  $
  Hence,
  $
    Re(P_(K)(x) - P_(K)(tilde(x)) - (x-tilde(x)), P_(K)(x) - P_(K)(tilde(x)))_X <= 0
  $
  Then
  $
    Re(P_(K)(x)) - P_(K)(tilde(x))),P_(K)(x) - P_(K)(tilde(x)))_X - Re(x - tilde(x), P_(K)(x) - P_(K)(tilde(x)))_X <= 0
  $
  Thus
  $
    norm(R_(K)(x) - P_(K)(tilde(x)))_(X)^2 <=& Re(x - tilde(x), P_(K)(x) - P_(K)(tilde(x)))_X \
    <=& abs((x - tilde(x), P_(K)(x) - P_(K)(tilde(x)))_X) \
    <=& norm(x - tilde(x))_X norm(P_(K)(x) - P_(K)(tilde(x)))_X & quad & "by Cauchy–Schwarz inequality"
  $
  Therefore,
  $
    norm(P_(K)(x) - P_(K)(tilde(x)))_X <= norm(x - tilde(x))_X 
  $
]


