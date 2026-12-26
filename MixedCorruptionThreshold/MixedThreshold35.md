# A sharp mixed threshold for sparse block errors and whole-site corruption

Let $X=\bigoplus_{i\in V}X_i$ be an explicitly based space over any field. Let $A$ be a symmetric bilinear form on $X$. A hidden symmetric form $L$ of rank at most $r\ge1$ has **site support** at least $\Delta$ if every nonzero row combination is nonzero at at least $\Delta$ site blocks. An explanation specifies $L$ and a trusted set $H$ of at least $n-p$ sites, where $n=|V|$. On $H$ each block row of $A-L$ has at most $a$ nonzero blocks. A diagonal error counts as one. All entries meeting the complement of $H$ are arbitrary.

## 1. Main result

**Theorem 1.** The following strict bound suffices for a single equivariant reconstruction of the true rank which agrees with every admissible ideal on its entire trusted square, correcting the ordinary block errors there:
$$
 \Delta>\max\{3p,\ 2p+2(r+1)a\}.
$$
No additional sites need be discarded. The result commutes with independent local basis changes and site permutations. Both terms are necessary for a universal guarantee over arbitrary fields, even for scalar sites over the rationals.

**Theorem 2.** With $r,p,a$ given, the reconstruction can be carried out deterministically in
$$
 ((r+2)(p+2))^{O((r+1)(p+1))}
 (a+2)^{O(p+1)}N^{O(1)}
$$
operations on the explicit input of length $N$. In particular at fixed $p$ the dependence on the ordinary error budget is polynomial. Neither the field size nor the local dimensions enter the parameter factor.

The first term of the threshold is a compatibility requirement on three overlapping descriptions. The second is a uniqueness requirement for correction on two overlapping descriptions. The proof combines [trusted-square gluing](../TrustedMatrixGluing/TrustedGluing34.md) with [selection by local subspaces](../SharpBlockSpread/LocalThreshold33.md). The algorithm turns failed linear tests into small sets which must meet the sites omitted by any target description.

## 2. Compatible local repairs

A repair on $W$, with $|W|\ge n-p$, is a symmetric form $B_W$ differing from $A[W,W]$ in at most $a$ blocks per block row. Initially impose no support promise on the repair. Fix a genuine explanation $L,H$ and put $k=\operatorname{rank}L$.

Deleting fewer than $\Delta$ sites preserves the rank of $L$. Indeed the retained columns span by the row support bound, and restricting this column space to the retained rows is injective by symmetry. The support drops by at most the number of sites lost.

Consider a repair of rank at most $k$ on $W$. On $I=H\cap W$ the discrepancy between this repair and the ideal has at most $2a$ nonzero blocks per block row. The ideal restriction has rank $k$ and support at least $\Delta-2p>2(r+1)a$. Any relation of the repair on at most $k+1$ scalar rows must hold for the ideal, since a nonzero ideal discrepancy would have support at most $2(k+1)a$. An ideal row basis therefore remains independent in the repair. It follows that the repair has rank $k$ on $I$ and that every other row has the same coefficients in this basis in both restrictions. The column spaces coincide. Every scalar column difference lies in that space and has weight at most $2a$ by symmetry, so it vanishes.

Consequently $k$ is the minimum repair rank over all eligible $W$. Every rank-$k$ repair has support at least $\Delta-2p$, since its restriction to $I$ already has this support and retains rank. On a fixed $W$ the repair of minimum global rank is unique by the same relation argument applied to two such repairs.

Any two such repairs on $W,W'$ can be compared in the coordinates of $L[H,H]$. Specifically factor each symmetric form as $CJC^{\mathsf T}$ in a basis of its column space, with $J$ symmetric invertible. On $H\cap W$ the factors are full rank, and the column basis on this overlap determines a unique change of coordinates aligning the two factors and their pairing matrices. For gluing we must ensure that after alignment with $H$ the retained coordinate rows coincide on the entire overlap, even outside $H$. This requires an extra check in one parameter range.

We distinguish two cases and retain the following patches.

- If $p\le 2ra$, retain every rank-$k$ repair. In this case $\Delta>3p+2a$. For a scalar row of the overlap, the difference of its two coordinate rows, paired against the coordinate rows on $H\cap W\cap W'$, produces the observed difference of the two repaired rows there. Its support is at most $2a$. A nonzero coordinate difference would give a nonzero ideal combination with support at least $\Delta-3p>2a$ on the triple intersection. Hence the coordinates coincide.
- If $p>2ra$, retain only repairs of support strictly greater than $T=p+2(r+1)a$. Every genuine trusted square qualifies since its support is at least $\Delta-p$. On $W\cap W'$ a retained repair has support greater than $2(r+1)a$ and full rank after losing at most $p$ sites. Thus the two retained repairs coincide there by the row relation argument. Their coordinate transition is already the identity on $H\cap W\cap W'$ because its rank is $k$ by $\Delta>3p$. This forces the same coordinates throughout the overlap.

