# Exponential quadratic-deviation sums at near-Boolean length

Fix $n\ge4$ over an algebraically closed field $K$ of any characteristic. In $P_n^{\otimes k}$ keep all row factors distinct. Write $m=n-1$, $C=2^m$ and $d=n-3$. For an evaluation algebra $A$ with evaluator $\phi$, let $q_\phi(g)$ be the rank of $(a,b)\mapsto\phi(gab)$. Given row contractions $v_i$, a quadratic deviation is $g_i=v_i^2-u_i$ with $u_i$ the evaluation of a covector in the same row chart. The weighted sum is $\sum_H q_\phi(\prod_{i\in H}g_i)$, including the empty product.

**Theorem.** There are constants $0<a<1<b$ depending only on $n$ and, for all sufficiently large $k$, inclusion-minimal punctual standard-graded Gorenstein apolar schemes of length

$$
C^k\le r_k\le C^k(1+a^k)
$$

for which this weighted sum is at least $b^k r_k$ for every choice of $d$ row contractions per copy. The covectors in a selected row may be any covectors independent of their anchor, and the linear corrections may be arbitrary covectors of that row. The bound holds in every compatible unit chart and for every evaluating functional. Giving up contractions in $o(k)$ copies still leaves an exponential bound. These schemes have a row-coordinate substitution yielding an invariant scheme of length exactly $C^k$.

## A quadratic complete intersection with no square-zero linear form

