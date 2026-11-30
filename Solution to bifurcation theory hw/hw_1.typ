#import "preamble.typ": *

#counter(heading).update(0)
= Homework 1

#problem[
  Let $Phi$ be a flow on $X = RR$.
  
  + Prove that periodic orbits cannot exist. Hint: Use the uniqueness theorem of ODE initial value problems.
  
  + What are possible $alpha$-limit and $omega$-limit sets of an orbit (consider bounded and unbounded orbits)?
  
  + Show that any bounded orbit converges to an equilibrium as $t -> oo$.
]
#answer[
  + 
    *Method 1*:
    Assume the periodic orbit $gamma(x_0)$ exists. Let $x_("min") := min(gamma(x_0))$. Then $f(x_("min")) = 0$ (where $f$ is vector field of $Phi$). Hence, $x_("min")$ is an equilibrium. But this is a contradiction. Therefore, periodic orbit cannot exist.  

    *Method 2*:
    For the sake of contradiction, assume there exist a periodic orbit $gamma(x_0)$ with periodic $p > 0$. Suppose the vector field of $Phi$ is $f(x)$. Then the line integral of vector field along $gamma(x_0)$ is
    $
      integral_(0)^(p) f(Phi^(t)(x_0)) dif t = 0 
    $
    By fundamental theorem of calculus,
    $
      f(Phi^(t)(x_0)) = 0 quad "for all" t in [0,p]
    $
    However, $r(x_0) != {x_0}$ by definition of periodic orbit, there exist $t_1 in [0,p]$ such that $Phi^(t_1)(x_0) != x_0$. By Mean value theorem (only valid in $RR^(1)$), there exist $c in (0,t_1)$ such that
    $
      f(Phi^(c)(x_0)) = (Phi^(t_1)(x_0) - x_0)/t_1 != 0 
    $
    This is a contradiction. Therefore, periodic orbit cannot exist.

  +
    #lemma[
      Any orbit of $Phi$ is monotonic.
    ]<lemma:1.1.1>
    #proof(of: [@lemma:1.1.1])[
      Assume there exist a orbit $gamma(x_0)$ of $Phi$ is not monotonic and equilibrium. Since $gamma(x_0)$ is not monotonic there exist a locally minimum $x_("min") in gamma(x_0)$ (or locally maximum $x_("max") in gamma(x_0)$) such that $f(x_(min)) = 0 $ (or $f(x_(max)) = 0 $), where $f$ is the vector field of $Phi$. Hence, $x_("min")$ is an equilibrium. But this is a contradiction. Therefore, any orbit of $Phi$ is monotonic.
    ]

    We know for any monotonic continuous function, it converges to a limit if and only if it is bounded. Hence, $omega$-limit and $alpha$-limit sets of any unbounded orbit are empty; Moreover, for any bounded orbit, its $omega$-limit set is an equilibrium, and its $alpha$-limit set is equilibrium.

  +
    Shows in part (ii).
]

#problem[
  Let $A = [a_(i j)] in M_n (RR)$. Prove that all entries of $e^(t A)$ are nonnegative for $t >= 0$ if and only if $a_(i j) >= 0$ for $i != j$. Hint: What is the relation between $e^(t A)$ and $A$?
]

#answer[
  If all entries of $e^(A t)$ are nonnegative for $t >= 0$. Consider the derivative of $e^(A t)$ at $t = 0$, we have
  $
    A = (dif )/(dif t) e^(A t) |_(t=0) = lim_(t -> 0) (e^(A t) - I)/t = lim_(t -> 0^(+)) (e^(A t) - I)/t
  $<eq:1.2.1>
  Since all entries of $e^(A t)$ are nonnegative for $t >= 0$, we have all non-diagonal entries of $e^(A t) - I$ are nonnegative for $t >= 0$. Therefore, all non-diagonal entries of $A$ are nonnegative by @eq:1.2.1.

  Conversely, if all non-diagonal entries of $A$ are nonnegative. Then for sufficient large $n$, all entries of $A + n I$ are nonnegative. Since
  $
    e^(A) = e^(-n I)e^(A + n I) = e^(-n) e^(A + n I) = e^(-n) sum_(k=0)^(oo) (A + n I)^k/k! 
  $
  and all entries of $(A + n I)^k$ are nonnegative for any $k$, all entries of $e^(A)$ are nonnegative.  
]

