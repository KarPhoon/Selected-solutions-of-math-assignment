#import "preamble.typ": *

#counter(heading).update(5)

= Homework 6

#problem[
  Let $Phi$ be the flow of $f in C^1(RR^n)$, $psi in C^1(RR^n)$ be a diffeomorphism, and $psi^* f$ be the vector field of the conjugated flow $Phi_(psi)^t := psi compose Phi^t compose psi^(-1)$.

  + Show that $G := {psi in C^1(RR^n) : psi "is a diffeomorphism"}$ is a Lie group. Moreover, its Lie algebra is the vector space $cal(G) = C^1(RR^n)$.

  + Show that the map
    $
    (psi, Phi^t) in G times G |-> psi compose Phi^t compose psi^(-1) in G
    $
    is a linear group action of $G$ on $G$.

  + Prove $(Phi^t)^* f = f$ for $t in RR$.

  + Prove that for diffeomorphisms $psi_1$ and $psi_2$, we have $(psi_1 compose psi_2)^* f = psi_2^*(psi_1^* f)$. Conclude that the map $"Ad" : G times cal(G) -> cal(G)$ defined by
    $
    "Ad"(psi, f) = (psi^(-1))^* f
    $
    is a linear group action of $G$ on $cal(G)$.

  + (extra 1 point) Explain why the inverse in $psi^(-1)$ is necessary to prove the item (iv). For instance, does the map $(psi, f) in G times cal(G) |-> psi^* f in cal(G)$ define a linear group action?
]
#answer[
  +
    We first show that $G$ is a subgroup of $(C^(1)(RR), compose)$. For any $psi_1, psi_2 in G$,
    $
      (psi_1 compose psi_2^(-1)) compose (psi_2 compose psi_1^(-1)) = "id"
    $
    Thus $psi_1 compose psi_2^(-1) in G$. Hence, $G$ is a group under composition.

    Next, we show that $G$ is a manifold. (TODO. Notice that $G$ is infinite dimensional)

    Next show $G$ is connected. (TODO)

    Finally, we need to show that the group operation and inverse map are analytic in a neighborhood of the identity. (TODO)

  +
    Let $sigma$ be the map
    $
      sigma: G times G -> G, quad (psi, Phi^t) |-> psi compose Phi^t compose psi^(-1) 
    $
    FOr any $psi, psi_1, psi_2 in G$ and $Phi^t, Phi_1^t, Phi_2^t in G, x in RR$, we have
    $
      sigma_(psi_1 compose psi_2) Phi^(t) =& psi_1 compose psi_2 compose Phi^t compose (psi_1 compose psi_2)^(-1) \
      =& psi_1 compose psi_2 compose Phi^t compose psi_2^(-1) compose psi_1^(-1) \  
      =& psi_1 compose sigma_(psi_2) Phi^t compose psi_1^(-1) \
      =& sigma_(psi_1) sigma_(psi_2) Phi^t.
    $
    and
    $
      sigma_(psi)(Phi_1^(t) + x Phi_2^(t)) =&  psi compose (Phi_1^t + x Phi_2^t) compose psi^(-1) \
      =& psi compose (Phi_1^t compose psi^(-1) + x psi compose Phi_2^t compose psi^(-1)) \
      =& psi compose Phi_1^t compose psi^(-1) + x psi compose Phi_2^t compose psi^(-1) \
      =& sigma_(psi) Phi_1^t + x sigma_(psi) Phi_2^t.
    $
    Therefore,
    $
      (psi, Phi^t) in G times G |-> psi compose Phi^t compose psi^(-1) in G
    $
    is a linear group action.
]


#problem[
  Consider the Lie group $S L_2(RR) := {A in M_2(RR) : det(A) = 1}$.

  + Show that its Lie algebra is $s l_2(RR) := {B in M_2(RR) : tr(B) = 0}$.

  + Show that the matrix exponential, denoted by $exp$, maps $s l_2(RR)$ to $S L_2(RR)$.

  + (extra 1 point) Prove or disprove: $exp : s l_2(RR) -> S L_2(RR)$ is surjective.
]
#answer[
  +
    
  +
    $det(e^(B)) = e^(tr B) = e^(0)$ for any $B in s l_2(RR)$. Thus $e^(B)in S L_2(RR)$.
  
]


