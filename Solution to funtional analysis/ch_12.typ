#import "preamble.typ": *

#counter(heading).update((11))
= 

//problem 12.2
#(problem-counter.update)((12,1))
#problem(title: [Compact operators on $C([0,1])$])[
  Show or give a counterexample for the compactness of $S : C([0,1]) → C([0,1])$, defined
  via $(S x)(t) = t x(t)$ for all $x ∈ C([0,1])$ and $t ∈ [0,1]$.
]
#answer[
  Consider the sequence ${x_n}_(n=1)^(oo)$ where $x_n$ is defined by $x_n (t) = t^(n)$ on $[0,1]$. Since $sup_(t in [0,1]) abs(x_n (t)) = 1$ for all $n$, ${x_n}_(n=1)^(oo)$ is bounded on $[0,1]$. For any subsequence ${x_n_k}_(k=1)^(oo)$, we have
  $
    lim_(k -> oo) (S x_n_k)(t) = lim_(k -> oo) t^(n_k + 1)=& cases(
      0 & quad & "if" t in [0,1),
      1 & quad & "if" t = 1
    )
  $
  This shows that any subsequential limit of ${S x_n}_(n = 1)^(oo)$ is not in $C([0,1])$. Therefore, $S$ is not a compact operator.
]


//problem 12.3
#(problem-counter.update)((12,2))
#problem(title: [Compact operators on $ell^2$])[
  Let $a_(j k) in RR$, $j, k in NN$, be given with $sum_(j=1)^infinity sum_(k=1)^infinity |a_(j k)|^2 < infinity$. Show that
  $
    K : ell^2 (RR) -> ell^2 (RR), quad x |-> (sum_(k=1)^infinity a_(1k) x_k, sum_(k=1)^infinity a_(2k) x_k, dots)
  $
  is compact.
]
#answer[
  Let $K_n: ell^2(RR) -> ell^2(RR)$ defined by 
  $
    K_n (x) = (sum_(k=1)^(oo)a_(1k)x_k, ... ,sum_(k=1)^(oo)a_(n k)x_k, 0, 0,...)
  $
  We first show that the codomain of $K_n$ is $ell^2(RR)$, truly. For any $x in ell^2(RR)$,
  $
    norm(K_n (x))_(2)^2 =& sum_(j=1)^(n) abs(sum_(k=1)^(oo)a_(j k) x_k)^2 \
    <=& sum_(j=1)^(n)(sum_(k=1)^(oo)abs(a_(j k)^2))(sum_(k=1)^(oo)abs(x_k)^2) & quad & "by Cauchy–Schwarz inequalities" \
    =& sum_(j=1)^(n)(sum_(k=1)^(oo)abs(a_(j k)^2)) norm(x)_(2) \
    <& oo & quad & "by definition" 
  $
  This shows that the codomain of $K_n$ is $ell^2(RR)$. By similar method, we also can show the codomain of $K$ is also $ell^2(RR)$.
  

  Next we show that $K_n$ is linear and finite-dimensional. For any $x,y in ell^2(RR), lambda in RR$,
  $
    & K_n (x) + lambda K_n (y) \
    =& (sum_(k=1)^(oo)a_(1k)x_k, ... ,sum_(k=1)^(oo)a_(n k)x_k, 0, 0,...) 
    + lambda(sum_(k=1)^(oo)a_(1k)y_k, ... ,sum_(k=1)^(oo)a_(n k)y_k, 0, 0,...) \
    =& (sum_(k=1)^(oo)a_(1k)x_k + lambda sum_(k=1)^(oo)a_(1k)y_k, ... ,sum_(k=1)^(oo)a_(n k)x_k + lambda sum_(k=1)^(oo)a_(n k)y_k, 0, 0,...) \
    =& (sum_(k=1)^(oo)a_(1k)(x_k + lambda y_k), ... ,sum_(k=1)^(oo)a_(n k)(x_k + lambda y_k), 0, 0,...) \
    =& K_n (x+lambda y)
  $
  Hence, $K_n in L(ell^2(RR), ell^2(RR))$. Moreover,
  $
    "ran" K_n = span{e_1,...,e_n}
  $
  where $e_j$ the sequence with all entries 0 except the $j$-th element. Thus $"ran" K_n$ is finite-dimensional for all $n$.

  Finally, since $sum_(j=1)^infinity sum_(k=1)^infinity |a_(j k)|^2 < infinity$, we have $lim_(n -> oo) sum_(j=n)^infinity sum_(k=1)^infinity |a_(j k)|^2 = 0$. Then for any $x in ell^2(RR)$,
  $
    norm((K - K_n)(x))^2_(2) 
    =& sum_(j=n+1)^(oo) abs(sum_(k=1)^(oo)a_(j k) x_k)^2 \
    <=& sum_(j=n+1)^(oo) (sum_(k=1)^(oo)abs(a_(j k))^2)(sum_(k=1)^(oo)abs(x_k)^2) & quad & "by Cauchy–Schwarz inequalities" \
    <=& (sum_(j=n+1)^(oo) sum_(k=1)^(oo)abs(a_(j k))^2) norm(x)_(2) \
  $
  Hence,
  $
    lim_(n -> oo) norm((K - K_n)(x))^2_(2) <= lim_(n -> oo) (sum_(j=n+1)^(oo) sum_(k=1)^(oo)abs(a_(j k))^2) norm(x)_(2) = 0
  $
  Thus $K_n -> K$. Therefore, $K$ is compact by Corollary 12.8.
]

