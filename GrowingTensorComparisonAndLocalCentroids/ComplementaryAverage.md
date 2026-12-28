# Exact ordinary comparison in polynomial average time near full slice dimension

**Theorem.** Fix $k\ge0$. On $a\times b\times(ab-k)$ tensors over explicit finite fields there is a deterministic ordinary equivalence decision algorithm correct on every pair, of polynomial expected bit cost over a uniform source, uniformly in the target and even after adversarial changes of source bases. No restriction on aspect ratio is needed. For growing $k$ a second bound is $q^{O((k+1)^2)}\operatorname{poly}(a,b,\log q)$. The latter is polynomial when $(k+1)^2\log q=O(\log(ab))$.

The difference from a partial comparison is the cost of the fallback on exceptional inputs. We prove an absolute saving in the quadratic exponent of that cost in expectation.

## Invariant subspaces

Let an operator on an $N$-space have largest geometric eigenspace of dimension $N-r$. A uniform $t$-space, $t\le N/2$, is invariant with probability at most
$$
q^{-tr/2+4t}.
$$
Fix a rational restriction type with geometric Jordan columns $b_i$ aligned by eigenvalue and level with the ambient columns $c_i$. Embedding implies $b_i\le c_i$ by intersecting images of powers of the primary nilpotent with its kernel. The intertwiner dimension is $\sum b_i c_i$ by the minimum of the two block lengths for each equal-eigenvalue block pair. Divide the number of injective intertwiners by the restriction automorphism order, at least $q^{\sum b_i^2-2t}$ by the elementary-divisor unit formula (each matrix factor loses at most a factor four). There are at most $q^t2^t$ rational types by characteristic polynomial and partitions.

Put $P_i=b_i/t$, $Q_i=(c_i-b_i)/(N-t)$ for $t>0$. These are probability vectors. At an index maximizing $P_i+Q_i$ one has
$$
P_i+Q_i\ge\tfrac12\sum_j(P_j+Q_j)^2\ge2P\cdot Q.
$$
Hence $r\le N-c_i\le(N-t)(2-P_i-Q_i)\le2(N-t)(1-P\cdot Q)$. Thus $t(N-t)-\sum b_i(c_i-b_i)\ge tr/2$. Divide by the Gaussian binomial, at least $q^{t(N-t)}$, to obtain the estimate. Dimension zero is immediate.

## A large frame

Take sufficiently large $d$, $d/2<u\le v\le du/2$ and $\ell=\lceil3d/4\rceil$. A uniform $d$-list of $u\times v$ matrices has an ordered $\ell$-frame of coefficient vectors whose matrices have only scalar strict endomorphisms, except with probability at most $q^{-d^2/16}$. Independence is required of coefficient vectors only.

It suffices for the bound to take the first $\ell$ slices. Stack as a map from dimension $v$ to dimension $\ell u$. Rank failure costs at most $2q^{v-\ell u}$. On full rank the image is uniform. A nonscalar strict pair requires a nonscalar $X$ on the $u$-space preserving this image under $X\otimes I_\ell$. Pass to the annihilator and transpose if necessary. The new dimension $t=\min(v,\ell u-v)$ is at least $u$. For $X$ modulo scalar addition of geometric eigenspace defect $s\ge1$ there are at most $4q^{2us}$ possibilities. For $s<u/2$ subtract the unique dominant eigenvalue, which is rational, and count rank-$s$ matrices by factorizations. Otherwise count all matrices. Apply the invariant-subspace estimate with $r=\ell s$. The additional failure is at most
$$
4\sum_{s=1}^u q^{2us-t\ell s/2+4t}.
$$
Since $t\ge u>d/2$, the first exponent is at most $-(3d/8-6)d/2$ for large $d$, and the remaining terms decrease geometrically. Rank failure is at most $2q^{-d^2/8}$. This proves the stated conservative saving.

## A uniform intermediate bound

For a uniform $d$-list of arbitrary rectangles, exact decision costs in expectation at most
$$
q^{15d^2/16+O(d)}\operatorname{poly}(\text{dense input size},\log q).
$$
Whenever a slice change has been fixed, use the ordered-list comparison by the radical and composition-rank argument in *Deterministic ordinary equivalence for a fixed number of slices*. With no slice variables this part is polynomial even for unbounded list length. Geometric isomorphism descends by connectedness of the strict unit group.

If the smaller remaining dimension $y$ is at most $d/2$, enumerate its invertible changes, costing at most $q^{d^2/4}$, and compare the ordered lists in that orientation. If the larger dimension $x$ exceeds $dy/2$, compare flattening ranks, then replace the image of rank $r$ by itself or its annihilator with new dimension $z=\min(r,dy-r)$. Support compression and contragredient duality make this exact. For $z=0$ comparison is immediate. For $z\ge y$ the middle range has been reached. Otherwise the new maximum is $y<2x/d$. Repeat.

For precision about conditional laws, under a fresh uniform input and conditional on rank, the new space is uniform. An arbitrary basis is allowed because all branch conditions are invariant. A uniform basis gives a uniform new tensor conditioned on full rank in the replaced mode. In bounding the probability of eventual frame failure, remove this conditioning at cost at most $(1-2q^{-dy/2})^{-1}$ since $z\le dy/2$. Formally bound recursively by this factor times the fresh-input failure probability at the new dimensions, averaging over the rank distribution at the current step. Continuing steps strictly decrease $y$, so the product along any path is bounded by an absolute constant for large $d$. This argument avoids assuming independence of successive ranks.

In the middle range enumerate coefficient frames to find one strict scalar frame. If found, enumerate target frames and solve the linear intertwining system. An invertible solution forces a line of solutions by the strict test. Check that the induced row and column change maps the entire source image to the target image and that the two coefficient maps have equal rank. This suffices because two surjections onto a common image differ by a domain basis change. Every true equivalence supplies one enumerated frame even for dependent lists. The cost is at most $q^{d\ell}$ times a polynomial. If no such source frame exists, enumerate the full slice group at cost at most $q^{d^2}$ times a polynomial. The failure bound above gives the intermediate estimate. For bounded $d$ adjust the linear term in the exponent. Search costs were bounded by full enumerations, so adversarial bases or targets do not affect the estimate.

## Summing rank losses

Let $j$ be the kernel dimension of the original slice map. A union bound over $t$-planes gives $\Pr(j\ge t)\le4q^{-t(k+t)}$. Compare ranks and use the two image annihilators of dimension $d=k+j$. Conditional on $j$ the source annihilator is uniform. Choosing a uniform basis conditions on independence, at cost at most four by the general linear order formula.

For $d\ge C(k+1)$ with sufficiently large absolute $C$, the expected contribution apart from a common polynomial is at most
$$
16\sum_{d\ge C(k+1)}q^{-d(d-k)+15d^2/16+O(d)}
\le16\sum_{d\ge C(k+1)}q^{-d^2/32}=O(1).
$$
For smaller $d$ and fixed $k$ apply the deterministic worst-case fixed-slice theorem, treating zero dimension directly. For growing $k$ enumerate the small slice group instead. This proves both assertions. There is no worst-case polynomial bound from this argument for unrestricted formats.