In $m$ variables $z_i$, with cyclic indices, use the quadrics $z_i^2+\lambda z_{i+1}z_{i+2}$. Choose $\lambda\ne0$ such that $(-\lambda)^m\ne1$ and $\lambda^m\ne 2^m$. A nonzero common zero would have every coordinate nonzero by propagation of the equations. Multiplying all the equations then gives $(-\lambda)^m=1$. The quadrics form a homogeneous system of parameters in the polynomial ring and hence a regular sequence. The quotient $Q$ is a graded Artinian Gorenstein complete intersection with Hilbert series $(1+t)^m$, length $C$, and top degree $m$. The Hilbert series follows successively from the multiplication exact sequences for the quadrics. [Eisenbud, Homological Algebra on a Complete Intersection](https://ssather.people.clemson.edu/fa11/790-3/eisenbud.pdf)

If $(\sum_i w_i z_i)^2$ belongs to the span of the quadrics, comparing square coefficients and then the distinct mixed coefficients gives $2w_{i+1}w_{i+2}=\lambda w_i^2$ for every $i$. In characteristic two this forces all $w_i=0$. In the other characteristics, a nonzero coefficient forces all coefficients nonzero, and multiplying the equalities gives the excluded equality $\lambda^m=2^m$. Thus every nonzero linear form in $Q$ has nonzero square.

Each row of the auxiliary copy will use $1,z_1,\ldots,z_m$ as the images of its covectors. Let $f,e,u$ denote the images of the selected covector, chart anchor and correction before division by the anchor. They are affine linear, $e$ is a unit, and $f$ and $e$ are linearly independent. Put $c=f(0)/e(0)$. Write

$$
f^2-eu=(f-ce)^2-e\bigl(u-2cf+c^2e\bigr).
$$

If the affine linear expression in parentheses has nonzero constant or linear term, so does the numerator on the left. Otherwise the numerator is the square of the nonzero linear form $f-ce$. In either case the ratio $g=(f^2-eu)/e^2$ has a nonzero initial form of degree at most two. Since $m\ge3$, the perfect top pairing gives some homogeneous positive-degree $h$ for which $gh$ is a nonzero top-degree element. The elements $g$ and $gh$ are independent by degree. Thus $q_{\tau_Q}(g)=\dim(gQ)\ge2$, where $\tau_Q$ reads the top degree.

## Construction and length

The Boolean algebra $B$ has one square-zero variable per non-anchor label in each copy, with every row of a copy using its same label variables. Its top-coefficient functional $\tau_B$ evaluates $P_n^{\otimes k}$ in the anchor chart. Choose a real constant

$$
0<\delta<\frac{\log((C+2d)/C)}{\log((C+2d)/n)}.
$$

Use $s=\lfloor\delta k\rfloor$ copies with smaller auxiliary factors and one marker copy, leaving $j=k-s-1$ copies. The auxiliary algebra $G$ is the tensor product of the following algebras.

- In the $j$ remaining copies use $Q$ with the row images specified above.
- In each copy with a smaller factor use $U=K[t]/(t^{m+1})$ with every non-anchor row coordinate mapped to $t$.
- In the marker copy use another $U$. Map every non-anchor coordinate of one reserved row to $t$ and those of all other rows to zero.

All anchors map to $1$. Let $R$ be the polynomial ring on non-anchor row coordinates in the canonical chart, with maps $\pi_B:R\to B$ and $\pi_G:R\to G$ as prescribed. Both maps are surjective. Write $F=\tau_B\pi_B+\tau_G\pi_G$, using top-degree functionals, and take $A=R/\operatorname{rad}H_F$ for $H_F(p,q)=F(pq)$.

Each visible row word uses at most one non-anchor factor from the reserved row of the marker copy. Its contribution to $\tau_G$ is zero because the marker top functional needs $t^m$. Therefore $F$ evaluates the permanent. The functional has only total degree $mk$, so $A$ is standard graded, finite, local, and Gorenstein by nondegeneracy of its pairing. Its top-degree line is spanned by any genuine permutation product. Every nonzero ideal meets that line, so no proper quotient remains apolar. Every evaluating functional must have nonzero value on this socle. This also holds in a changed unit chart, since dividing that genuine product by the row anchors multiplies a socle element by a nonzero scalar. Hence every such evaluator gives the same ranks $q_\phi(g)=\dim gA$.

Rank subadditivity gives $\dim A\le C^k+C^j n^{s+1}$. For the lower bound restrict $F$ to the polynomial subalgebra with one representative coordinate per label in every copy, choosing all marker-copy coordinates in an unreserved row. Its projection onto $B$ is surjective, and its auxiliary contribution to $F$ vanishes because its marker image is constant. Its associative pairing already has rank $C^k$. This also gives a direct invariant repair. Use these representative coordinates in every row of their own copy and quotient by the resulting functional's radical.

## Uniform exponential lower bound

From the marker copy take $p=x_{r,h}-x_{r',h}$ with $r$ reserved and $r'$ unreserved. Then $\pi_B(p)=0$ and $\pi_G(p)=t$ in the marker factor. For any multiplier $w$ on $A$, the pairing with multiplier $pw$ factors through the pairing with multiplier $w$. Computing the former through $F$ and using surjectivity onto $G$ gives

$$
q_\phi(w)=q_F(w)\ \ge\ q_F(pw)=q_{\tau_G}\bigl(t\pi_G(w)\bigr).
$$

In this expression $\pi_G(w)$ is computed using the same polynomial or localized expression for $w$ as in $A$. The identity follows directly on $R$, localized at elements with nonzero constant term if needed for the chosen charts. All those denominators have unit images, and the localized maps still surject onto $A$ and $G$.

Sum the inequality over all subsets that choose either no deviation or exactly one of the $d$ deviations in each $Q$ copy, and none in the other copies. The pairing on $G$ is the tensor product of the single-copy pairings. Each $Q$ copy contributes at least $C+2d$, the $s$ smaller factors contribute $n^s$, and the rank of multiplication by $t$ in the marker is $n-1$. Consequently

$$
\sum_H q_\phi\left(\prod_{i\in H}g_i\right)\ge (n-1)n^s(C+2d)^j.
$$

By the choice of $\delta$, the right hand side divided by $C^k$ has exponential growth. Meanwhile $C^j n^{s+1}/C^k=(n/C)^{s+1}\le ((n/C)^\delta)^k$. This proves the claims about $a,b$. Omitting $o(k)$ copies changes only a subexponential factor. $\square$

## Determinants with a unit entry

For $n\ge6$ the same construction obstructs a determinant version. In place of each quadratic deviation, allow the determinant of a $2\times2$ matrix of row covector evaluations, with a unit off-diagonal pivot, both diagonal entries having nonzero coefficient on the selected covector, and the pivot having zero coefficient there.

For this statement choose $Q$ to be a quadratic complete intersection whose degree-two relation space contains no product of two nonzero linear forms. Such complete intersections exist for $m\ge5$. Indeed the locus of products in the projective space of quadrics has dimension at most $2m-2$. Set $N=\binom{m+1}{2}$. For each point of that locus the $m$-dimensional subspaces containing it have codimension $N-m$ in the Grassmannian. Since $2m-2<N-m$, a general $m$-dimensional subspace avoids the product locus. The basepoint-free open is also nonempty, as witnessed by the coordinate squares. The two nonempty opens meet by irreducibility of the Grassmannian. The resulting complete intersection has the same Hilbert series and perfect pairing.

For the determinant with affine linear numerator entries, subtract scalar multiples of the pivot row and column to clear the constant terms of both diagonals. These new diagonals are nonzero linear forms because their selected coefficients are untouched. The determinant is their product minus the unit pivot times the opposite entry. If the opposite entry is nonzero, the determinant has a nonzero constant or linear term. If that entry vanishes, the determinant equals a nonzero product of linear forms. Division by the square of the chart anchor preserves its nonzero initial degree, which is at most two. The same rank lower bound $2$ per deviation and the same growth proof follow.

The determinant image criterion without a unit pivot can also be large on arbitrary input schemes. On the generic reduced basis in [Reduced examples](ReducedApolarBases.md), each row determinant numerator is a nonzero quadric. Indeed, the product of the two diagonal entries has nonzero coefficient on the square of the selected label, and the upper-right entry has zero coefficient on that label. With $R=n^{nk}$ and $M=\binom{n+1}{2}$, every such determinant vanishes at at most $M-1$ points. At least $R-d'(M-1)$ points have all $d'$ selected matrices invertible. Each contributes rank $2^{d'}$ to the image of their Kronecker product, so its image dimension is at least $2^{d'}[R-d'(M-1)]$.

## Companion results

- Tensoring a fixed punctual scheme gives an exactly computable minimum. For $n=4$ the length is $14^k$ and the optimized sum is $16^k$. [Exact minimum](PunctualQuadraticCounterexample.md)
- For coordinate contractions and $n\ge7$, a second near-Boolean family improves the exponential base of the ratio to $n/4$. On general reduced schemes the sum can approach the trivial upper bound of $2^d r$ for $d$ chosen contractions. [Near-Boolean coordinate example](RepeatedRowComponents.md) · [Reduced examples](ReducedApolarBases.md)
- A row-determinant criterion uses the image dimension of a Kronecker product of row matrices, including when they have no unit pivot. It gives no-cost repair on a family where every ordinary quadratic sum is exponential relative to length. This already happens on an explicit reduced twelve-point scheme for $P_4$ in characteristic zero. [Row-determinant criterion](RowDeterminantContractions.md) · [Twelve-point example](TwelvePointPermanent4.md)
- Adjoining independent quadratic roots and preserving the squarefree moments gives an evaluation algebra whose pairing rank is exactly the deviation sum. The generated coordinate subalgebra can have smaller length. [Quadratic lift](QuadraticLifts.md)
- One-copy algebras of minimal embedding dimension with $\mathfrak m^n=0$ in the anchor chart give the Boolean evaluation after the radical quotient. For their tensor products, $o(k)$ exceptional factors suffice for the desired upper bound. [Minimal embedding dimension](MinimalEmbeddingRepair.md)

Another sufficient condition allows the deviations to lie in different ideals. Suppose ideals $J_\alpha$ satisfy $J_\alpha J_\beta=0$ for $\alpha\ne\beta$, and each deviation $g_i$ is a sum of elements of those $J_\alpha$ with $i\in S_\alpha$. In a nonempty product over indices $H$, only terms all from one ideal can survive, and this requires $H\subseteq S_\alpha$. A multiplier in $J_\alpha$ has pairing rank at most $\dim J_\alpha$. Thus rank subadditivity gives the estimate $r+\sum_\alpha(2^{|S_\alpha|}-1)\dim J_\alpha$. If $\max_\alpha |S_\alpha|=o(k)$ and $\sum_\alpha\dim J_\alpha\le r\exp(o(k))$, this gives subexponential repair even if the union of the $S_\alpha$ has linear size.

Lean checks the multiplier-rank monotonicity and both centering identities used above. The scheme constructions and rank estimates have mathematical proofs in the accompanying notes. [Lean proof](QuadraticIsolationProof.md)
