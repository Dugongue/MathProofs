# One count on three smooth quadrics over a finite field

Over any finite field $k=\mathbb F_q$, the number of solutions of a system of affine polynomial equations can be recovered from **one count of all largest common projective linear spaces on three smooth split quadrics**. The construction and recovery have polynomial size. The largest planes have dimension $D-1$ in $\mathbb P^{2D-1}$. Their common ambient intersection is geometrically integral, normal, and smooth outside a subset of any prescribed fixed lower bound on codimension.

Even the simultaneous equivalence class of every ordered pair of linear combinations of the three forms can be made to depend only on the size parameters. Thus observing all those pairs separately misses the count in question.

We use the matrix construction and geometric estimates of [Three quadrics](ThreeQuadrics.md) with the modification of [Pairwise pencils](PairwisePencils.md). The key issue for counting is that all invariant subspaces, including ones of undesired dimensions, enter the answer. Two elementary dimension choices remove this issue without any condition on the planes counted.

## 1. Passing to projective quadrics

Introduce variables for intermediate products to make the equations quadratic with unique extensions of solutions. If $m$ variables now occur, let $t=m+2$. Homogenize to degree two using $Z$, and add $t$ new variables $w_i$ with the equations $Zw_i=0$. Write $X$ for the resulting projective scheme. The number of solutions of the homogeneous equations including the origin is $(q-1)|X(k)|+1$. At $Z\ne0$ these solutions are counted by $(q-1)C$ where $C$ is the desired original count. At $Z=0$ all $w_i$ are free. Thus the least nonnegative residue of $(q-1)|X(k)|+1$ modulo $q^t$ is $(q-1)C$, since $C\le q^m$.

## 2. Recording a rank vector by one dimension

Use the degree zero, one and two pieces $A_i$ of the homogeneous coordinate algebra given by these equations. Set $n_i=\dim A_i$ and $b=1+\max n_i$. All three pieces are nonzero since the $w_i$ supply projective points at infinity.

Replace $A_i$ by a direct sum of $b^i$ copies and put all these blocks together in $M$. On each block include all scalar matrix units between its copies, extended by zero elsewhere, as endomorphisms of $M$. Include also each multiplication by a coordinate from the first copy of $A_i$ to the first copy of $A_{i+1}$, zero on the other summands. Simultaneous invariant subspaces are precisely sums of $b^i$ copies of $U_i\subseteq A_i$ with the multiplication maps taking $U_i$ into $U_{i+1}$. The diagonal units split the subspace and the other units identify all copies.

Thus the coefficient at dimension
$$
                       d=\sum_{i=0}^2 b^i(n_i-1)
$$
in the distribution of invariant subspaces is $|X(k)|$. Indeed the digits force each quotient $A_i/U_i$ to have dimension one. Such choices are exactly the evaluation quotients of projective points, as proved in Section 1 of [Three quadrics](ThreeQuadrics.md). Concretely, after choosing a nonzero coordinate in the first quotient, all coordinate ratios are fixed and all quadratic monomials in the second quotient are the products of these ratios times the square of that coordinate.

## 3. Recording all dimensions by one total

Let $h=\dim M$ and let $a_i$ count simultaneous invariant subspaces of dimension $i$. Enlarge to
$$
                            M\oplus M^r
$$
with $r=4(h+2)^2$. Include both summand projections, the old operators acting on $M$ only, and the $r$ individual projection maps from $M^r$ to $M$ regarded as endomorphisms with zero elsewhere. An invariant subspace is precisely $U\oplus V$ with $U$ an old invariant space and $V$ any subspace of $U^r$. The total count is
$$
            \sum_{i=0}^h a_i S(ri),\qquad
            S(j)=\sum_{a=0}^j\begin{bmatrix}j\\a\end{bmatrix}_q .
$$
This total recovers every $a_i$. To check this explicitly, one has
$$
 q^{\lfloor j^2/4\rfloor}\le S(j)\le
              4(j+1) q^{\lfloor j^2/4\rfloor}
$$
by the product formula for the Gaussian coefficients. The constant four follows from $\prod_{i\ge1}(1-2^{-i})\ge1/4$. Since $r$ is even,
$$
       S(ri)/S(r(i-1))\ge q^{r^2/4}/(4(rh+1))>q^{h^2+2}
$$
for $1\le i\le h$. Each $a_i$ is at most $q^{h^2}$ by counting spanning matrices. Hence the weighted contribution of all earlier indices divided by the current weight is less than one. Descending integer division and subtraction recover $a_d$ in particular.

## 4. The three forms

Apply the paired operator construction of [Pairwise pencils](PairwisePencils.md) to the enlarged list. In its notation take the three forms
$$
 \lambda(z),\quad\lambda((1+S)z),\quad\lambda((1+T)z).
$$
All three are smooth split quadrics. The proof there and the splitting argument in [Three quadrics](ThreeQuadrics.md) identify their largest common planes with **all** simultaneous invariant subspaces of the enlarged list, with no additional choices. Thus the one count is exactly the integer of Section 3. The rank estimate for the common intersection uses the dimension of the enlarged representation as the lower bound on the rank of every nonzero matrix combination. If needed one may increase $r$ to any larger even integer to meet the specified fixed codimension bound.

To compare inputs with different list lengths, insert zero operators. A common representation dimension can also be achieved by adjoining a spare summand with its own projector and zero actions elsewhere. This multiplies the count by the known number of subspaces of the spare summand, which can simply be divided out. Thus the simultaneous equivalence of each fixed pair of linear combinations across inputs of matching sizes applies without restricting the counting reduction.

All spaces and lists have polynomial dimensions and lengths because only three graded pieces occur in Section 2. The Gaussian sums use polynomially many terms and polynomial bit lengths, since the number of subspaces in dimension $j$ is at most $(j+1)q^{j^2}$. This proves the result. $\square$
