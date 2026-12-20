# Square classes and local tests for split degenerations of cubics

We use the cubic and free-diagonal invariant of [the exact formula](CubicExact.md). Over an infinite field $k$ of characteristic zero, write $b_k(Q)$ for the same minimum with all entries of the diagonal corrections in $k$. A **split formal degeneration of length $r$** is a sum of $r$ simple tensors over $k((e))$ whose entries lie, after summation, in $k[[e]]$ and reduce to the specified tensor. In the symmetric version the summands are scalar multiples of pure cubes. Let $R_k^{\rm sp}$ denote minimum length in the ordinary version.

**Theorem.** For every $d\in\mathbb Q^\times$ there exists a rational symmetric six-by-six matrix $Q(d)$ such that over every characteristic-zero field $k$,
$$
 R_k^{\rm sp}(G_{Q(d)})=11+\mathbf 1_{d\notin k^{\times2}} .
$$
The same equality holds in the weighted symmetric version. For a block diagonal sum of $n$ such matrices the answer becomes
$$
 2+9n+\#\{j:d_j\notin k^{\times2}\}.
$$
Over $\mathbb R,\mathbb C$ and $\mathbb Q_p$ the lengths also equal the corresponding ordinary and weighted symmetric border ranks for the usual local topology.

For example, take $17,89,17\cdot89$. Over $\mathbb Q$ the split length is $32$. Over every completion of $\mathbb Q$ it is at most $31$. At the real place all are squares. At $2$ both primes are $1$ modulo $8$, at $17$ one has $89\equiv4$, and at $89$ one has $27^2\equiv17$. The odd nonsingular roots lift digit by digit. At $2$ a root with square correct modulo $2^j$, $j\ge3$, can be adjusted by $2^{j-1}$ to correct the next bit. At any remaining odd prime both numbers are units, so at least one of the two or their product is a square in the residue field and hence locally. No number on the list is a rational square.

This gives a failure of the local test for existence of a rational split formal degeneration of a specified length. Repeating the list $h$ times with one shared pair $z,w$ increases the shortfall to at least $h$. This statement concerns the field of definition of the individual summands of an arc. Membership of a rational array in the geometric secant variety is a different condition. In particular the example has complex border rank $29$ for one list. Taking only $d=-1$ and repeating gives real and complex border ranks differing by exactly the number of copies.

## Specialization and lifting