#problem[
  Consider the map
  $
    Phi^t (x_0) := cases(
      x_0/(1-x_0 t) & quad & "if "x_0 != 0,
      0 & quad & "if" x_0 = 0.
    )
  $
  for $x_0 in CC$ and $t in RR \\ { 1\/x_0 }$.
  
  + Verify the group property: $Phi^(t+s)(x_0) = Phi^t (Phi^s (x_0))$ for $x_0 in CC$ and $t, s, t + s != 1/x_0$.
  
  + Which vector field generates $Phi$?
  
  + Determine the $alpha$-limit set $alpha(x_0)$ and $omega$-limit set $omega(x_0)$ for every $x_0 in CC$.
  
  + Find all bounded/unbounded/stationary/periodic/homoclinic/heteroclinic orbits.
]

#answer[
  + 
    $
      Phi^(t)(Phi^(s)(x_0)) =& (x_0/(1-x_0 s))/(1-x_0/(1-x_0 s)t) 
      =& x_0/(1-x_0 s - x_0 t ) 
      =& x_0/(1-x_0(t+s)) 
      =& Phi^(t+s)(x_0)
    $
     
  +
    The vector field which generates $Phi$ is
    $
      f(x) :=&  lim_(h -> 0) (Phi^(h)(x) - x)/h = lim_(h -> 0) (x/(1-x h) - x)/h = lim_(h -> 0) (x - x + x^2 h)/(h(1-x h)) = lim_(h -> 0) (x^2)/(1-x h) \
      =&  x^2
    $

  +
    - 
      For $x_0 = 0$, the $omega$-limit set and $alpha$-limit set are ${0}$, clearly.
    - 
      For $x_0 != 0$, suppose $x_0 = u + i v$ where $u,v in RR$, we have
      $
        Phi^(t)(x_0) =& ((u + i v )overline(1- (u + i v) t))/abs(1- (u + i v) t)^2 
      $
      Thus, $lim_(t -> oo) abs(Phi^(t)) =0$ and $lim_(t -> -oo) abs(Phi^(t)) = 0$ . Hence, the $omega$-limit set and $alpha$-limit of $x_0 = u + i v$ set are ${0}$. 
  
  +
    *Bounded/Unbounded*: 
      - 
        For $x_0 = 0$, $Phi^(t)(x_0) = 0$. Thus the orbit of $x_0$ is bounded.
      - 
        For $x_0 != 0$, suppose $x_0 = u + i v$ where $u,v in RR$, we have
        $
          Phi^(t)(x_0) =& ((u + i v )overline(1- (u + i v) t))/abs(1- (u + i v) t)^2 \
        $
        The denominator is equal to
        $
          (1-u t)^2 + (v t)^2 = 1- 2 u t + (u t)^2 + (v t)^2 = 1 - 2 u t + (u^2 + v^2)t^2 
        $
        The discriminant of this is $sqrt(4u^2 - 4(u^2 + v^2)) = sqrt(-4v^2)$. Therefore, the orbit is bounded if $v != 0$, and unbounded if $v = 0$.

    *Stationary/Periodic*: 
      - 
        Since the vector field of $Phi$ is $f(x) = x^2$. The stationary orbit is $gamma(0)$. 
      - 
        There is no periodic orbit as part (iii) shows.
    *Homoclinic/Heteroclinic*:
      - 
        Clearly, stationary orbit $gamma(0)$ is the trivial homoclinic orbit and heteroclinic orbit. 

        For homoclinic orbit and heteroclinic orbit, these orbits must be bounded. Since the orbit $gamma(u + i v)$ is bounded if and only if $v != 0$, we have $gamma(u + i v)$ is homoclinic orbit only if $v != 0$ by part (iii). 
        
]

#problem[
  Consider the linear ODEs on $X = RR^2$,
  $
    mat(dot(x)_1; dot(x)_2) = mat(a, -b; b, a) mat(x_1; x_2),
  $
  with $a, b in RR$. Transform the ODEs into polar coordinates:
  $
    mat(x_1; x_2) = mat(r cos(phi); r sin(phi))
  $
  with $r > 0$ and $phi in RR\/2pi ZZ$. Consider the six cases: $a < 0$, $a = 0$, and $a > 0$, and also $b > 0$ and $b < 0$.
  
  + Sketch phase portraits in $(x_1, x_2)$-coordinates.
  
  + Sketch phase portraits in $(r, phi)$-coordinates. Hint: Use $(dif r )/ (d phi) = (dif r  \/ dif t ) / (d phi \/ dif t)$. 
]

