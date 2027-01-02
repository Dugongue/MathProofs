# Determinant rows over variable finite fields

Here $q$ is part of the input. Work over an explicitly represented field $F$ of size $q$. These are same-field polynomial many-one reductions. Let $G$ denote ordinary three-tensor comparison, $S$ the all-three special-linear test, $P$ the one product test $D_1D_2D_3=1$, and $B$ the two tests $D_1D_2D_3=D_1=1$. Here $D_i$ are the determinants of one common comparison in the convention $T'(g_1x,g_2y,g_3z)=T(x,y,z)$. As before $P_j$ tests the first $j$ determinants individually.

Use [the six-cycle construction](../TensorDeterminantsOnCubes/Cycles.md). For named spaces with any prescribed polynomial-magnitude integer weights it produces a cube with determinant vector

$$
         (t_i^N)_{i=1}^3\cdot W[D],\qquad t_1t_2t_3=1,
$$

where $W[D]_i=\prod_a D_a^{w_{ia}}$. Any named comparison lifts with $t_i=1$. Its side $N$ can be made a multiple of any given polynomial-size positive integer, at polynomial cost. Here size means numerical magnitude, not just bit length. We use matrix multiplication for composition of monomials.

## Short lists of one and two rows

For input matrices $W$ of one or two rows and three columns with polynomial-magnitude entries (for example unary), testing $W[D]=1$ on arbitrary three-tensors has the following reductions.

* The problem with one input row is equivalent to $P$.
* The problem with two input rows is equivalent to $B$.
* When the $r$ rows have full rank on the scalar directions, $r=1,2$, the problem restricted to those inputs is equivalent to $P_r$.

For the first statement put the requested monomial in the first output weight and put zero weights in the other two rows. Taking the product cancels all scalar noise. The converse uses the row $(1,1,1)$.

Write $n_i$ for the original positive side lengths and

$$
             C=\begin{pmatrix}n_1&0\\0&n_2\\-n_3&-n_3\end{pmatrix}.
$$

Multiplying the original maps by $(a,b,(ab)^{-1})$ changes the determinant vector by $C[(a,b)]$. Use rank over the rationals on $WC$. If this has full row rank, choose a nonsingular $r$-column minor $M$ and take $N$ a multiple of $|\det M|$. Compile the rows as the first $r$ weights. Any scalar errors in the tested positions lie in the image of $WC$, since the adjugate of $M$ realizes simultaneous powers of exponent $\det M$. Thus if the output passes, an actual scalar adjustment makes the original comparison pass. The converse sets the extra scalars to one. The coordinate rows give the reverse reductions. This argument uses no restriction on the divisibility of $q-1$.

For general two-row tests perform unimodular row operations to get rows $u,v$ with $uC=0$ when $\operatorname{rank}(WC)\le1$. This is possible by the extended Euclidean algorithm on a nonzero column, or trivially for rank zero. At rank one arrange $vC\ne0$. At rank zero the two rows both lie on the rational line spanned by $(l/n_i)_i$, where $l=\operatorname{lcm}(n_1,n_2,n_3)$. This is a primitive integer vector. Take the gcd of their two multipliers to replace both tests by one. Zero weights pose no exception.

At rank one, take $N$ a multiple of the absolute value of a nonzero entry of $vC$ and use the three weights $v,u-v,0$. The output product tests $u$ exactly. The first determinant tests $v$ up to an $N$-th power, which can be corrected using the selected original scalar without altering $u$. At full rank use the same weights with $u,v$ the original rows and $N$ divisible by the full minor. Any error in $v$ can then be corrected while holding $u$ fixed. A single product test reduces to $B$ by placing it solely in the second weight and choosing $t_i=1$ in the forward direction. This proves the upper bound in every case. The two defining rows of $B$ give the lower bound. These equivalences concern problems with the rows as input. They do not imply that every fixed row is complete for the entire variable-row problem.

## Arbitrary binary monomial conditions on one triple

Permit a polynomial list of equations

$$
                \prod_{i=1}^3 D_i^{c_{ji}}=\delta_j,\qquad
                \delta_j\in F^\times
$$

with signed binary exponents. This problem is equivalent to $S$ by one comparison. The distinction from the preceding row tests is that all three output determinants may now be used.

Introduce three independent named lines with unknown scalars $\lambda_i$. Encode precisely the displayed equations on the $\lambda_i$ by tensor products of lines and fixed linear arrows. A product arrow with identical coefficient one forces multiplication of scalars. A pairing into the based scalar line forces inversion. Repeated squaring and multiplication use polynomially many names. To force a product line to have scalar $\delta_j$, mark vector one at the source and $\delta_j$ at the target. Use the based line for the empty product. Thus these are actual tensor-system comparisons and auxiliary maps are forced by the $\lambda_i$.

Let $l=\operatorname{lcm}(n_1,n_2,n_3)$ and choose a unimodular matrix $U$ with $(1,1,1)U=(l/n_i)_i$. The latter vector is primitive. Successive two-coordinate Bézout steps taking each row vector to $(1,0,0)$ and composing the first transformation with the inverse of the second give entries polynomial in $l\le n_1n_2n_3$. Use weights $U$ on the original spaces, $-U$ on the three lines and zero elsewhere. Take $l\mid N$. Then output special-linear comparison says

$$
                   U[D/\lambda]\cdot t^N=1.
$$

If $D=\lambda$, choose $t=1$. Conversely let $s=U^{-1}[t]$ so that $\prod_i s_i^{l/n_i}=1$. Rescale the original three maps by $s_i^{N/n_i}$. Their product multiplier is one and their new determinant tuple is $D\cdot s^N=\lambda$. They solve every original equation simultaneously. The reverse reduction uses the three coordinate equations. The argument applies to one ordinary triple and the scalar auxiliary system just described, not to a list of arbitrarily many independently constrained high-dimensional roles.

## Marked permutations at the lower endpoint

There is a different reduction mechanism when the sign is that of the permutation on an explicit list of labels, including the marked permutation sign in the [lower catalogue](../TensorDeterminantIntervals/Lower.md). Suppose unsigned comparisons and specified partial label matches reduce to ordinary TI. Assume the label action respects composition and inversion. Test existence first, then fix images one at a time, keeping a positive extension. This finds one full induced permutation. On the source self-instance, at each point stabilizer level find the possible images of the next label and complete one permutation per image. These representatives generate the whole projected group by stripping. Either its generators include an odd permutation on the marked invariant set, giving both signs, or the initially found comparison has the only possible sign. For several marked sets take the linear span of generator sign vectors. This uses adaptive polynomially many ordinary comparisons. No underlying linear transporter need be found.

In the five cases of marked Cayley tables, graphs, codes, subspace lists and monomially moved slices, preserve a coordinate algebra with its idempotent labels and use marked idempotents to pin matches. A table is represented by bilinear multiplication of its coordinate basis elements together with the coordinate algebra forcing permutations. A graph uses the adjacency relation, a code a marked subspace, a list the direct sum of its members with the label module action and the sum of the inclusions into the ambient space. For monomial changes use a module with one-dimensional coordinate fibers and retain the tensor. Require marked color sets by their idempotent sums. These are bounded-order systems, hence ordinary TI by the same six-cycle construction without determinant tests. Ordinary TI adjoined as an independent conjunct gives the lower bound. This proves Turing equivalence to ordinary TI for those five joined problems. The test for monomial actions here concerns only the underlying permutation sign.
