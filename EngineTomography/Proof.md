# The obstruction, sharp counts and computation

## Differences and stability

Write $\mathcal H$ for the real vector space of symmetric or complex Hermitian $n$ by $n$ matrices, of dimension $N=n(n+1)/2$ or $n^2$. A state here means a positive semidefinite matrix of rank at most $k$, with either arbitrary trace or trace fixed to one. Each observation is a real scalar $z^*Xz$ with a fixed vector $z$. These are scalar intensity or expectation readings, and no sum constraint is imposed on the measurement matrices. For related rank-constrained state determination see [Heinosaari, Mazzarella and Wolf](https://arxiv.org/abs/1109.5478) and [Carmeli, Heinosaari, Schultz and Toigo](https://arxiv.org/abs/1308.5502).

For any retained set $S$ let $L_S$ be its real linear measurement map. Append the trace row when the trace is fixed. An ambiguity exists exactly when the resulting kernel contains a nonzero $H$ with
$$
n_+(H)\le k,\qquad n_-(H)\le k,
\tag{1}
$$
where $n_+$ and $n_-$ count strictly positive and strictly negative eigenvalues with multiplicity. Indeed a difference of two allowed matrices has this property by restricting its quadratic form to each of their kernels. Conversely the spectral positive and negative parts give such a difference. In the trace-constrained case they have identical positive trace and division by it normalizes both.

With $a$ arbitrary corruptions and $b$ marked erasures set $d=2a+b$. Unique determination requires injectivity after every deletion of up to $d$ rows. If two lists differ in at most $d$ positions, erase up to $b$ differences and partition the rest between two corruption sets. The converse follows by taking the union of erased and altered positions. These deletions never apply to the trace constraint. The same test guarantees a uniform positive gain on state differences. Indeed the unit Frobenius sphere intersected with (1) and the optional traceless subspace is compact by eigenvalue continuity, and there are only finitely many retained sets. Minimizing the size of the retained output gives a positive constant whenever the test passes. In particular two fits within Euclidean tolerance $\varepsilon$ on their respective clean positions differ by at most $2\varepsilon$ divided by that gain.

## Sharp counts when $n\le2k+1$

Let $\tau=1$ for fixed trace and zero otherwise. Write
$$
h=N-\tau-\mathbf1_{k\le n-2}.
$$
We claim that the minimum number of scalar intensity readings with these faults is $h+d$.

First a kernel of dimension at least two always contains an obstruction in this range. Its unit sphere is connected. If there is no obstruction the sphere is covered by the relatively open sets where $n_+>k$ or $n_->k$, disjoint since $n\le2k+1$. Both are nonempty by negation, a contradiction. If $k\ge n-1$ even a one-dimensional kernel fails. For $k=n$ this is immediate. For $k=n-1$ the only exceptions to (1) are definite, impossible in a measurement kernel containing a trace condition or any nonzero intensity row as a constraint. With no constraints the whole space contains obstructions. Counting dimensions after the deletions proves the lower bound.

For $k\le n-2$ use $H_0=\operatorname{diag}(1,\ldots,1,-(n-1))$. It is traceless, and no nonzero multiple satisfies (1). We can realize the full hyperplane $H_0^\perp$ as the linear span of the intensity functionals with $z=(u,1)$ and $\|u\|^2=n-1$. Indeed if a Hermitian matrix has quadratic form zero there, evaluate at $u,-u$ to eliminate its last cross block. The upper left quadratic form must then be constant on the sphere, making the block scalar by polarization. The final diagonal entry is forced, giving exactly the line $\mathbb R H_0$ by duality. For $k\ge n-1$ take all intensity rows, which span the full dual space by polarization. In either construction quotient by the trace row when present. This gives a spanning family in a space of dimension $h$.

## Every set of $h$ survivors works

We construct $h+d$ integer or Gaussian integer vectors whose intensity rows, modulo the optional trace, have every $h$ members independent in the chosen space.

For the restricted family use real coordinates on the first $n-1$ entries, splitting complex numbers into pairs as necessary. Let $e=(1,\ldots,1)$ in field coordinates. For any real parameter vector $v$ in this coordinate space put
$$
A=\|v\|^2,\qquad z(v)=(Ae-2\langle v,e\rangle_{\mathbb R}v,A).
$$
When $A\ne0$ this is a scalar multiple of an allowed vector, obtained by reflecting $e$ across a real hyperplane. Every allowed $u\ne e$ occurs by taking $v=e-u$ and $e$ occurs by a perpendicular nonzero vector since $n\ge3$. Thus these rows span, and they are polynomial of degree at most four in real coordinates. In the unrestricted case use $z(v)=v$ with all entries free.

After $i$ choices let $j=\min(i,h-1)$. For each $j$-subset of old rows avoid its span modulo trace. Each is proper by the induction hypothesis. Some functional vanishes on this span and is nonzero on at least one parametrized row. Its value as a polynomial in $v$ has degree at most four. The product of one such polynomial per subset is nonzero of degree at most $D=4\binom ij$. By successive univariate interpolation it cannot vanish on the whole integer grid $\{0,\ldots,D\}$ in each coordinate. The origin always gives a zero row, so the search can omit it. The code checks avoidance directly against kernel bases. Each choice preserves independence up to size $h$. Consequently every $h$ survivors leave kernel zero or the prescribed line, proving the sharp count.

## Exact finite-menu pricing without a dimension restriction

Compute a rational basis of each retained kernel. Besides the connectedness shortcut, if the dimension exceeds that of Hermitian matrices of size $n-k$, some nonzero kernel member has bottom right block of that size zero. Both its positive and negative subspaces must avoid this coordinate subspace, giving (1).

For a basis $B_1,\ldots,B_s$ the remaining decision uses $s$ charts, each setting all earlier coefficients to zero and the next one to one. Every nonzero direction occurs since the obstruction condition is unchanged by multiplication by a nonzero real number. Compute the real coefficients of $\det(tI-H)$ as integer polynomials in the free parameters by determinant expansion. Positive integer content can be discarded separately in each coefficient because only signs matter.

For a real-rooted polynomial the number of positive roots with multiplicity equals the number of sign changes of the nonzero coefficients. Indeed Descartes' rule bounds it above by these changes and bounds the number of negative roots by changes for $t\mapsto-t$. Between two consecutive nonzero coefficients with degree gap $j$ the total contribution is at most $j$, so the two bounds sum to at most the degree minus the zero multiplicity. All roots are real here and equality follows. Thus the [real sign chart algorithm](../RealObservationCharts/RealCharts.md) tests (1) by enumerating all realizable coefficient signs. Denominators in the linear constraints and kernel bases were cleared first. This avoids a search limited to rational obstruction matrices.

Finally, failure after allowed deletions is downward closed as a property of the purchased set. Enumerate maximal failing sets $B$ in decreasing size order. A purchase succeeds exactly if it meets each complement of a $B$. Build an Engine profile with one clear world having all tests false, and a rejecting world for each $B$, where a test is true precisely outside $B$. The all-false path of a correct decision tree must pay for a successful purchase. Conversely one can ask a successful set sequentially, terminating at the first true outcome. Thus the worst path optimum equals the minimum fixed purchase price. This reduction prices the measurement menu. Its decision tree is internal to the optimizer.

