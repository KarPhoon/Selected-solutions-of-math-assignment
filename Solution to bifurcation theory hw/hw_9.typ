#import "preamble.typ": *

#counter(heading).update(8)
= Homework 9

#problem[
  Determine all Banach spaces $W$ and $Z$ that possess a linear Benged operator $K: W -> Z$ that is both compact and Fredholm. Determine the Fredholm index for every such $K$.
]
#answer[
  - 
    If $W$ and $Z$ are $n$ and $m$ dimension, respectively. For any $L in L(W,Z)$, $L$ is continuous (since $W$ is finite-dimensional), and hence bounded. Since $dim cal(R)(T)$ is finite, $T$ is compact (@clason2020introduction, p.114). 
    
    Since $W$ and $Z$ are finite-dimensional, we have $dim cal(K)(L) <oo$ and $ dim cal(R)(L)^(complement) < oo$. Thus $L$ is Fredholm. 

    Therfore, $W$ and $Z$ possess a desired operator in this case.

    The Fredholm index of $L$ is
    $
      "ind"(L) =& "ind"(L + (-L)) quad   "by Proposition 1.26.(ii) in Lecture Note" \
      =& "ind"(0) \
      =& n - m
    $
     
  - 
    If $W$ is finite-dimensional and $Z$ is infinite-dimensional. Then $dim cal(R)(L)^(complement)$ is infinite for any $L in L(W,Z)$. Hence, there no linear Fredholm operator.

  -
    If $W$ is infinite-dimensional and $Z$ is finite-dimensional. Then $cal(R)(L)$ is finite for any $L in L(W,Z)$. By rank-nullity theorem, we have
    $
      dim cal(K)(L) = dim W - dim cal(R)(L) = oo
    $
    Hence, there no linear Fredholm operator.

  - 
    If $W$ and $Z$ are infinite-dimensional. Assume there exist a linear bounded operator $L: W -> Z$ that is both compact and Fredholm. Then $0 = L - L$ is Fredholm by Proposition 1.26.(ii) in Lecture Note. However, this a contradtion since $dim cal(K)(0) = oo$.
    
  Therefore, only finite-dimensional $W$ and $Z$ possess a linear bounded operator $K: W -> Z$ that is both compact and Fredholm, and the Fredholm index of such operator is $n-m$ if $dim(W) = n$ and $dim(Z) = m$. 
]


#problem[
  Let $X$ be a Banach space. Prove that the following statements are equivalent:

  - There exists a linear bounded projection $P: X -> X$, that is, $P^2 = P$ and $X = X_1 plus.o X_2$ with $X_1 = cal(K)(P)$ and $X_2 = cal(R)(P)$.
  - There are closed linear subspaces $X_1$ and $X_2$ of $X$ such that $X = X_1 plus.o X_2$.
]
#answer[
  - 
    If there exist a linear bounded operator $P: X -> X$. Then for any $x in X$, 
    $
      x = (I - P)x + P x
    $
    Since
    $
      P(I - P)x = P x - P^2 x = P x - P x = 0
    $
    we have
    $
      (I - P)x in cal(K)  
    $
    Hence, 
    $
      X = cal(K)(P) + cal(R)(P) \ 
    $
    For any $x in cal(R)(P)\/{0}$, there exist $y in X$ such that $P y = x$. Then
    $
      P x = P^2 y = P y = x != 0
    $
    This implise
    $
      X = cal(K)(P) plus.o cal(R)(P) \ 
    $
    Morevore,
    $
      & P "is bounded linear operator"  \ 
      =>& P "is continuous" \
      =>& cal(K)(P) = P^(-1)({0}) "is closed since" P "is countinuous and" {0} "is closed" \
    $
    and 
    $
      &&  y_n in cal(R)(P), y_n -> y #<eq:9.2.1>\ 
      =>&&  P y_n ->  P y & quad  "by continuity of P" \
      =>&& y_n -> P y #<eq:9.2.2>\
      =>&& P y = y & quad  "by" #ref(<eq:9.2.1>), #ref(<eq:9.2.2>) "and uniqueness of limit " \
      =>&& cal(R)(P) "is closed" \
    $
    Therefore, there are closed linear subspace $X_1$ and $X_2$ of $X$ such that $X = X_1 plus.o X_2$.  
    
  - 
    If there are closed linear subspaces $X_1$ and $X_2$ of $X$ such that $X = X_1 plus.o X_2$. Then for any $x in X$, we have
    $
      x = x_1 + x_2 quad  "for some" x_1 in X_1, x_2 in X_2
    $
    Define $P: X -> X$ by $P x = x_2$. Then $P^2 = P$. For any $x = x_1 + x_2, y = y_1 + y_2 in X$ and $c in FF$, where $x_1,y_1 in X_1$ and $x_2,y_2 in X_2$, we have
    $
      P(x + c y) =&  P(x_1 + x_2 + c y_1 + c y_2) \
      =& P((x_1 + c y_1) + (x_2 + c y_2)) \
      =& x_2 + c y_2 \
      =& P(x_1 + x_2) + c P(y_1 + y_2) \
      =& P(x) + c P(y) \
    $
    Hence, $P$ is linear. 

    Define product space $X_1 times X_2$ with norm:
    $
      norm((x_1,x_2))_(X_1 times X_2) = norm(x_1)_(X) + norm(x_2)_(X) 
    $
    Then $(X_1 times X_2, norm(dot)_(X_1 times X_2))$ is a Banach space. Define map $T: X_1 times X_2 -> X$ by $T(x_1,x_2) = x_1 + x_2$. Then 
    $
      & T "is linear and bijective" \
      =>& T "is open since" T "is bijective and open mapping theorem" \
      =>& T^(-1) "is continuous" \
      <=>& T^(-1) "is bounded" \
    $
    Define projection $pi: X_1 times X_2 -> X_2$ by $pi(x_1,x_2) = x_2$. Then $pi$ linear, and $pi$ is bounded as following shows:
    $
      norm(pi(x_1,x_2))_(X) = norm(x_2)_(X) <= norm(x_1)_(X) + norm(x_2)_(X) = norm((x_1,x_2))_(X_1 times X_2) \
    $
    Hence, for any $x = x_1 + x_2 in X$, where $x_1 in X_1$ and $x_2 in X_2$, we have   
    $
      pi compose T^(-1) x = pi compose T^(-1) (x_1 + x_2) = pi(x_1, x_2) = x_2 = P(x_1 + x_2) = P x \
    $
    Thus $P = pi compose T^(-1)$. Since $pi$ and $T^(-1)$ are bounded, $P$ is bounded. 

    Thereofore, there exists a linear bounded projection $P: X -> X$.
]