We first prove the exact formula $m+2+b_k(Q)$ for both split lengths. The common-subspace argument is the elementary split version of [Ganz, Theorem 2.3](https://hexagonmath.org/pdf/2612.02657v1#page=10). Write the retained contraction matrix in [the exact formula](CubicExact.md) as a power series matrix whose constant term is that pencil. For the approximant use a reference contraction $u_e$ reducing to $(\mathbf1,0,0)$ and avoiding the finitely many hyperplanes on which individual nonzero terms vanish. Indeed a translate of $e k^{m+2}$ is Zariski dense over $k((e))$. Normalize the top-left block at $u_e$ to the identity by left multiplication and eliminate the bottom-left row there. All row operations are regular because the leading minor is a unit.

Absorbing reference scalars, write the resulting blocks as $M=P D C$, $N=P D C'$, $r=p D C$, $v=p D C'$, where $D$ is diagonal linear in the contraction vector and $D(u_e)=I$. Thus $PC=I$ and $pC=0$. For length $m+j$ the kernel of $a\mapsto pD(a)(I-CP)$ has codimension at most $j$, since $I-CP$ has rank $j$. On the kernel $pD(a)=r(a)P$, yielding $r(a)M(b)=r(b)M(a)$ for two kernel vectors by commutation, and $v(a)=r(a)N(u_e)$. These identities survive reduction on a subspace of the same dimension. To see this, take a column basis of the kernel, choose a maximal minor of least valuation among nonzero minors of full column size, and normalize its selected rows to the identity. All entries then have nonnegative valuation by Cramer's rule.

After reduction, as in [the exact formula](CubicExact.md), $t=0$ and $s$ is determined by $y$. On the projected subspace the coordinate functions $y_i$ and $(Qy)_i$ are proportional wherever $y_i$ is a nonzero functional. Keeping those indices and deleting the others gives $b_k(Q)\le j-2$. Over the local fields in the theorem the argument instead uses a convergent sequence of approximants with reference contractions tending to the given one. Normalize the basis by a minor of largest absolute value and extract a convergent subsequence from the compact unit ball, fixing its selected rows and dimension along the subsequence. This proves all lower bounds.

For the upper bound first assume no deletions. After subtracting $m$ cubes $(x_i+D_{ii}z)^3$, the remainder is $3z q+3z^2 L+c z^3$ with $\operatorname{rank} q=b$. Diagonalize $q=\sum_{i=1}^b c_i l_i^2$ with $c_i\ne0$. There are $b+1$ weights $a_i$ and forms $v_i$ over $k$ satisfying
$$
 \sum a_i=1,\qquad \sum a_i v_i=0,\qquad \sum a_i v_i^2=q.
$$
Indeed in the quadratic space with Gram matrix $\operatorname{diag}(c_1,\ldots,c_b,1)$ reflect the last basis vector and $(l_1,\ldots,l_b,0)$ by the same reflection in a generic nonisotropic normal. The first image $t$ has no zero entry, by the reflection formula and infinitude of the field. For the second image $f$ set $v_i=f_i/t_i$, $a_i=t_i^2$ times the corresponding Gram diagonal. This includes $b=0$.

The expression
$$
 \delta^{-2}\sum a_i(z+\delta v_i+\delta^2 L)^3+(c-\delta^{-2})z^3
$$
has constant term the desired remainder. With deletions $J$, $S=[m]\setminus J$, put $W=Q_{JJ}+e^{-1}I$ and perturb the $SS$ block of $Q$ by $Q_{SJ}W^{-1}Q_{JS}$. The perturbed matrix reduces to $Q$ and after diagonal changes has block $W$ on $J$ and Schur complement $Q_{SS}-D$. This gives the desired rank over $k(e)$. Apply the construction over that field with $\delta=e^N$ for $N$ large enough to clear poles in the finitely many positive powers of $\delta$ in the expansion. The approximants are rational functions and specialize along any sufficiently small nonzero local parameter, proving the local upper bounds too.


## Construction of the six rows

Use the rational matrices
$$
 H=\operatorname{diag}(I_3,dI_3),\qquad
 J=\begin{pmatrix}0&dI_3\\ I_3&0\end{pmatrix},\qquad
 Q=R^\top HJ R,\qquad R^\top H R=H .
$$
Over an algebraic closure let $a^2=d$. The symmetric matrices $M_\pm=Q\pm aH$ have rank three since $J^2=dI$ and the two eigenspaces have dimension three. We choose a rational $R$ so that in $M_+=U C U^\top$, with $C$ nonsingular of size three and $U$ of full column rank, the following conditions hold.

* Every principal minor of orders one through three is nonzero.
* The six outer products $u_i^\top u_i$ of the rows of $U$ are linearly independent.

The second condition is independent of the chosen column basis. Both conditions are open, using the first three columns as basis whenever their principal minor is nonzero. To prove nonemptiness, scale the coordinates over the algebraic closure to turn $H$ into $I$. Then $M_+$ is a nonzero multiple of the orthogonal projection onto a nondegenerate three-plane in these coordinates. Every such plane occurs by matching orthonormal bases of the plane and its complement. Diagonal rescaling preserves both conditions. Use the plane with column basis $U$ having rows $(1,i,i^3)$ for $1\le i\le6$. Each triple has determinant a Vandermonde product times the sum of its nodes, hence is independent. Positivity over the reals gives the required principal minors of the projection. The six outer products correspond to evaluation of powers $0,1,2,3,4,6$. A nonzero degree-six polynomial vanishing at all six nodes has a nonzero degree-five coefficient, giving independence.

For rational descent, any required orthogonal transformation over the algebraic closure is a product of at most twelve reflections in nonisotropic vectors. Indeed to match two vectors of equal nonzero norm use their difference if nonisotropic, otherwise their sum and a sign correction by reflection in the target. Induct on the nondegenerate orthogonal complement. In a product of that fixed length each reflection is given by
$$
 v\longmapsto v-\frac{2 n^\top H v}{n^\top H n}n .
$$
All required nonvanishings hold for a nonempty open set of the normal vectors. Rational tuples are dense even for polynomials with algebraic coefficients, so a rational choice exists. One may try all lengths up to twelve, imposing the two conditions for a chosen square root. The degrees after clearing denominators are absolutely bounded, so a sufficiently large fixed integer grid suffices by univariate interpolation in succession.

## Exact value of the matrix invariant

We work first over the algebraic closure. Suppose a completion retaining $6-j$ rows has rank at most $3-j$. Compare it to the retained part of $M_+$ and let $q$ count unchanged diagonals. If $q\ge3$, the common nonsingular principal triple forces $j=0$, and its Schur complement determines the whole matrix. For $q<3$, eliminate that unchanged principal block. The difference of the residual blocks is an invertible diagonal of size $6-j-q$. Their ranks sum to at most $(3-q)+(3-j-q)$, forcing $q=0$.

Thus the altered matrix on retained rows $T$ is $U_T C U_T^\top+D$ with $D$ invertible diagonal. Nullity at least three forces
$$
 C^{-1}+\sum_{i\in T} D_{ii}^{-1}u_i^\top u_i=0 .
$$
Indeed any null vector $x$ gives $y=C U_T^\top x$ and $x=-D^{-1}U_T y$, identifying the two kernels. By independence the six coefficients, with missing ones set to zero, are uniquely determined. The second known completion $M_-$ gives six nonzero coefficients, so $j=0$ and the completion is $M_-$. This proves that cost below three is impossible and cost three occurs over $k$ exactly when $a\in k$. This argument uses the same two-completion geometry as [the fixed switch](CubicDiagonal.md), related to [Bekker and ten Berge on factor analysis](https://www.sciencedirect.com/science/article/pii/S0024379596003631).

For cost four over $\mathbb Q$, delete row six. On the first three indices let $P$ have the prescribed off-diagonal entries and indeterminate diagonal $(h_1,h_2,h_3)$. Let $v,w$ be the fixed columns to indices four and five. To obtain rank three it suffices that $P$ be invertible and $v^\top P^{-1}w=Q_{45}$, since the remaining two diagonal entries may then be filled by the Schur formula. After multiplication by $\det P$ the equation is affine in $h_1$. At the solution provided by $M_+$ the derivative before clearing is $-(P^{-1}v)_1(P^{-1}w)_1\ne0$, because each replacing triple of rows of $U$ is independent. Thus one can solve for $h_1$ rationally in $h_2,h_3$ and the resulting determinant is generically nonzero. Rational choices exist. This proves $b_k(Q)=3+\mathbf1_{d\notin k^{\times2}}$. Additivity of $b_k$ on block sums proves the theorem.

Finally, for any fixed finite list one may clear common denominators and use the private triangles of [the binary construction](CubicGap.md), whose elimination works over all these fields. Each triangle adds three coordinates and one unit to $b_k$ uniformly, so the discrepancies persist on symmetric binary tensors. For repeated fixed lists the expansion is linear. No polynomial size claim for binary conversion with arbitrary unbounded weights is needed.

