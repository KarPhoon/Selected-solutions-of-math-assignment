#import "preamble.typ": *

#counter(heading).update(3)
= Homework 4
#problem[
  Consider $dot(x) = f(x)$, $f in C^1(RR^n)$ with $f(0) = 0$. Assume that zero is a (algebraically) simple eigenvalue of $D f(0)$ and
  all other eigenvalues have nonzero real part. Can there exist periodic orbits in arbitrarily small neighborhoods of $x = 0$?
]
#answer[
  Since $dim(E_c) = 1$, $W^(c)_("loc")$ is $1$ dimension.
  / Case 1:
    For any $x in W^(c)_("loc")$, since $W^(c)$ is flow-invariant and Homework 1 prob.1 (the flow on $RR$ doesn't have periodic orbit), there doesn't exist periodic orbit in $B_(epsilon)(0)$.  

  / Case 2:
    (TODO: Fix the proof) For any $x in.not W^(c)_("loc")$, suppose $x = x_s+ x_c$, by slaving principle, there exist $a,b > 0$ such that $abs(x_s (t) - psi^(c)(x_c (t))) < a e^(t b)$. Suppose $abs(x_(s)(0) - psi^(c)(x_c (0))) = r$. Then there exist $T$ such that $t >= T$ implies
    $
      x(t) in.not union.big_(x_c in W^(c)_("loc")) B_r (x_c) \\ union.big_(x_c in W^(c)_("loc") )B_(a e^(-T b))(x_c)
    $
    This implies that there no $t > 0$ such that $Phi^(t)(x) = x$. Therefore, there doesn't exist periodic orbits in arbitrarily small neighborhoods of $x = 0$

]


#problem[
  Consider the parameter-dependent ODEs
  $
    dot(x) &= x - y - lambda + 2(x + y)^2,\
    dot(y) &= -x + y - lambda. 
  $
  Sketch the phase portraits for $lambda = 0$ and small $0 < |lambda| << 1$, respectively. Does a saddle-node bifurcation
  occur at $lambda = 0$?
]
#answer[
  #figure(grid(columns: 2,  row-gutter: 2mm, column-gutter: 1mm, 
  image("./figures/hw4-1.png"), 
  image("./figures/hw4-2.png"), 
  [(a) $lambda = 0$ ], 
  [(b) $lambda = 0.0001$]),
  caption: "Phase portraits of Problem 4.2"
)
  With linear coordinate transformation, let $v = x + y$ and $w = x - y$, then
  $
    dot(v) =& -2lambda + 2v^2 \
    dot(w) =& 2w + 2v^2
  $
  Consider the extended ODEs
  $
    dot(v) =& -2lambda + 2v^2 \
    dot(w) =& 2w + 2v^2 \
    dot(lambda) =& 0
  $
  We apply center manifold reduction for all $lambda$, then reduced ODEs is  
  $
    dot(v) =& -2lambda + 2v^2 \
    dot(lambda) =& 0
  $
  Thus the saddle-node bifurcation occur at $lambda = 0$
  #figure(
    image("./figures/hw4-5.png", width: 60%),
    caption: [Saddle-node bifurcation],
  )
  
  
   
]



#problem[
  Consider the ODEs
  $
    dot(x) &= x y, \
    dot(y) &= -y + x^3.
  $
  
  Use a local center manifold to decide whether the equilibrium $(0, 0)$ is stable, asymptotically stable, or unstable.
]
#answer[
  The Jacobin of vector field $f(x,y)$ of this ODEs is
  $
    D f(x,y) = mat(
      y , 3x;
      x, -1 
    ) 
  $
  Thus 
  $
    D f(0,0) = mat(
      0 , 0;
      0, -1 
    ) 
  $
  Hence, $E_s = {(0,y) | y in RR}$ and $E_c = {(x,0) | x in RR}$. Let $y = psi^(c)(x) = sum_(j=0)^(oo)a_j x^(j)$. By tangency, $a_0 = a_1 = 0$. Hence,
  $
    &&  dot(y) =& -y + x^(3) \
    =>&& (psi^(c)(x))'dot(x) =&  -psi^(c)(x) + x^(3) \
    =>&& (psi^(c)(x))'x y  =&  -psi^(c)(x) + x^(3) \
    =>&& (psi^(c)(x))'x psi^(c)(x) =&  -psi^(c)(x) + x^(3) \
    =>&& (2a_2x + 3a_3x^2 + O(x^(3))) x (a_2x^2 + a_3x^3 + O(x^(3))) =& -(a_2x^2 + a_3x^3 + O(x^(4))) + x^(3) \
    =>&& O(x^(4)) =& -a_2 x^2 + (1-a_3)x^(3) + O(x^(4))
  $
  Thus $a_2 = 0, a_3 = 1$ by comparing coefficients. 

  Then
  $
    dot(x) = x psi^(c)(x) = x (x^(3) + O(x^(4))) = x^(4) + O(x^(5)) > 0 quad "for all" x
  $
  Therefore, this ODEs is unstable at equilibrium $(0,0)$.  
]


