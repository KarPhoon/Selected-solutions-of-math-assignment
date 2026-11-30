#import "preamble.typ": *

#counter(heading).update(16)
= 

//problem 17.2
#(problem-counter.update)((17,1))
#problem(title: [Characterization of complex self-adjoint operators])[
  Let $X$ be a Hilbert space over $CC$ and $T in L(X)$. Show that $T$ is self-adjoint if and only if
  $
    (T x, x)_X in RR quad  "for all" x in X
  $
  
  _Hint:_ For the converse implication, consider $x + lambda y$ for some $lambda in CC$ (this is called a polarization argument).
]
#answer[
  If $T$ is self-adjoint then
  $
    (T x, x)_(X) = overline((x, T x)_(X)) = overline((T^* x, x)_(X)) =  overline((T x, x))_(X)
  $
  Since $(T x, x)_(X) = overline((T x, x)_(X))$ for all $x in X$, we have $(T x, x)_(X) in RR$ for all $x in X$.  

  Conversely, if $(T x, x)_(X) in RR$ for all $x in RR$. For any $x, y in X$ and $lambda in CC$, we have
  $
    (T (x + lambda y), x + lambda y)_(X) in RR
  $
  Since
  $
    (T(x + lambda y), x + lambda y)_(X) 
    =& (T x, x + lambda y)_(X) + lambda (T y, x + lambda y)_(X) \
    =& (T x, x)_(X) + overline(lambda) (T x, y)_(X) + lambda (T y, x)_(X) + |lambda|^2 (T y, y)_(X) \
  $
  we have
  $
    (T x, x)_(X) + overline(lambda) (T x, y)_(X) + lambda (T y, x)_(X) + |lambda|^2 (T y, y)_(X) in RR
  $
  Since $(T x, x)_(X)$ and $(T y, y)_(X) in RR$, we have
  $
    overline(lambda) (T x, y)_(X) + lambda (T y, x)_(X) in RR
  $
  Then
  $
    overline(lambda) (T x, y)_(X) + lambda (T y, x)_(X) =& overline(overline(lambda) (T x, y)_(X) + lambda (T y, x)_(X)) & quad & "since" overline(lambda) (T x, y)_(X) + lambda (T y, x)_(X) in RR\
    =& lambda overline((T x, y)_(X)) + overline(lambda (T y, x)_(X)) \
    =& lambda (y, T x)_(X) + overline(lambda) (x, T y)_(X)
  $
  Thus
  $
    && overline(lambda)[(T x, y)_(X) - (x, T y)_(X)] =& lambda[(y, T x)_(X) - (T y,x)_(X)] \
    =>&& overline(lambda)[(T x, y)_(X) - (x, T y)_(X)] =& lambda overline([(T x, y)_X - (x,T y)_(X)]) #<eq:17.2.1>
  $
  Take $lambda = a + i b$ with $a,b in RR\\{0}$. Then @eq:17.2.1 becomes
  $
    a[(T x, y)_(X) - (x, T y)_(X)] =& a overline([(T x, y)_X - (x,T y)_(X)]) \
    -b[(T x, y)_(X) - (x, T y)_(X)] =& b overline([(T x, y)_X - (x,T y)_(X)])
  $
  Then
  $
    (T x, y)_(X) - (x, T y)_(X) =&  overline((T x, y)_X - (x,T y)_(X)) #<eq:17.2.2>\
    -[(T x, y)_(X) - (x, T y)_(X)] =& overline((T x, y)_X - (x,T y)_(X)) #<eq:17.2.3>
  $
  Substituting @eq:17.2.3 into @eq:17.2.2, we have
  $
    2[(T x, y)_(X) - (x, T y)_(X)] = 0 
  $
  Hence, $(T x, y)_(X) = (x, T y)_(X)$ for all $x, y in X$. Therefore, $T$ is self-adjoint.
]

//problem 17.4
#(problem-counter.update)((17,3))
#problem(title: [Hellinger–Toeplitz theorem])[
  Let $X$ be a Hilbert space and let $T : X -> X$ be a self-adjoint linear operator. Show that $T$ is continuous.
]
#answer[
  Let ${(x_n, T x_n)}_(n=1)^(oo)$ be a sequence on $"graph" T = {(x, T x) : x in X}$ with $(x_n, T x_n) -> (x,y) in X times X$. For any $z in X$, we have
  $
    (y, z)_(X) =& (lim_(n -> oo) T x_n, z)_(X) \
    =& lim_(n -> oo) (T x_n, z)_(X) & quad & "since inner product is continuous" \
    =& lim_(n -> oo) (x_n, T z)_(X) & quad & "by self-adjoint" \
    =& (lim_(n -> oo) x_n, T z)_(X) & quad & "since inner product is continuous" \
    =& (x, T z)_(X) \
    =& (T x, z)_(X) & quad & "by self-adjoint"
  $
  Then
  $
    (y - T x, z)_(X) = 0 quad "for all" z in X
  $
  Take $z = y - T x$, we have $y - T x = 0$ by definition of inner product. Hence,
  $
    (x_n, T x_n) -> (x,y) = (x, T x) in "graph" T 
  $
  Therefore, $"graph" T$ is closed. By closed graph theorem (Theorem 5.8), $T$ is continuous.
    
]


