#import "preamble.typ": *

#counter(heading).update(6)

= Homework 7

#problem[
  What does the normal form theory tell us about the dynamics near the equilibrium $x = 0$ of the ODEs
  $
  dot(x) = f(x) = O(|x|^2) quad "as" quad x -> 0,
  $
  where $f in C^infinity(RR^n)$?
]
#answer[
  
]


#problem[
  Consider parameter-dependent ODEs for $(x, lambda) in RR^n times RR^m$,
  $
  dot(x) =& f(x, lambda), \
  dot(lambda) =& 0.
  $
  Assume $f(0, lambda) equiv 0$. Thus, the linearization of the ODEs at $(x, lambda) = (0,0)$ yields
  $
  bar(A) = mat(A, 0; 0, 0), quad A = partial_x f(0,0).
  $
  Compare the $("ad" bar(A)^T)$-normal-form of the ODEs and the $("ad" A^T)$-normal-form of 
  $
    dot(x) = f(x, 0)
  $
  Prove that replacing the coefficients of the normal form to the latter by suitable polynomials in $lambda$ yields the normal form to the former.
]
#answer[
  
]


#problem[
  Consider the ODEs $dot(x) = f(x)$ with $f(0) = 0$. Suppose that $A = D f(0)$ is diagonalizable. Let $(x_s, x_c, x_u)$ be the spectral decomposition. Let the truncated $("ad" A^T)$-normal-form for $m >= 2$ be given by
  $
  mat(dot(y)_s; dot(y)_c; dot(y)_u) = mat(A_s, 0, 0; 0, A_c, 0; 0, 0, A_u) mat(y_s; y_c; y_u) + mat(g_s(y_s, y_c, y_u); g_c(y_s, y_c, y_u); g_u(y_s, y_c, y_u)) + O(|y|^(m+1))
  $
  as $y -> 0$. Prove
  $
  g_s(0, y_c, 0) equiv 0 quad "and" quad g_u(0, y_c, 0) equiv 0.
  $
  Thus, in the normal form, the center eigenspace is invariant and yields a center manifold. The normal form of the reduced ODEs is given by $dot(y)_c = A_c y_c + g_c(0, y_c, 0)$. Hint: Compare the growth rates of $e^(t A_s^T)$ and $e^(t A_c^T)$.
]
#answer[
  
]


