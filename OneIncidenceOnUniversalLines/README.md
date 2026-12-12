# One incidence condition on a universal family of lines

A single linear space of codimension two can impose an arithmetic height bound on every line of a smooth hypersurface that avoids it. The question is how often the line starts meeting that space after reduction. At a prime of contact we charge once, even if the reduced line is contained in the space.

We construct a family with an exact threshold. The parameter space is $\mathbf P^n$ and the Plücker polarization is $\mathcal O(2a)$. For a split determinant built from evaluations of binary forms, the first possible exponent giving a positive height bound is $a=n+1$. When $n$ divides $2a$, we also exhibit configurations attaining the limiting coefficient.

This is an informal proof. The upper height estimate and its effective consequences assume [OpenAI, *Vojta's conjecture and strong Bombieri–Lang*, Theorem A](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/paper.pdf) from the December 12 release, only on the projective line. The constructions and the examples bounding the coefficient from above are unconditional.

## Construction and statement

Fix $n\ge1$ and $a\ge2$. View $\mathbf P^n$ as the space of binary forms $P$ of degree $n$ up to scalar. By [David Ganz, Theorem 2.1](https://hexagonmath.org/2612.00619v1), there is a smooth hypersurface $X$ over $\mathbf Q$ whose full line scheme is this $\mathbf P^n$. Use the coordinates of that construction. A line $\ell_P$ has two blocks of coordinates

$$
[s\,v_a(P),t\,v_a(P),0],\qquad [s:t]\in\mathbf P^1,
$$

where $v_a$ lists all monomials of degree $a$ in the coefficients. Thus $\mathbf Q(\ell_P)=\mathbf Q(P)$, and with absolute logarithmic heights in the displayed coordinates,

$$
h_{\rm Pl}(\ell_P)=2a\,h(P).
$$

Indeed the nonzero Plücker coordinates are products of one monomial from each block, and the largest absolute value at each place is the $2a$-th power of the largest coefficient norm.

Take a list of $2a$ geometric marks $z$ on $\mathbf P^1$, split into two Galois-stable multisets of size $a$. Repetitions are allowed. For each half, multiply the linear forms $P\mapsto P(z)$, choosing affine representatives and $[1:0]$ at infinity. These products have rational coefficients. They are linear functionals on the respective Veronese blocks. Their simultaneous vanishing defines a linear space $L$ of codimension two. Restricted to a line, the two equations form a diagonal matrix in $s,t$. Its determinant is the product over the entire list. This is the scheme-theoretic Schubert condition $\ell_P\cap L\ne\varnothing$.

Write $D$ for the **reduced** set of marks and $q$ for its geometric cardinality. Fix a finite set $S$ of places of $\mathbf Q$ including infinity and all primes needed for good reduction of the data, distinct reductions of the geometric marks and unit normalizations of their equations. Enlarge $S$ freely. For a line disjoint from $L$ put $F=\mathbf Q(P)$ and

$$
d(F)=\frac{\log|\operatorname{Disc} F|}{[F : \mathbf Q]},\qquad
N(\ell_P)=\frac{1}{[F : \mathbf Q]}
\sum_{\substack{w\nmid S\\ \bar\ell_{P,w}\cap\bar L_w\ne\varnothing}}\log\#\kappa(w).
$$

The bars denote reduction, and intersection is geometric. At a good place this test means exactly that the primitive local reduction of $P$ vanishes at some reduced mark.

**Height theorem.** Suppose $q>2n$. For $r\ge1$ and rational $0<\epsilon<q-2n$ one can compute $C$ such that every disjoint line with $[F : \mathbf Q]\le r$ satisfies

$$
\frac{q-2n-\epsilon}{2an}\,h_{\rm Pl}(\ell_P)
\ \le\ d(F)+N(\ell_P)+C. \tag{1}
$$

There is no further exceptional set. A bound for the right side therefore gives effective enumeration by Northcott's theorem, for example by bounding the minimal polynomials of normalized coordinate ratios. No claim about running time is needed.

## Proof by passing to roots

On $\mathbf P^1$, Theorem A with reduced boundary $D$, auxiliary bundle $\mathcal O(1)$ and degree bound $nr$ gives

$$
(q-2-\epsilon)h(\alpha)
 \le d(E)+N_{S,E}^{(1)}(D,\alpha)+C_0. \tag{2}
$$

Here $\alpha$ is outside $D$, $E$ is any field of degree at most $nr$ containing $\alpha$, and the count is normalized as for $N$, testing reduction into $D$. The boundary is smooth over the algebraic closure, and the log canonical bundle has degree $q-2$. Use monomial height presentations. The computed exceptional set on the projective line is finite. Increase $C_0$ by an effective root height bound for its defining equations. The theorem initially uses $\mathbf Q(\alpha)$. On extension to $E$, the decrease in the truncated count is at most the increase in the logarithmic root discriminant. Indeed at each place of contact the loss has local weight $e-1$ for ramification index $e$, and the relative different exponent is at least $e-1$. This is the argument of Corollary 1.1 of the same manuscript and works for any reduced set of marks.

Take an irreducible binary factor $H$ of $P$ over $F$, of degree $k$, and let $E=F(\alpha)$ for a geometric root of $H$. Then $[E : F]=k$. At every counted place of $E$ the reduction below it has the incidence in (1). The local degree formula gives $N_{S,E}^{(1)}(D,\alpha)\le N(\ell_P)$. We use two uniform estimates

$$
k h(\alpha)=h(H)+O_n(1),\qquad
k\big(d(E)-d(F)\big)\le (2k-2)h(H)+O_n(1). \tag{3}
$$

For the first, factor into linear forms over a splitting field. Maximum coefficient norms multiply at finite places. At archimedean places the product of the maximum norms of the linear factors is the Mahler measure, bounded by $\sqrt{k+1}$ times the maximum coefficient norm by Jensen's inequality and Parseval. In the reverse direction expand the product and bound by $2^k$ times the measure. The conjugate roots over $F$ have equal absolute height. This also gives $h(P)=\sum_H m_H h(H)+O_n(1)$ for multiplicities $m_H$.

For the second, the case $k=1$ is immediate. At a finite place take a primitive integral scalar multiple of $H$. Its binary discriminant valuation bounds the local relative discriminant exponent of $E/F$. To see this, pass if needed to an unramified local extension with residue field of size greater than $k$. This preserves the discriminant valuation of the maximal order, since its base change is finite étale over the original maximal order and hence normal. Choose an invertible integral change of variables moving a residue point where the form is nonzero to infinity. The leading coefficient is now a unit and the binary discriminant valuation is unchanged. Divide by that unit and dehomogenize. The resulting monic polynomial defines an order in the base-changed étale algebra, so the discriminant comparison follows from the index formula. Summing gives the second estimate. In detail, the discriminant is homogeneous of degree $2k-2$ in the coefficients. The product formula on its nonzero value turns the sum of primitive finite valuations, weighted by log residue norms and divided by $[F : \mathbf Q]$, into at most $(2k-2)h(H)$ plus the log coefficient norm bound for the discriminant polynomial. The relative discriminant contributes exactly $k(d(E)-d(F))$ by transitivity.

Multiply (2) by $k$ and use (3). This yields

$$
(q-2k-\epsilon)h(H)\le k\big(d(F)+N(\ell_P)\big)+O(1).
$$

Replace $k$ by $n$ only in the left coefficient, multiply by $m_H$ and sum. Since $\sum_H m_H k=n$, the height identity gives (1) with effective constants. Treating irreducible factors separately avoids taking the discriminant of a form with repeated roots.

## Threshold and optimal coefficient

**Too few marks.** If $q\le2n$, work over one fixed number field splitting the marks. Partition them into two sets of size at most $n$. Choose independent degree-$n$ forms $A,B$ vanishing respectively on these two sets and nonzero on the opposite set. Fill unused factors by linear forms with new zeros. On the pencil $P_j=A-2^jB$, each marked evaluation is a fixed nonzero number or a fixed nonzero number times $2^j$. After a fixed enlargement of $S$ all are units away from $S$, with $A,B$ integral there. Thus $N=0$ while $h(P_j)=j\log2+O(1)$. The fields of definition lie in one fixed number field, so their discriminants are bounded. Even with the original $S$ the omitted finite set contributes only a bounded amount. Consequently no positive coefficient works uniformly for all degree bounds. With rational marks this failure already holds over $\mathbf Q$. Conversely $2a\ge2n+1$ permits $2a$ distinct rational marks, proving the claimed threshold for this construction.

**Attaining the limit.** Suppose $2a=q=bn$ with $b\ge3$. Choose coprime degree-$n$ forms $A,B$ each with $n$ distinct rational zeros. Use their zeros as the first two groups of marks. Add the zeros of $A-c_iB$ for $b-2$ distinct nonzero rational $c_i$ chosen off the branch values of $A/B$. These are disjoint reduced fibers. The list admits the required rational halves. If $b$ is even, divide the groups evenly. If $b$ is odd, $n$ is even, so divide the rational zeros of $A$ equally and distribute the other groups evenly.

Take $P_j=A-2^jB$ again, omitting the finitely many coincidences with chosen fibers. Outside a fixed finite set, the first two groups give no contact. Each further group can contribute only at primes dividing the numerator of $2^j-c_i$. Its entire contribution to the count is at most $j\log2+O(1)$, even if all $n$ marks of that group are met at once. Thus

$$
N(\ell_{P_j})\le (b-2)j\log2+O(1),\qquad
h_{\rm Pl}(\ell_{P_j})=2a\,j\log2+O(1).
$$

Since these lines are rational, no coefficient greater than $(q-2n)/(2an)$ can hold in (1) for this configuration. Together with (1) this determines the supremum under the stated hypothesis. The endpoint itself is left open.

The qualitative $2n+1$ threshold for integral points on general-position hyperplane complements is classical. See [Levin, *The dimensions of integral points and holomorphic curves on the complements of hyperplanes*](https://arxiv.org/abs/math/0601691). Here distinct evaluations are in general position by Vandermonde interpolation. The extra features are a single linear incidence on the full line family, an effective discriminant and contact inequality for varying fields of bounded degree, and matching pencils for the count that charges each prime only once.