#problem[
  Consider $M := {A in M_3(RR) : A^T = -A}$. Show that for each $A in M$, the set ${e^(t A^T) : t in RR}$ is a subgroup of $S O(3, RR)$. Describe all such subgroups.
]
#answer[
  Let $E = {e^(t A^(T)) | t in RR}$ Since
  $
    (e^(t A^T))^T = e^(t A) = e^(-t A^T) = (e^(t A^T))^(-1)
  $
  and
  $
    det(e^(t A^T)) = e^(t tr(A^T)) #pin(2)=#pin(-2) e^(-t tr(A)) = 1
  $
  Thus $E subset S O (3,RR)$. 

  #highlight-eq-from((-2,2), (-2,2), pos: top, height: 1em)[since $A^(T) = - A$] 

  For any $e^(t A T),e^(s A^(T)) in E$
  $
    e^(t A^T) e^(-s A^T) = e^((t - s) A^T) in E
  $
  Thus $E <= S O (3, RR)$.

  For $A = O$, 
  $
    E = {e^(t O) | t in RR} = {I | t in RR} = {I} 
  $ 
  this is a subgroup of $S O(3, RR)$ means no rotation (or rotate $0, 2pi, -2pi, 4pi, -4pi,...$ arc around any axis).

]

#problem[
  Define the scalar product on $M_n(CC)$ by
  $
  chevron.l A, B chevron.r := tr(A B^*),
  $
  where $B^* = bar(B)^T$ is the conjugate transpose of $B$. Define the adjoint action on $M_n(CC)$,
  $
  ("ad" A) B := [A, B] = A B - B A.
  $

  + Show that $("ad" A)^* = "ad" A^*$, that is, for each $B, C in M_n(CC)$, we have
    $
      chevron.l "ad" A(B), C chevron.r = chevron.l A, "ad" A^*(C) chevron.r
    $

  + Calculate the kernel $cal(K)("ad" A^*)$ for
    $
    A = mat(0, 1; 0, 0), quad A = mat(lambda, 0; 0, mu).
    $
    Here $lambda$ and $mu$ are distinct nonzero complex numbers.

  + Prove that the map $C_A : G L_n(CC) -> M_n(CC)$, $C_A(B) := B^(-1) A B$, is analytic with linearization $D C_A(cal(I)) : M_n(CC) -> M_n(CC)$ given by
    $
    D C_A(cal(I)) C = "ad" A(C).
    $
]
#answer[
  +
    For any $B,C in M_n(CC)$, 
    $
      & chevron.l B, "ad" A(C) chevron.r \
      =& chevron.l B, A^*C - C A^* chevron.r \
      =& tr(B (A^*C - C A^*)^*) \
      =& tr(B (C^* A - A C^*)) \
      =& tr(B C^*A - B A C^*) \
      =& tr(B C^* A) - tr(B A C^*) \
      =& tr(A B C^*) - tr(B A C^*) \
      =& tr(A B C^* - B A C^*) \
      =& tr((A B - B A) C^*) \
      =& chevron.l A B - B A, C chevron.r \
      =& chevron.l "ad" A(B), C chevron.r
    $
  +
    - 
      For $A = mat(0, 1; 0, 0)$, $A^* = mat(0,0; 1,0)$. Suppose $B = mat(a,b; c,d) in cal(K)("ad" A^*)$, then  
      $
        & A^* B = B A^* \
        =>& mat(0,0; 1,0) mat(a,b; c,d) - mat(a,b; c,d) mat(0,0; 1,0) \
        =>& mat(0,0; a,b) = mat(b,0; d,0) \
        =>& b=0, quad a=d \
        =>& B = mat(a,0; c,a)
      $
      Thus $cal(K)("ad"A^*) subset.eq {mat(a,0; c,a) | a,c in CC}$. 

      Conversely, for amy $B in {mat(a,0; c,a) | a,c in CC}$,
      $
        ("ad" A^*) B = mat(0,0; 1,0) mat(a,0; c,a) - mat(a,0; c,a) mat(0,0; 1,0) = mat(0,0; a,0) - mat(0,0; a,0) = O
      $
      Therefore, $cal(K)("ad" A^*) = {mat(a,0; c,a) | a,c in CC}$. 

    -
      For $A = mat(lambda, 0; 0, mu)$, $lambda != mu$ and $lambda, mu in.not {0}$. Suppose $B = mat(a,b; c,d) in cal(K)("ad" A^*)$, then
      $
        & A^* B = B A^* \
        =>& mat(overline(lambda),0; 0,overline(mu)) mat(a,b; c,d) = mat(a,b; c,d) mat(overline(lambda),0; 0,overline(mu)) \
        =>& mat(a overline(lambda), b overline(lambda); c overline(mu) , d overline(mu) ) = mat(a overline(lambda), b overline(mu); c overline(lambda), d overline(mu)) \
        =>& b overline(lambda) = b overline(mu), quad c overline(mu) = c overline(lambda) \
        =>& b,c = 0 quad "since" lambda != mu \
        =>&B = mat(a,0; 0,d) \
      $
      Thus $cal(K)("ad" A^(*)) subset.eq {mat(a,0;0,d) | a,d in CC}$.

      Conversely, for any $B = mat(a,0; 0,d) in {mat(a,0;0,d) | a,d in CC}$,
      $
        ("ad" A^*) B = mat(overline(lambda),0; 0,overline(mu)) mat(a,0; 0,d) - mat(a,0; 0,d) mat(overline(lambda),0; 0,overline(mu)) = 0
      $
      Therefore, $cal(K)("ad" A^*) = {mat(a,0;0,d) | a,d in CC}$.

    +
      $
        C_(A)(B) = #pin(1)B^(-1)#pin(-1) #pin(2)A B #pin(-2)
      $
      Notice that $B^(-1) = 1/(det B) "adj"B$ is analytic since it is polynomial, and $A B$ is analytic since it is linear. Thus $C_(A)B$ is analytic. 

      Linearization of $D C_(A)(I)$ satisfies
      $
        C_(A)(I + t C) - C(I) - D C_(A)(I) t C = o(t C) = abs(t C)psi(t C)
      $
      where $psi(t C) -> 0$ as $t C -> 0$. Then 
      $
        & D C_(A)(I) t C + abs(t C)psi(t C) = C_(A)(I + t C) - C(I) \
        =>& lim_(t -> 0) D C_(A)(I) C + abs(C)psi(t C) = lim_(t -> 0) (C_(A)(I + t C) - C(I)) / t \
        =>& D C_(A)(I) C = lim_(t -> 0) (C_(A)(I + t C) - C(I)) / t \
      $
      Since
      $
        & C_(A)(I + t C) \
        =& #pin(3) (I + t C)^(-1)#pin(-3) A (I + t C) \
        #v(1em) \
        =& (I - t C + O(t^2)) A (I + t C) \
        =& (I - t C + O(t^2)) (A + t A C) \
        =& A + t A C - t C A + t^2 C A C + O(t^2)A + t O(t^2)A C \
        =& A + t (A C - C A) + O(t^2) \
        =& A + t(A C - C A) + O(t^2)
      $
      we have
      $
        D C_(A)(I) C =&  lim_(t -> 0) (C_(A)(I + t C) - C(I)) / t \
        =& lim_(t -> 0) (A + t(A C - C A) + O(t^2) - A) / t \
        =& A C - C A \
        =& "ad" A(C)
      $
      

      #highlight-eq-from((-3,3), (-3,3), height: 1.5em)[
        $= (I - (-t C)^(-1)) = I - t C + t^2 C^2 - dots.c = I - t C + O(t^2)$ 
      ]
  +
    
]