#problem[
  Consider the integral equation,
  $
  x(t) = integral_0^t k(t, s) x(s) d s + h(t), quad x(0) = 0,
  $<eq:9.3.1>
  for given continuous functions
  $
  k in C^0([0,1]^2, RR), quad h in C_0^0([0,1], RR) := C^0([0,1], RR) inter {h(0) = 0}.
  $
  Prove the existence and uniqueness of a solution $x in C^0([0,1], RR)$. Hint: Formulate the equation as $L x = h$ with some linear operator $L$. Show that $L$ is Fredholm of index zero, for which you may apply the Arzelá-Ascoli theorem. Use Gronwall's inequality to show that $cal(K)(L)$ is trivial.
]
#answer[
  We first reformulate the equation. Define the operator $K: C^(0)([0,1],RR) -> C^(0)([0,1],RR)$ by
  $
    K x(t) = integral_0^(t)k(t,s)x(s)dif s 
  $
  and defined $L: C^(0)([0,1],RR) -> C^(0)([0,1],RR)$ by $L := I - K$. Then the integral equation @eq:9.3.1 can be reformulated as
  $
    L x = h  
  $<eq:9.3.2>
  (Note that $x(0) = 0$ is ensured by $h(0) = 0$)

  If $x in cal(K)(L)$, then $L x = 0$. This implise
  $ 
    && L x =& 0 \
    =>&& x =& K x \
    =>&& x(t) =&  integral_0^(t)k(t,s)x(s)dif s \
    =>&& abs(x(t)) <=& integral_0^(t) abs(k(t,s)) abs(x(s)) dif s \
    =>&& abs(x(t)) <=& 0 quad "by Gronwall's inequality" \
  $

  This shows $cal(K)(L) = {0}$. That is $L$ is injective.

  #lemma(title: [Arzelá-Ascoli Theorem])[
    If $K$  is compact, if $f_n in C^(0)(K)$ for $n = 1, 2, 3,...$, and if ${f_n}$ is pointwise bounded and equicontinuous on $K$, then ${f_n}$ contains a uniformly convergent subsequence (@rudin1976principles, p.158).
  ]
  #lemma[
    Let $X$ and $Y$ be Banach space and $T: X -> Y$ be linear. Then $T$ is compact if and only if it maps every bounded sequence ${x_n}$ in $X$ onto a sequence ${T x_n}$ in $Y$ which has a convergent subsequence. (@kreyszig1991introductory , p.407)
  ]<lemma:9.2>

  #lemma[
    K is compact operator
  ]<lemma:9.3>
  #proof(title: [Proof of @lemma:9.3])[
    (ref. @kreyszig1991introductory p.454) $K$ is linear, clearly. Since
    $
      norm(K x) =& sup_(t in [0,1]) abs(K x(t)) \
      =& sup_(t in [0,1]) abs(integral_0^(t)k(t,s)x(s)dif s) \
      <=& sup_(t in [0,1]) integral_0^(t)abs(k(t,s))abs(x(s))dif s \
      <=& sup_(t in [0,1]) integral_0^(t)abs(k(t,s))norm(x(s))dif s \
      <=& sup_(t in [0,1]) integral_0^(t) abs((k,s))dif s norm(x)
    $
    we have $K$ is bounded. Let ${x_n}$ be any bounded sequence in $X$, then there exist $c$ such that 
    $
      norm(x_n) < c quad  "for all" n
    $<eq:9.3.3>
    Let $y_n =K x_n$. Then $norm(y_n) <= norm(K)norm(x_n)$. Hence, ${y_n}$ is also bounded. Next we show ${y_n}$ is equicontinuous. Since $k$ is countinuous on [0,1] and $[0,1]$ is compact, $k$ is uniformly countinus on $[0,1]$. Hence, given $epsilon > 0$, there is a $delta > 0$ such that for all $s in [0,1], t_1, t_2 in [0,1]$ and $abs(t_1 - t_2) < delta$ implise
    $
      abs(k(t_1,s) - k(t_2,s)) < epsilon/(2c)
    $<eq:9.3.4>
    by uniformly countinus of $k$. 

    Hence, for any $n$ and $t_1, t_2 in [0,1]$ which $abs(t_1-t_2) <= delta$, we have
    $
      & abs(y_(n)(t_1) - y_(n)(t_2))\
      =& abs(integral_0^(t_1)k(t_1,s)x_(n)(s)dif s quad - integral_0^(t_2)k(t_2,s)x_(n)(s)dif s) \
      <=& lr(|integral_0^(1)k(t_1,s)x_(n)(s)dif s - integral_(t_1)^(1)k(t_1,s)x_(n)(s)dif s \ &- (integral_0^(1)k(t_2,s)x_(n)(s)dif s - integral_(t_2)^(1)k(t_2,s)x_(n)(s)dif s) |) \
      <=& lr(|integral_0^(1)[k(t_1,s) - k(t_2,s)]x_(n)(s)dif s - (integral_(t_1)^(t_2)[k(t_1,s) - k(t_2,s)]x_(n)(s)dif s)|) \
      <=& abs(integral_0^(1)[k(t_1,s) - k(t_2,s)]x_(n)(s)dif s) + abs(integral_(t_1)^(t_2)[k(t_1,s) - k(t_2,s)]x_(n)(s)dif s) \
      <=& integral_0^(1)abs(k(t_1,s)-k(t_2,s))norm(x_(n))dif s + integral_0^(1)abs(k(t_1,s)- k(t_2,s))norm(x_(n))dif s \
      <=& 2 (epsilon/(2c))c quad "by" #ref(<eq:9.3.3>) "and" #ref(<eq:9.3.4>) \
      <=& epsilon \
    $
    This shows ${y_n}$ is equicontinuous. By Arzelá-Ascoli theorem, there exists a subsequence converges subsequence of ${y_(n)}$. Since ${x_n}$ was arbitrary bounded sequence and $y_n = K x_n$, compactness of $K$ follow from @lemma:9.2.
  ]

  Since $K$ is compact, $I - K$ is Fredholm with Fredholm index $0$. That is $L$ is Fredholm with Fredholm index $"ind"(L) = 0$. Since $"ind"(L) = 0$ and $dim cal(K)(L) = 0$, we have $dim cal(R)(L)^(complement) = 0$. Thus $L$ is surjective. Hence $L$ is bijective. 

  Hence, there exists a unique solution $x in C^(0)([0,1],RR)$ of functional equation @eq:9.3.2. Therefore, there exist a unique solution $x in C^(0)([0,1],RR)$ of integral equation @eq:9.3.1.
]


