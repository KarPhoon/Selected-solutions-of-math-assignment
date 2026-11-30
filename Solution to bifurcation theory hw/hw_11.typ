#import "preamble.typ": *

#counter(heading).update(10)
= Homework 11
Student: 詹凱丰 , ID: 113021521 
#problem[
  Let $rho$ be a representation of a group $Gamma$ on a Banach space $X$. Let $P: X -> U$ be a linear bounded projection such that $X = U plus.o V$ and $Q = cal(I)_X - P$. Prove that both $P$ and $Q$ are $Gamma$-equivariant if and only if both $U$ and $V$ are $Gamma$-invariant.
]
#answer[
  - 
    If $P$ and $Q$ are $Gamma$-equivariant. 
    For any $gamma in Gamma$ and $u in U$,
    $
      rho(gamma)u = rho(gamma)P(u) = P(rho(gamma)u) in U\
    $
    Thus $U$ is $Gamma$-equivariant.

    Notice that $Q: X -> V$ is a projection. For any $gamma in Gamma$ and $v in V$, we have
    $
      rho(gamma)v = rho(gamma)Q(v) = Q(rho(gamma)v) in V\ 
    $
    Thus $V$ is $Gamma$-equivariant.
  -
    Conversely, if $U$ and $V$ are $Gamma$-equivariant. For any $gamma in Gamma$ and $x in X$. Suppose $x = u + v$ where $u in U$ and $v in V$. Then
    $
      P(rho(gamma)x) =& P(rho(gamma)(u + v)) \
      =& P(rho(gamma)u + rho(gamma)v) \
      =& rho(gamma)u & quad & #text([since $U$ and $V$ are $Gamma$-equivariant]) \
      =& rho(gamma)P(u) \
      =& rho(gamma)P(u + v) \
      =& rho(gamma)P(x) \
    $
    and
    $
      Q(rho(gamma)x) =& Q(rho(gamma)(u + v)) \
      =& Q(rho(gamma)u + rho(gamma)v) \
      =& rho(gamma)v & quad & #text([since $U$ and $V$ are $Gamma$-equivariant])\
      =& rho(gamma)Q(v) \
      =& rho(gamma)Q(u + v) \
      =& rho(gamma)(Q(x)) \ 
    $
    
    Thus $P$ and $Q$ are $Gamma$-equivariant.
]


#problem[
  Consider $Gamma = S^1 tilde.eq RR \/ 2 pi ZZ$, $X = L^2(S^1, RR)$, and $(rho(gamma) u)(x) = u(x - gamma)$ for $gamma in Gamma$, $u in X$, and $x in S^1$. Determine all complex irreducible subspaces of $L^2(S^1, RR)$. Hint: $L^2(S^1, RR)$ is spanned by the standard Fourier basis.
]
#answer[  
  According to the hint, $L^2(S^(1), RR) = plus.o_(n in ZZ) span{e^(i n x)}$. 
  
  Since
  $
    rho(gamma)(c e^(i n x)) = c e^(i n (x - gamma)) = underbracket(c e^(-i n gamma), in CC) e^(i n x) in span_(CC){e^(i n x)} quad "for any" gamma in Gamma "and" c in CC
  $ 
  and $dim(span_(CC){e^(i n x)}) = 1$, we have $span_(CC){e^(i n x)}$ is complex irreducible subspace for any $n in NN_(0)$. 

  If a subspace $U$ contain basis $S$ and $e^(i n x) in S$ for some $n in NN_0$. Then $U$ is not a complex irreducible subspace since it contain a complex irreducible subspace $span_(CC){e^(i n x)}$. 

  Otherwise, we first consider simple example, if $U$ is subspace of $L^(2)(S^(1), RR)$, and $U = span({a_1e^(i n_1 x) + a_2 e^(i n_2 x)})$ where $n_1 != n_2$ . Then for any $u in U$, 
  $
    u = c(a_1e^(i n_1 x) + a_2 e^(i n_2 x)) quad "for some" c in CC 
  $
  Thus
  $
    (rho(gamma)u)(x) =& c_1(a_1e^(i n_1 (x-gamma)) + a_2 e^(i n_2 (x-gamma))) \
    =& c_1 e^(- i n_1 gamma) a_1 e^(i n_1 x) + c_1e^(-i n_2 gamma) a_2 e^(i n_2 x)
  $
  In order into make $(rho(gamma)u)(x) in U$, we need
  $
    c_1 e^(- i n_1 gamma) a_1 e^(i n_1 x) + c_1e^(-i n_2 gamma) a_2 e^(i n_2 x) = c_1c(a_1e^(i n_1 (x-gamma)) + a_2 e^(i n_2 (x-gamma))) "for some" c in CC
  $
  But this is impossible (TODO: explain why), thus $U$ is not $Gamma$-equivariant.

  Similarly, for any subspace span by a linear combination of $e^(i n_k x)$'s where $n_k in NN_0$, then it is not $Gamma$-equivariant. 
  
  Moreover, for any subspace $U$ which it has a basis contain a element is linear combination of $e^(i n_k x)$'s. By linear independent of basis, such element also not in $U$ after apply $rho(gamma)$ for some $gamma in Gamma$. Hence, $U$ is not $Gamma$-equivariant.
  
  Therefore, all complex irreducible subspaces of $L^2(S^1, RR)$ are $
    span_(CC){1}, span_(CC){e^(i x)}, span_(CC){e^(i 2 x)}, span_(CC){e^(i 2 x)},...
  $  
]