#answer[
  +
    #let x = lq.arange(-3, 4, step:0.75)
    #let y = lq.arange(-3, 4, step:0.75)
    #let scale = 0.2
    #let quiver-diagram = lq.diagram.with(
      xaxis: (tick-distance: 2, label: [$x$]),
      yaxis: (tick-distance: 2, label: [$y$]),
      xlim: (-3, 3),
      ylim: (-3, 3),
      width: 4cm,
    )   

    #align(center)[ #grid(
        columns: (2),
        rows: (auto),
        row-gutter: 20mm, column-gutter: 20mm,
          quiver-diagram(
            title: [$a=0, b=1$],
            lq.quiver(x,y, (x,y)=> (-y,x), pivot: start, scale: scale)
            ),
          quiver-diagram(
            title: [$a=0, b=-1$],
            lq.quiver(x,y, (x,y)=> (y,-x), pivot: start, scale: scale)
            ),
          quiver-diagram(
            title: [$a=1, b=0$],
            lq.quiver(x,y, (x,y)=> (x,y), pivot: start, scale: scale)
            ),
          quiver-diagram(
            title: [$a=-1, b=0$],
            lq.quiver(x,y, (x,y)=> (-x,-y), pivot: start, scale: scale)
            ),
          quiver-diagram(
            title: [$a=1, b=-1$],
            lq.quiver(x,y, (x,y)=> (x+y,-x+y), pivot: start, scale: scale)
            ),
          quiver-diagram(
            title: [$a=-1, b=1$],
            lq.quiver(x,y, (x,y)=> (-x -y,x -y), pivot: start, scale: scale)
            ),
          quiver-diagram(
            title: [$a=1, b=1$],
            lq.quiver(x,y, (x,y)=> (x -y, x + y), pivot: start, scale: scale)
            ),
          quiver-diagram(
            title: [$a=-1, b=-1$],
            lq.quiver(x,y, (x,y)=> (-x+y, -x -y), pivot: start, scale: scale)
            ),
      ),]

  +
    By transforming the system to polar coordinates
    $
      mat(dot(x)_1; dot(x)_2) 
      = mat(
        (dif r)/(dif t)cos(phi) - r sin(phi)(dif phi)/(dif t);
        (dif r)/(dif t)sin(phi) + r cos(phi)(dif phi)/(dif t)
      )
    $
    Thus
    $
      mat(
        (dif r)/(dif t)cos(phi) - r sin(phi)(dif phi)/(dif t);
        (dif r)/(dif t)sin(phi) + r cos(phi)(dif phi)/(dif t)
      ) 
      = mat(
        a r cos(phi) - b r sin(phi);
        a r sin(phi) + b r cos(phi)
      )
    $
    That is
    $
      mat(
        cos(phi), - r sin(phi);
        sin(phi),  r cos(phi)
      ) 
      mat(
        (dif r)/(dif t);
        (dif phi)/(dif t)
      )
      = mat(
        r(a cos(phi) - b sin(phi));
        r(a sin(phi) + b cos(phi))
      )
    $<eq:1.4.1>
    Since
    $
      det(mat(
        cos(phi), - r sin(phi);
        sin(phi),  r cos(phi)
      )) = r != 0 
    $
    this system of equations @eq:1.4.1 have solution
    $
      (dif r)/(dif t) 
      =& det(display(mat(
        r(a cos(phi) - b sin(phi)), - r sin(phi);
        r(a sin(phi) + b cos(phi)),  r cos(phi)
      )))/(r) \
      =& 
      r det(display(mat(
        a cos(phi) - b sin(phi), - sin(phi);
        a sin(phi) + b cos(phi),  cos(phi)
      ))) \
      =& a r \
      \
      (dif phi)/(dif t)
      =& det(display(mat(
        cos(phi), r(a cos(phi) - b sin(phi));
        sin(phi), r(a sin(phi) + b cos(phi))
      )))/(r) \
      
      =& 
      det(display(mat(
        cos(phi), a cos(phi) - b sin(phi);
        sin(phi), a sin(phi) + b cos(phi)
      )))\
      =& b
    $
    Therefore, we can follows this to plot the phase portraits in $(r,phi)$ coordinates.

    #let x = lq.arange(-1, 7, step:0.5)
    #let y = lq.arange(-1, 5, step:0.5)
    #let scale = 0.125
    #let quiver-diagram = lq.diagram.with(
      xaxis: (tick-distance: 2, label: [$phi$]),
      yaxis: (tick-distance: 1, label: [$r$]),
      xlim: (0, 6),
      ylim: (0, 4),
    )   

    #align(center)[ #grid(
      columns: (2),
      rows: (auto),
      row-gutter: 20mm, column-gutter: 20mm,
        quiver-diagram(
          title: [$a=0, b=1$],
          lq.quiver(x,y, (x,y)=> (y,0), pivot: start, scale: scale)
          ),
        quiver-diagram(
          title: [$a=0, b=-1$],
          lq.quiver(x,y, (x,y)=> (-y,0), pivot: start, scale: scale)
          ),
        quiver-diagram(
          title: [$a=1, b=0$],
          lq.quiver(x,y, (x,y)=> (0,y), pivot: start, scale: scale)
          ),
        quiver-diagram(
          title: [$a=-1, b=0$],
          lq.quiver(x,y, (x,y)=> (0,-y), pivot: start, scale: scale)
          ),
        quiver-diagram(
          title: [$a=1, b=-1$],
          lq.quiver(x,y, (x,y)=> (-1,x), pivot: start, scale: scale)
          ),
        quiver-diagram(
          title: [$a=-1, b=1$],
          lq.quiver(x,y, (x,y)=> (1,-x), pivot: start, scale: scale)
          ),
        quiver-diagram(
          title: [$a=1, b=1$],
          lq.quiver(x,y, (x,y)=> (1,x), pivot: start, scale: scale)
          ),
        quiver-diagram(
          title: [$a=-1, b=-1$],
          lq.quiver(x,y, (x,y)=> (-1,-x), pivot: start, scale: scale)
          ),
      ),]
]