#problem[
  Consider the ODEs $dot(x) = f(x)$ with $f(0) = 0$ and
  $
  D f(0) = A = mat(0, 1, 0; -1, 0, 0; 0, 0, 0).
  $

  + Determine the truncated $("ad" A^T)$-normal-form for $m = 2$.

  + Unfold the linearization with two parameters $(mu, lambda) in RR^2$,
    $
    mat(dot(y)_1; dot(y)_2; dot(y)_3) = mat(0; 0; mu) + mat(lambda, 1, 0; -1, lambda, 0; 0, 0, 0) mat(y_1; y_2; y_3) + O(|y|^2) quad "as" quad y -> 0,
    $
    with the truncated $("ad" A^T)$-normal-form for $m = 2$. Determine the curves of saddle-node bifurcation and Hopf-bifurcation in the $(mu, lambda)$-parameter-plane.

  + (extra 2 points) Sketch the phase portrait of the truncated normal form for relevant parameter values.
]
#answer[
  +
    Let $g$ be the $("ad" A^(T))$-normal form where $A = mat(0,1,0; -1,0,0; 0,0,0)$. Then 
    $
      & "ad"_(2) A^(T)(g(y_1,y_2,y_3)) \
      =& A^(T) g(y_1,y_2,y_3) - D g(y_1,y_2,y_3) A^(T) mat(y_1; y_2; y_3) \
      =& mat(0, 1, 0; -1, 0, 0; 0, 0, 0) mat(g_1; g_2; g_3) 
      - mat(partial_(y_1)g_1, partial_(y_2) g_1, partial_(y_3) g_1; partial_(y_1)g_2, partial_(y_2) g_2, partial_(y_3) g_2; partial_(y_1) g_3, partial_(y_2) g_3, partial_(y_3) g_3) 
      underbracket(
        mat(0, 1, 0; -1, 0, 0; 0, 0, 0) 
        mat(y_1; y_2; y_3), = mat(-y_2; y_1; 0)
      ) \
      =& mat(-g_2; g_1; 0) - mat(-y_2 partial_(y_1)g_1 + y_1 partial_(y_2)g_1; -y_2 partial_(y_1)g_2 + y_1 partial_(y_2)g_2; -y_2 partial_(y_1)g_3 + y_1 partial_(y_2)g_3) \
      =& mat(-g_2 + y_2 partial_(y_1)g_1 - y_1 partial_(y_2)g_1; #h(0.75em) g_1 + y_2 partial_(y_1)g_2 - y_1 partial_(y_2)g_2; #h(3em) y_2 partial_(y_1)g_3 + y_1 partial_(y_2)g_3)
    $
    
    
    Then $tilde(T)_2 g = (g_1,g_2,g_3) in K("ad"_(2) A^(T))$ implies
    $
      -g_2 + y_2 partial_(y_1)g_1 - y_1 partial_(y_2)g_1 =& 0  #<eq:7.4.1>\
      g_1 + y_2 partial_(y_1)g_2 - y_1 partial_(y_2)g_2 =& 0 #<eq:7.4.2>\
      y_2 partial_(y_1)g_3 + y_1 partial_(y_2)g_3 =& 0 #<eq:7.4.3>
    $
    Suppose $g_3 = c_(11)y_1^2 + c_(12)y_1y_2 + c_(13)y_1y_3 + c_(22)y_2^2 + c_(23)y_2y_3 + c_(33)y_3^2$. Then
    $
      partial_(y_1)g_3 = 2 c_(11)y_1 + c_(12)y_2 + c_(13)y_3 \
      partial_(y_2)g_3 = c_(12)y_1 + 2 c_(22)y_2 + c_(23)y_3 \ 
    $
    Thus @eq:7.4.3 becomes
    $
      2c_(11)y_1y_2 + c_(12)y_2^2 + c_(13)y_2y_3 + 2c_(22)y_1y_2 + c_(12)y_1^2 + c_(23)y_1y_3 = 0
    $
    By comparing the coefficients,
    $
      c_(11) - c_(22) =& 0 => c_(11) = c_(12) \
      c_(12) =& 0 \
      c_(13) =& 0 \
      c_(23) =& 0 \
    $
    Thus $g_3 = c_(11)y_1^2 + c_(11)y_2^2 + c_(33)y_3^2$. 

    Suppose 
    $
      g_1 =& a_(11)y_1^2 + a_(12)y_1y_2 + a_(13)y_1y_3 + a_(22)y_2^2 + a_(23)y_2y_3 + a_(33)y_3^2 \
      g_2 =& b_(11)y_1^2 + b_(12)y_1y_2 + b_(13)y_1y_3 + b_(22)y_2^2 + b_(23)y_2y_3 + b_(33)y_3^2
    $
    Substituting into @eq:7.4.1, we have
    $
      & b_(11)y_2^2 + b_(12)y_1y_2 + b_(13)y_1y_3 + b_(22)y_2^2 + b_(23)y_2y_3 + b_(33)y_3^2 \
      =& y_2(2a_(11)y_1 + a_(12)y_2 + a_(13)y_3) - y_1(a_(12)y_1 + 2a_(22)y_2 + a_(23)y_3) \
      =& 2a_(11)y_1y_2 + a_(12)y_2^2 + a_(13)y_2y_3 + a_(12)y_1^2 + 2a_(22)y_1y_2 + a_(23)y_1y_3 \
      =& (2a_(11) -2a_(22))y_1y_2 + a_(12)y_2^2 + a_(13)y_2y_3 - a_(12)y_1^2 + a_(23)y_1y_3
    $
    comparing the coefficients,
    $
      y_1^2 "term:" & quad & b_(11) =& -a_(12) #<eq:7.4.4>\
      y_1y_2 "term:" & quad &b_(12) =& 2a_(11) - 2a_(22) #<eq:7.4.5>\
      y_1y_3 "term:" & quad &b_(13) =& -a_(23) \
      y_2^2 "term:" & quad &b_(22) =& a_(12) #<eq:7.4.6>\
      y_2y_3 "term:" & quad &b_(23) =& a_(13) \
      y_3^2 "term:" & quad &b_(33) =& 0
    $
    For @eq:7.4.2, we have
    $
      & a_(11)y_1^2 + a_(12)y_1y_2 + a_(13)y_1y_3 + a_(22)y_2^2 + a_(23)y_2y_3 + a_(33)y_3^2 \
      =& -y_2(2b_(11)y_1 + b_(12)y_2 + b_(13)y_3) + y_1(b_(12)y_1 + 2b_(22)y_2 + b_(23)y_3) \
      =& -2b_(11)y_1y_2 - b_(12)y_2^2 - b_(13)y_2y_3 + b_(12)y_1^2 + 2b_(22)y_1y_2 + b_(23)y_1y_3 \
      =& (-2b_(11) + 2b_(22))y_1y_2 - b_(12)y_2^2 - b_(13)y_2y_3 + b_(12)y_1^2 + b_(23)y_1y_3
    $
    Comparing the coefficients, we have
    $
      y_1^2 "term:" & quad & a_(11) =& b_(12) #<eq:7.4.7>\
      y_1y_2 "term:" & quad & a_(12) =& -2b_(11) + 2b_(22) #<eq:7.4.8>\
      y_1y_3 "term:" & quad & a_(13) =& b_(23) \
      y_2^2 "term:" & quad & a_(22) =& -b_(12) #<eq:7.4.9>\
      y_2y_3 "term:" & quad & a_(23) =& -b_(13) \
      y_3^2 "term:" & quad & a_(33) =& 0
    $
    Substituting @eq:7.4.4 and @eq:7.4.6 into @eq:7.4.8,
    $
      & a_(12) = 2a_(12) + 2a_(12) \
      =>& a_(12) = 0 \
      =>& b_(11) = b_(22) = 0   
    $
    Substituting @eq:7.4.7 and @eq:7.4.9 into @eq:7.4.5,
    $
      & b_(12) = 2b_(11) + 2b_(22) \
      =>& b_(12) = 0 \
      =>& a_(11) = a_(22) = 0
    $
    Now we have
    $
      a_(11) = a_(12) = a_(22) = a_(33) =& 0 \
      b_(11) = b_(12) = b_(22) = b_(33) =& 0 \
      a_(13) =& b_(23)\
      a_(23) =& -b_(13) 
    $
    Let $p = a_(13), q = a_(23)$, we have
    $
      g = mat( p y_1y_3 + q y_2y_3; -q y_1y_3 + p y_2y_3; c_(11)(y_1^2 + y_2^2) + c_(33)y_3^2)
    $

    Therefore, the truncated normal form for $m=2$ is 
    $
    mat(dot(y)_1; dot(y)_2; dot(y)_3) = mat(0, 1, 0; -1, 0, 0; 0, 0, 0) mat(y_1; y_2; y_3) + mat(p y_1y_3 + q y_2y_3; -q y_1y_3 + p y_2y_3; c_(11)(y_1^2 + y_2^2) + c_(33)y_3^2)
    $
    where $p, q, c_(11), c_(33)$ are coefficients determined by the choice of the inner product.

  +
    

  +
    
]