#problem[
  Consider Euler's rod
  $
  cases(
    F(x, lambda)(sigma) := x''(sigma) + lambda sin(x(sigma)) = 0,
    x'(0) = x'(1) = 0.
  )
  $

  + Characterize the fixed-point subspace $X^D$ (resp., $X^N$) of $D := {1, gamma_D} tilde.eq ZZ_2$ (resp., $N := {1, gamma_N} tilde.eq ZZ_2$), with the representation $rho$ defined by
    $
    (rho(gamma_D) x)(sigma) = -x(1 - sigma), quad ("resp.", (rho(gamma_N) x)(sigma) = x(1 - sigma)).
    $

  + Find all bifurcation branches of $F(x, lambda) = 0$ from the trivial solution $(0, lambda)$, whose isotropy subgroup is $D$ (resp., $N$).
]
#answer[
  +
    $
      X^(D) =& {x in X | rho(gamma) x = x "for any" gamma in D} \
      =& {x in X | (rho(gamma) x)(sigma) = x(sigma) "for any" gamma in D := {1, gamma_(D)}} \
      =& {x in X | x(sigma) = x(sigma) "and" -x(1-sigma) = x(sigma) } \
      =& {x in X | -x(1-sigma) = x(sigma) } \
      =& {x in X | -x(0.5 - sigma) = x(0.5 + sigma) } \
    $
    $X^(D)$ collects all $x in X$ which its graph has rotational symmetry with respect to the $(0.5, 0)$.
    $
      X^(N) =& {x in X | rho(gamma) x = x "for any" gamma in N} \
      =& {x in X | (rho(gamma) x)(sigma) = x(sigma) "for any" gamma in D := {1, gamma_(N)}} \
      =& {x in X | x(sigma) = x(sigma) "and" x(1-sigma) = x(sigma) } \
      =& {x in X | x(1-sigma) = x(sigma) } \
      =& {x in X | x(0.5 - sigma) = x(0.5 + sigma) } \
    $  
    $X^(N)$ collects all $x in X$ which its graph has reflectional symmetry with respect to the $sigma = 0.5$.
  +
    

    
]

#problem[
  Let $rho$ be a representation of a group $Gamma$ on $X$, $H$ be a subgroup of $Gamma$ such that $dim(X^H) = 1$, and $Gamma_v$ be the isotropy subgroup of $v in X^H backslash {0}$.

  + Assume $Gamma_v != Gamma$. Show that $Gamma_v$ is a maximal isotropy subgroup of $Gamma$.
  + Assume that $rho$ is irreducible and $X^H != X$. Show $X^Gamma = {0}$ and hence $Gamma_v != Gamma$.
]
#answer[
  +
    Assume #pin(1)$Gamma_x$ is a maximal isotropy subgroup#pin(-1) such that $Gamma_v <= Gamma_x$. 

    #highlight-eq-from((-1,1), (-1,1), pos:top)[implies $x != 0$ since need to be proper subgroup of $Gamma$]

    - 
      If $x in X^(H)\\{0}$. We have $Gamma_x = Gamma_v$ since $dim(X^(H)= 1)$ and the linearity of $rho(dot)$. 
    
    -
      If $x in.not X^(H)$. By remark at p.65 in Lecture Note ($v in X^(H)<=> H <= Gamma_v$ ), we have $H <= Gamma_v$. Then $H <= Gamma_x$ by our assumption. Again, by remark at p.65 in Lecture Note, we have
      $
        x in X^(H) 
      $
      But this is a contradiction. This force $x in X^(H)$.
      
    Therefore, $Gamma_v$ is a maximal isotropy subgroup of $Gamma$.
    
  +
    
]