#question[
  Is the the following definition of periodic orbit equivalent? #face.think 
  +
    $gamma(x_0)$ is a periodic orbit if $gamma(x_0) = {Phi^(t)(x_0) | 0 <= t <= p}$ for some $p > 0$ and $gamma(x_0) != {x_0}$ 

  + 
    $gamma(x_0)$ is a periodic orbit if $gamma(x_0) != {x_0}$ and there exist $p > 0$ such that $Phi^(p)(x) = x$ for any $x in gamma(x_0)$. 
]

#answer[
  + 
    $=>$ (ii): 
    
    There exist $t_2 > 0$ such that $Phi^(-t_2)(x_0) = x_1$ for some $x_1 != x_0$ (otherwise, if $Phi^(-t_2)(x_0) = x_0$ for all $t_2 > 0$, then $Phi^(t_2)(x_0) = x_0$ for all $t_2 > 0$, but this conflicts to $gamma(x_0) != {x_0}$). Then $Phi^(t_2)(x_1) = x_0$ by group property. Since $gamma(x_0) = {Phi^(t)(x_0) | 0 <= t <= p}$ for some $p$, we have $Phi^(t_1)(x_0) = x_1$ for some $t_1 > 0$. Hence $Phi^(t_1 + t_2)(x_0) = x_0$ and $t_1 + t_2 > 0$. 
  
    Suppose $x in gamma(x_0)$. Then $Phi^(s)(x) = a$ for some $s$. Thus
    $
      Phi^(s + t_1 + t_2 - s)(x) = Phi^(-s)Phi^(t_1 + t_2)Phi^(s)(x) = Phi^(-s)Phi^(t_1 + t_2)(x_0) = Phi^(-s)(x_0) = x
    $
    Hence, $Phi^(t_1+t_2)(x) = x$ for any $x in gamma(x_0)$. Therefore, if $gamma$ is a periodic orbit, then there exist $p > 0$ such that $Phi^(p)(x) = x$ for any $x in gamma(x_0)$.

  + 
    $=>$ (i):
    Easy to proof.  
]

#question[
  Why periodic orbit of dynamic system have minimum period? (Dirichlet function is periodic, but doesn't have minimum period.) 
]
  
#answer[
  For the sake of contradiction, assume there exist periodic without minimum period. Since $gamma(x_0) != {x_0}$, there exist distinct point $a,b in gamma(x_0)$. Suppose $Phi^(t)(a) = b$ for some $t$. 
  
  By group property, there exist $p_n -> 0, p_n > 0$ and $p_n$ are periodic of such orbit. Then there exist $tilde(p)_n -> 0, tilde(p)_n > 0$ are periodic such that $t - sum_(k=0)^(n)tilde(p)_k in (0, 2^(-n)t)$. Hence, $t - sum_(k=0)^(n)tilde(p)_k -> 0$ and $Phi^(t - sum_(k=0)^(n)tilde(p)_k)(a) = b$ for all $n$. But this contradicts the continuity of $Phi$.  

  Therefore, the periodic orbit of dynamic system have minimum period. 
]