#problem[
  Consider the ODEs
  $
    dot(x) = f(x,lambda) 
  $<eq:9.4.1>
  with smooth $f: R^(n) times R -> R^(n)$ and $f(0,lambda) = 0$. Suppose that the linearization $A(0) := partial_(x)f(0,0)$ has zero as a geometrically simple but algebraically double eigenvalue. Can we apply the stationary bifurcation theorem to prove the existence of bifurcation branches? Explain why.  
]
#answer[
  In order apply the stationary bifurcation theorem, we need to check the assumtions of Crandall-Rabinowitz Theorem
  + $f(0,lambda) = 0$ for $lambda in RR$
  + $A(0) := partial_(x)f(0,0): RR^(n) -> RR^(n)$ is Fredholm of index $0$
  + $dim(cal(K)(A)) = 1$ and $cal(K)(A) = {xi_0}$ 
  + (tranverse crossing condition) $P partial_(lambda)partial_(x)f(0,0)xi_0 != 0$ 

  Condition (i) is satisfied by assumtions of ODEs @eq:9.4.1

  Condition (ii) is satisfied as Example 20 in Lecture Note shows $"ind"(A(0)) = n-n = 0$.

  Condition (iii) is satisfied since $A(0)$ has geometrically simple eigenvalue.

  For condition (iv), (TODO)
]