Use the aligned rows on the union of the retained sites and the common pairing matrix. Extend by zero rows elsewhere. This product is the unique rank-$k$ gluing on the union, since after fixing the pairing coordinates on $H$ every other retained patch has forced coordinates. The result is intrinsic and all trusted squares occur among the patches. The zero-rank case uses the zero product. The argument did not use an algorithm for detecting genuine explanations.

## 3. A row test with an omission witness

We describe an algorithm on a current site set $Z$ from which at most $p$ sites may still be omitted. In this section a target means a repair on $W\subseteq Z$ of rank at most $k$, with $|W|\ge n-p$. We already know from Section 2 that its rank equals $k$ and its support exceeds $2(r+1)a$.

Suppose $j$ scalar rows are proposed as pivots, with $0\le j\le r$, and a further scalar row is to be expressed in them. Set $u=(j+1)a$. The row vectors here are observed on $Z$. The test either returns coefficients verified with at most $u$ mismatching site coordinates, or returns a small witness $J\subseteq Z$ with this property:

> If the pivots belong to the target and are independent there, the extra row belongs to it and is dependent there, then $W$ must omit some site of $J$.

A returned expression is exact in every such target whenever the participating rows belong to $W$, even without assuming dependence. Indeed on $W$ the ideal relation would have support at most $2u$, including the original block errors. This forces it to vanish in the repair.

First consider $p>a/2$. Test exact feasibility at tolerance $u$ by selecting a minimal inconsistent subsystem of the ordinary linear equations on the coefficients. It uses at most $j+1$ scalar equations, by elimination. Branch on deleting each represented site, charging one unit of tolerance, and repeat. Every feasible fit misses at least one site in any inconsistent subsystem. If no fit exists, greedily shrink the failing set of sites to an inclusion-minimal one $J$. Every site in it occurs in the support of a discrepancy vector on $J$ of site weight at most $u+1$, by minimality. Those vectors span a space of dimension at most $j+1$ because they lie in the span of the extra row and the pivots. A basis of them covers $J$, proving $|J|\le(j+1)(u+1)$. The witness property follows by restricting a true dependence to $J$. The search cost is $(j+2)^{O(u+1)}N^{O(1)}$, with $u\le 2(r+1)p$.

Now consider $p\le a/2$. Apply [weighted selection on blocks](../SharpBlockSpread/LocalThreshold33.md), Section 2, to the augmented rows in dimension $j+1$, with tolerance $\epsilon=1/(16(r+2))$. Enumerate all subsets of at most $j$ selected sites giving full rank on the predictor coordinates, solve each on any scalar basis there, and test on $Z$. When $j=0$ try the empty expression. If any passes, return it. Otherwise for each tried expression record $u+1$ mismatches and return their union as $J$.

To verify the witness, under the stated target hypotheses the true expression has at most $u+p$ mismatches on $Z$. Each nonzero pivot prediction on $Z$ has support greater than $(2(r+1)-j)a$ because on $W$ the repair has support greater than $2(r+1)a$ and the pivots lose at most $ja$ sites. For $a>0$,
$$
 (1-\epsilon)(2(r+1)-j)a>(1+\epsilon)((j+1)a+p).
$$
The worst case is $j=r$, where the unweighted margin is at least $a/2$. For $a=0$ also $p=0$ and the observed pivot support is positive. In both cases the selected correct sites span the full coefficient space, since otherwise a nonzero prediction would be supported in the selected error set, contradicting the weight comparison. The true expression was therefore among those tried and one of its recorded mismatches must be omitted. The witness size is at most
$$
 (u+1)((r+2)\log(2N))^{O(r+1)} .
$$
The witness can be empty when the assumed target configuration is impossible.

The same test applies to fitting a single scalar column to a known coefficient matrix on the sites of $Z$. In this version the design restricted to $W$ is assumed to be a basis of the column space of its repair. Use tolerance $a$ in place of $u$. The true expression has at most $a+p$ mismatches on $Z$, and the design on $W$ has minimum nonzero prediction weight above $2(r+1)a$. Thus the same two cases apply. A returned fit coincides on $W$ with the target column whenever that column belongs to $W$. The argument counts site positions even when the equations in a block use many scalar coordinates.

## 4. Searching for patches

Test rank caps $l=0,1,\ldots,r$ until the first success. Afterward search with that same cap once per site, requiring it to be retained. Each search starts with all sites and branches by omitting one site at a time, respecting the budget and any required site. A branch on a set means trying omission of each permitted member and restarting the current tests on the smaller domain. An empty branch set gives failure. The following need only be justified for $l\le k$, since $k$ will succeed.

On $Z$ scan scalar rows in a fixed order starting with no pivots. Use the row test of Section 3. On success keep the coefficients, extended by zeros for any later pivots. On failure insert the tested row as a new pivot with identity coefficients. Accumulate an exception list $E$ containing each inserted row's site and its failure witness. Against any target containing all of $E$, these pivots are independent by induction. Every retained expression for a row with site in $W$ is its true expression. If there are $l+1$ pivots, branch on $E$. No target of rank at most $l$ can contain all of them and their witnesses.

