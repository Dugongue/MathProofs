# From self-adjoint tuples to ordinary smoothability

Let $M_1,\ldots,M_d$ be commuting operators self-adjoint for a fixed nondegenerate symmetric form on a space $W$, with $d\ge5$, and suppose all $M_i$ are nilpotent. A tuple is called principal if it is a limit of simultaneously diagonalizable tuples. We construct an ordinary finite local algebra with two implications.

* If the tuple is a limit of tuples diagonal in orthogonal bases for the fixed form, the algebra is smoothable.
* If the algebra is smoothable, the tuple is principal.

The two hypotheses on tuples suffice on [the family in this proof](Pencil.md). No ideal of the algebra is specified or constrained.

## A fixed auxiliary configuration

Take nodes $p$ in $\mathbb Q^d$ consisting of two disjoint translates of

$$
0,\quad u_i,\quad 2u_i,\quad u_i+u_j\ (i<j)
$$

where the $u_i$ are standard vectors. Use translations by the all-ones vector times 3 and 7. Each set interpolates polynomials of degree at most two by successive evaluation of constant, linear and square coefficients, then the mixed coefficients. No node is zero.

Choose nonzero rational weights $\lambda_p$ satisfying

$$
\sum_p\lambda_p=0,\qquad \sum_p\lambda_p p=0,\qquad
\sum_p\lambda_p pp^t=I_d.
$$

Indeed the moment map on either set alone is invertible, so no coordinate is forced to be zero. One can choose free coordinates successively, avoiding a value whenever a nonzero affine expression for a weight would become identically zero in the remaining variables. At most the number of nodes many values are forbidden at each step. This takes polynomial bit complexity by rational linear algebra with polynomially bounded free integers.

Use the diagonal space of functions on the nodes with form weighted by $\lambda_p$, operators of multiplication by $p_i$, and $h=1$. Add $W$ orthogonally with operators $M_i$ and zero component of $h$. This gives a commuting extension with $G=I$. Take $E$ and the induced $Q_i$ as in [Configurations](Configurations.md). They are rational for rational input forms and operators, via quotient bases and ordinary elimination.

The extension is saturated. Indeed a combination of $B_{ij}$ vanishing for a trace-free coefficient matrix means that the corresponding quadratic function of $p$ lies in the span of $h,e_i,f$ by the splitting. Its pairing with $h$ is the trace, so the $f$ coefficient vanishes. Interpolation then forces the homogeneous quadratic to vanish identically. This proves injectivity on traceless tensors. The forms $Q_i$ including $Q_0$ are independent. Otherwise some nontrivial combination of the $A_i$ would be scalar, giving a zero commutator with every $A_j$. In the saturated bivector model of [Recovery](Recovery.md) the corresponding rotation against any independent index vector acts nontrivially on traceless symmetric matrices. Indeed a skew matrix commuting with all traceless diagonal matrices is zero.

## Necessity

If the algebra is smoothable, the recovery theorem makes the full extension principal. Its restriction to $W$ is principal as well. In the first operator the eigenvalue zero belongs only to $W$ since all first node coordinates are positive. Take a small circle separating zero from these coordinates. The spectral projectors given by integrating the resolvent around the circle converge to the projector onto $W$ by continuity of inversion on the contour. They commute with all operators in each tuple. Their images have fixed dimension eventually, and projection onto $W$ identifies them with $W$ by isomorphisms approaching the limiting identification. The restrictions remain simultaneously diagonalizable because the projectors select common eigenvectors. Their limit is the desired tuple.

## Sufficiency

First let the added operators be diagonal in an orthogonal basis. The construction of the quotient space uses only the auxiliary $h,e_i$ and the fixed form, hence varies continuously in the added operators. Give $h$ a component $t$ on every added basis vector. Adjust the auxiliary weights on $d+1$ affinely independent nodes to keep $(h,h)=(h,D_i h)=0$ for all $i$. These adjustments tend to zero, by the invertible affine evaluation matrix. The Gram matrix tends to $I$, and every auxiliary weight stays nonzero for small $t$. The orthogonal quotient and its forms converge in local bases, for example by projecting fixed lifts along a continuously chosen hyperbolic pair and the $e_i$. Whenever the limiting forms are independent this persists nearby. The converse configuration argument therefore gives smoothable algebras tending to the desired one. For a limit of orthogonally diagonal tuples apply this first to sufficiently close tuples, where independence persists, then use closedness once more.

All dimensions are polynomial. If the node count is $a$ the output length is $a+\dim W$. The input to smoothability is just its multiplication table.