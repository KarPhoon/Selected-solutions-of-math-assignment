#import "preamble.typ": *

#counter(heading).update(7)
= Homework 8

#problem[
  Consider a vector polynomial $p: RR^2 -> RR^2$,
  $
  p(x, y) = sum_(0 <= k + ell <= m) p_(k ell) x^k y^ell, quad p_(k ell) in RR^2.
  $

  + Prove that $p$ can be written in complex notation $q: CC -> CC$ via $z = x + i y$,
    $
    p(x, y) = (Re(q(z)), Im(q(z))), quad q(z) = sum_(0 <= k + ell <= m) q_(k ell) z^k z^ell, quad q_(k ell) in CC.
    $

  + Let $phi: RR^2 -> RR^2$ be $S O(2, RR)$-equivariant in the following sense:
    $
    phi(gamma mat(x; y)) = gamma phi(mat(x; y)) quad "for" quad gamma in S O(2, RR).
    $
    Prove that the Taylor polynomial $T_m phi$ at $(x, y) = (0,0)$ for any finite order $m in NN$ has the complex notation
    $
    T_m phi(z) = z sum_(0 <= k < m/2) phi_k |z|^(2 k).
    $
]
#answer[
  +
    Let $z = x + i y$, then $overline(z) = x - i y$. Thus
    $
      & x =(z + overline(z))/2, quad y = (z - overline(z))/(2i) \
      =>& x^(k) = sum_(a=0)^k binom(k,n) 1/2^(k)z^a overline(z)^(k-a) , quad 
      y^(ell) = sum_(b=0)^ell binom(ell,n) 1/(2i)^(ell) z^b (-overline(z))^(ell-b) \
      =>& x^(k)y^(ell) = sum_(a=0)^k sum_(b=0)^ell binom(k,n) binom(ell,n) ((-1)^(ell-b))/(2^(k+ell)i^(ell))z^(a+b) overline(z)^((k+ell) - (a+b)) #<eq:8.1.1>
    $
    Suppose $p_(k ell) = (u_(k ell), v_(k ell))$. Let $c_(k ell) = u_(k ell) + i v_(k ell)$. Hence,
    $
      p(x,y) =& sum_(0 <= k+ell <= m) (u_(k ell), v_(k ell)) x^k y^ell \
      =& sum_(0 <= k+ell <= m) (u_(k ell), 0) x^k y^ell + sum_(0 <= k+ell <= m) (0, v_(k ell)) x^k y^ell \
      =& (Re(sum_(0 <= k+ell <= m) c_(k ell) x^k y^ell), Im(sum_(0 <= k+ell <= m) c_(k ell) x^k y^ell)) \
    $
    Let
    $
      q(z) = q(x + i y) :=&  sum_(0 <= k+ell <= m) c_(k ell) x^(k)y^(ell) \
      =& sum_(0 <= k+ell <= m) c_(k ell) sum_(a=0)^k sum_(b=0)^ell binom(k,n) binom(ell,n) ((-1)^(ell-b))/(2^(k+ell)i^(ell))z^(a+b) overline(z)^((k+ell) - (a+b)) quad  "by" #ref(<eq:8.1.1>)
    $
    Let $k' = k+ell, ell' = (k+ell) - (a+b)$. Then
    $
      q(z) =  sum_(0 <= k'+ell' <= m) c_(k ell) sum_(a=0)^k sum_(b=0)^ell binom(k,n) binom(ell,n) ((-1)^(ell-b))/(2^(k+ell)i^(ell))z^(k') overline(z)^(ell')
    $
    Let $q_(k' ell')$ be the coefficient of $z^(k')overline(z)^(ell')$, we have
    $
      q(z) = sum_(0 <= k'+ell' <= m) q_(k' ell') z^(k') overline(z)^(ell') \
    $
    This complete the proof.
  
  +
    By part (i) shows, we can write finite order Taylor polynomial $T_m phi$ at $(0,0)$ in complex form
    $
      T_(m)phi(z) = sum_(0 <= k+ell <= m) q_(k + ell) z^(k) overline(z)^(ell) 
    $<eq:8.1.2>
    Since $phi$ is $S O(2,RR)$-eqivariant, we have
    $
      phi(e^(i theta) z) = e^(i theta) phi(z) quad "for all" e^(i theta) in S O(2,RR) \
    $
    Substituting @eq:8.1.2, we have 
    $
      && sum_(0 <= k+ell <= m) q_(k + ell) (e^(i theta) z)^(k) (e^(-i theta) overline(z))^(ell) =& e^(i theta) sum_(0 <= k+ell <= m) q_(k + ell) z^(k) overline(z)^(ell) & quad & "for all" theta \
      =>&& q_(k ell) e^(i theta(k - ell))z^(k)z^(ell) =& q_(k ell) e^(i theta) z^(k) overline(z)^(ell) & quad & "for all" theta \
      =>&& q_(k ell) =& 0 quad   "for" k - ell !=  1 \

    $
    Hence,
    $
      T_(m)phi(z) =& sum_(0 <= 2ell+1 <= m) q_((ell+1) ell) z^(ell + 1) overline(z)^(ell) \
      =& z sum_(0 <= ell +1/2 <= m/2) q_((ell+1) ell) abs(z)^(2 ell) \
    $
    Let $phi_ell = q_((ell + 1)ell)$, and rewrite the index, we have 
    $
      T_(m)phi(z) =& z sum_(0 <= k < m/2) phi_k abs(z)^(2 k) \ 
    $  
]


#problem[
  Consider the second-order ODE with parameters ${lambda_1, lambda_2} in RR^2$,
  $
  dot.double(x) + (lambda_2 + x) dot(x) + lambda_1 + x^2 = 0.
  $

  + Determine all equilibria and their stability.
  + Sketch a bifurcation diagram in the $(lambda_1, lambda_2)$-parameter-plane and describe all bifurcations that you encounter.
]
#answer[
  
]


#problem[
  Find $tilde(T)_3 g$, where $g$ is the $("ad" A^T)$-normal-form with
  $
  A = mat(0, 1; 0, 0).
  $
]
#answer[
  
]


#problem[
  Consider the universal unfolding of the Takens-Bogdanov truncated normal form discussed in the lecture
  $
  dot(y)_1 =& y_2, \
  dot(y)_2 =& alpha_1 + alpha_2 y_2 + y_1^2 + y_1 y_2.
  $

  + Consider the scaling with a parameter $sigma > 0$,
    $
    tilde(y)_1 = sigma^(-2) y_1, quad tilde(y)_2 = sigma^(-3) y_2, quad tilde(alpha)_1 = sigma^(-4) alpha_1, quad tilde(alpha)_2 = sigma^(-2) alpha_2, quad tilde(t) = sigma t,
    $
    and then omit the tilde. Show that, as $sigma arrow.br 0$, the unfolding is approximated by the following ODEs:
    $
    dot(y)_1 =& y_2, \
    dot(y)_2 =& alpha_1 + y_1^2.
    $

  + Sketch the phase portrait of the ODEs above. Hint: Consider the Hamiltonian
    $
    H(y_1, y_2) := 1/2 y_2^2 - alpha y_1 - 1/3 y_1^3.
    $
]
#answer[
  
]