Otherwise write $C$ for the coefficient matrix. Against any target containing $E$ the restriction of $C$ to $W$ is a basis of the column space of the repair. Indeed the row scan expressed every row there in the independent pivots. Fit each scalar column to $C$ with the column test. On failure branch on $E$, the failed column's site and its witness together. On success throughout, form the predicted matrix by multiplying $C$ with the fitted coefficient columns. This matrix has rank at most $l$ and on any target containing $E$ agrees with the repair throughout $W$ squared.

If symmetry fails, branch on $E$ together with the two offending sites. If a block row has more than $a$ discrepancies, branch on $E$ together with its site and any $a+1$ discrepant neighbor sites. Otherwise the prediction is itself a repair on $Z$. Return it, with the following additional check in the case $p>2ra$.

For this last case require support strictly greater than $T$ as in Section 2. A rejected repair need not cause more branching. Indeed a retained target inside $Z$ would coincide with the restriction of this repair by the same row relation argument on the target, using that the target has support greater than $2(r+1)a$. Both ranks would be $k$, so restriction cannot kill a nonzero global row combination. The high support on the target would imply at least the same support on $Z$. This contradicts rejection, even if $E$ was not contained in the target.

For the check take a column basis of the symmetric repair and select on its site blocks with relative tolerance $1/(4(T+1))$. Minimize weighted nonzero support over the selected sites by enumerating proper spans of at most $k$ site subspaces. For each such span count the weight of sites whose subspaces are not contained in it. This gives the exact selected minimum, since the zero sites of each nonzero functional span a proper subspace, and conversely each proper subspace is killed by some nonzero functional. The two intervals for integer weights at most $T$ and at least $T+1$ are disjoint after the relative error. Zero rank passes by convention. Here $T=O(p+1)$, precisely why this extra check was reserved for this case.

Each unsuccessful test has therefore preserved a path to every eligible target. No test can succeed below $k$ and a genuine trusted square gives a target at $k$. The required-site searches identify the full union in Section 2. Store one witness patch for each admitted site. Align each such patch against a single returned patch on their overlap. This overlap has rank $k$ and the two forms agree by Section 2. Use the aligned rows of the requested site. The result is the unique glued form, with no need to locate a genuine trusted square.

The exception list accumulates at most $r+1$ witnesses per scan. The branching depth is at most $p$ and each branching factor is bounded by
$$
 (a+2)((r+2)\log(2N))^{O(r+1)} .
$$
The local tests in the large-$p$ case use $(r+2)^{O((r+1)(p+1))}$ times polynomial work, including the support check with parameter $T=O(p+1)$ when needed, allowing an additional $(p+2)^{O(r+1)}$ factor. In the small-$p$ case the weighted tests and their enumerations meet the displayed branching bound times a polynomial. Absorb the logarithmic powers using $(\log(2N))^c\le(c+1)^{O(c)}(N+1)^{O(1)}$. This yields Theorem 2.

## 5. Sharpness

At the triple threshold use three equal parts of size $p>0$. Give each diagonal part and the first-second and second-third rectangles value one, and the first-third rectangle value minus one, symmetrically over the rationals. Each two-part square is trusted by a rank-one sign product extended with signs to the third part, of support $3p$. No rank-one product realizes the three pairwise prescriptions at once. This works even with no ordinary errors.

For the other threshold assume $a\ge1$. On a common core take the pair of symmetric matrices from [Sharp Spread Threshold, Section 4](../SharpSpreadThreshold/SpreadThreshold29.md). Specifically take the orthogonal projection onto the row space of an $r$ by $2r$ rational Vandermonde matrix and that projection minus the identity. Replace each entry by a constant square of side $2a$. The resulting rank-$r$ matrices disagree only in the diagonal squares. Each has minimum support $2a(r+1)$. In either coordinate presentation any $r$ distinct original groups give independent coordinate vectors by the polynomial root bound for the first space and the independence of each $r$ Vandermonde columns for its orthogonal complement.

Append two disjoint sets of $p$ fresh sites each to both forms. In a factorization $CJC^{\mathsf T}$ extend the coordinate rows one at a time so that any $r$ vectors from distinct groups remain independent, making each new site a singleton group. This is possible over the rationals by avoiding finitely many proper spans. Every nonzero functional vanishes on at most $r-1$ groups of size at most $2a$ and equality is possible on $r-1$ old groups. Thus the new minimum support is exactly $2p+2a(r+1)$.

Let the first explanation trust the common core and the first new set, and the second trust the core and the other new set. On the core mix the two ideals on symmetric patterns taking half of each row of each diagonal square from each ideal, using the cyclic construction of the cited example. Elsewhere on each trusted set copy the corresponding ideal and fill entries between the new sets symmetrically. Both explanations satisfy the bounds, but they require different repairs on the common core. This proves sharpness when the second term is the larger one. $\square$