#problem[
  Consider the ODEs with a small parameter $epsilon in RR$,
  $
    dot(x) &= epsilon x + x y - x^3, \
    dot(y) &= -y - x^2 + y^2.
  $<eq:prob.4.1.1>

  We want to study local dynamics near the equilibrium $(0, 0)$.

  + Do the ODEs @eq:prob.4.1.1 possess local center manifolds for $epsilon != 0$?

  + Consider the extended ODEs in $RR^3$,
    
    $
      dot(x) &= epsilon x + x y - x^3, \
      dot(y) &= -y - x^2 + y^2,\
      dot(epsilon) &= 0. 
    $<eq:prob.4.1.2>
    
    Show that the extended ODEs @eq:prob.4.1.2 possess a two-dimensional center manifold given by the graph of $y = psi^c (x, epsilon)$.

  + Let the reduced ODEs be given by
    $
      dot(x) &= g(x, epsilon), \
      dot(epsilon) &= 0.
    $

  Find the Taylor expansion of $g$ up to the third order.
]
#answer[
  +
    For $epsilon != 0$, the Jacobin of vector field $f(x,y)$ of the ODEs @eq:prob.4.1.1 at $(0,0)$ is
    Thus
    $
      D f(0,0) = mat(
        epsilon, 0;
        0, -1
      ) 
    $
    Hence, there no zero eigenvalue. Therefore, the ODE @eq:prob.4.1.1 doesn't possess local center manifolds for $epsilon != 0$. 

  + 
    The Jacobin of vector field $f(x,y,epsilon)$ of the extended ODEs @eq:prob.4.1.2 at $(0,0,0)$  is
    $
      D f(0,0) = mat(
        epsilon, 0, 0;
        0, -1, 0;
        0, 0, 0
      ) 
    $
    For the equilibrium $(0,0,0)$ of the extended ODEs @eq:prob.4.1.2, $epsilon = 0$. Thus $dim(E_c) = 2$. By global center manifold theorem, there exist a Lipschitz function $psi^(c): E_c -> E_s$ whose graph is equals $W^(c)$, so
    $
      dim(W^(c)) = dim({(x_c, psi^(c)(x_c))} | x_c in E_c}) = 2
    $
    (The dimension of graph of function $f$ is the same as the dimension of the domain of $f$.)
    
    Therefore, $dim(W^(c)) = 2$ for equilibrium $(0,0,0)$ of this extended ODEs.

  +
    Let
    $
      y =& psi^(c)(x,epsilon) \
      =& sum_(j=0)^(oo) sum_(i=0)^(j) a_(j-i,i)x^(j-i)epsilon^(i)  quad  "Taylor expansion" \
      =& underbracket(a_(00) + a_(10)x + a_(01)epsilon, =0 quad "by tangency") + a_(20)x^2 + a_(11)x epsilon + a_(02)epsilon^2 + O((x+epsilon)^3) \
      =& a_(20)x^2 + a_(11)x epsilon + a_(02)epsilon^2 + O((x+epsilon)^3) 
    $
    Then LHS of $dot(y) = -y -x^2 + y^2$ is 
    $
      dot(y) =&  (dif )/(dif t)psi^(c)(x,epsilon) \
      =& (partial psi^(c))/(partial x) dot(x) + (partial psi^(c))/(partial epsilon) dot(epsilon) \
      =& (partial psi^(c))/(partial x) dot(x) & quad & "since" dot(epsilon) = 0 \
      =& (partial psi^(c))/(partial x) (epsilon x + x y - x^3) \
      =& (partial psi^(c))/(partial x) (epsilon x + x psi^(c)(x,epsilon) - x^3)
    $
    and RHS of $dot(y) = -y -x^2 + y^2$ is
    $
      -y -x^2 + y^2 =& -psi^(c)(x,epsilon) - x^2 + (psi^(c)(x,epsilon))^2 \
      =& - psi^(c)(x,epsilon) -x^2 + O((x+epsilon)^(4))
    $
    Thus
    $
      & (2a_(20)x + a_(11)epsilon + O((x+epsilon)^2))(epsilon x + x(a_(20)x^2 + a_(11)x epsilon + a_(02)epsilon^2 + O((x+epsilon)^(3)))-x^(3)) \
      =& -(a_(20)x^2 + a_(11)x epsilon + a_(02)epsilon^2 + O((x+epsilon)^(3))) - x^2 + O((x+epsilon)^(4))
    $
    Comparing coefficients:
    $
      x^2 "term:" & quad  0 = -a_(20)x^2-x^2 &=>&a_(20) = -1 \
      epsilon^2 "term:" & quad  0 = -a_(02)epsilon^2 &=>& a_(02) = 0 \
      x epsilon "term:" & quad 0 = -a_(11)x epsilon &=>& a_(11)=0
    $
    Hence,
    $
      y = psi^(c)(x,epsilon) = -x^2 + O((x+epsilon)^(3))
    $
    Therefore,
    $
      dot(x) =& epsilon x + x y - x^(3) \
      =& epsilon x + x (-x^2 + O((x+epsilon)^(3))) - x^(3) \
      =& epsilon x -2x^(3) + O((x+epsilon)^(4))
    $
    So the Taylor expansion of $g$ to third order term is
    $
      g(x,epsilon) = epsilon x -2x^(3) + O((x+epsilon)^(4))
    $
    (Well, I using two variable Landau big-$O$ here, but not really sure about that, I just guess it might have form $O((x+epsilon)^(n))$ in this case. I will checking that in other day soon) 
]

#question[
  Does bifurcation might cause statistics misinterpretation? How to avoid it?
]







