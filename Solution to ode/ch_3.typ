#import "preamble.typ": *

#counter(heading).update(2)
=
//exercise 3.6
#(exercise-counter.update)((3,5))
#exercise[
  Consider the differential equation $dot(x) = A x$, where
  $
    A = mat(
      a, -b, 0, 0;
      b, a, 0, 0;
      0, 0, 2, -5;
      1, 0, 1, -2
    )
  $
  Find all real $(a,b)$ such that every solution is bounded on $[0,infinity)$.
]

//exercise 3.9
#(exercise-counter.update)((3,8))
#exercise[
  Suppose that $A$ is a continuous matrix and every solution of $dot(x) = A(t)x$ is bounded for $t >= 0$ and let $Phi(t)$ be a fundamental matrix solution. Prove that $Phi^(-1)(t)$ is bounded for $t >= 0$ if and only if the function $t arrow.bar integral_0^t "tr" A(s) dif s$ is bounded below. Hint: The inverse of a matrix is the adjugate of the matrix divided by its determinant.
]
#answer[
  Since every solution of $dot(x) = A(t)x$ is bounded for $t >= 0$, $Phi$ is bounded for $t >= 0$. Then $adj(Phi(t))$ is also bounded for $t >= 0$. By Liouville’s formula (theorem 3.2.3),
  $
    det Phi(t) = det Phi(0) exp(integral_(0)^(t) tr A(s) dif s) 
  $
  we have
  $
    abs(det Phi(t)) <= abs(det Phi(0))exp(integral_0^(t)tr A(s) dif s)  
  $
  Since $Phi(t)$ is a fundamental matrix, $det Phi(0) != 0$. Hence,
  $
    ln abs(det Phi(t))/abs(det Phi(0)) <=  integral_0^(t)tr A(s) dif s
  $<eq:3.9.1>
  
  - ($=>$):
    If $Phi^(-1)(t)$ is bounded for $t >= 0$. Since $Phi^(-1)(t) = (adj Phi(t))\/(det Phi(t))$ and $adj Phi(t)$ is bounded for $t >= 0$, we have $det Phi(t)$ is bounded for $t >= 0$. Therefore, the function $t arrow.bar integral_0^t "tr" A(s) dif s$ is bounded below by @eq:3.9.1.

  - ($arrow.l.double$):
    If the function $t arrow.bar integral_0^t "tr" A(s) dif s$ is bounded below. By @eq:3.9.1, $det Phi(t)$ is bounded for $t >= 0$. Since $Phi^(-1)(t) = (adj Phi(t))\/(det Phi(t))$ and $adj Phi(t)$ is bounded for $t >= 0$, we have $Phi^(-1)(t)$ is bounded for $t >= 0$.
]

//exercise 3.10
#(exercise-counter.update)((3,9))
#exercise[
  Suppose that $A$ is continuous, the linear system $dot(x) = A(t)x$ is defined on an open interval containing the origin whose right-hand end point is $omega <= infinity$, and the norm of every solution has a finite limit as $t arrow omega$. Show that there is a non-trivial solution converging to zero as $t arrow omega$ if and only if $integral_0^omega "tr" A(s) dif s = -infinity$. Hint: A matrix has a nontrivial kernel if and only if its determinant is zero.
]


//exercise 3.12
#(exercise-counter.update)((3,11))
#exercise[
  Assume $a(t)$ is a bounded continuous function on $[0,infinity)$ and $phi(t)$ is a nontrivial solution of
  $
    y'' + a(t)y = 0
  $<eq:3.12.1>
  satisfying $phi(t) arrow 0$ as $t arrow infinity$. Show that @eq:3.12.1 has a solution which is not bounded over $[0,infinity)$.
]