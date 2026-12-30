# A uniform criterion using disjoint swaps

Work on the two-root subpromise. The source is a disjoint union of two rooted components. The roots have one common private color and $H$ is their full pointwise stabilizer, supplied by generators. The target is a relabeled copy. The selector is a **uniform polynomial-time verifier** accepting exactly one normalized map together with exactly one auxiliary proof on each such instance.

Fix $X,H$ and define a Boolean function on permutations of the $m$ vertices by

$$
f(\pi)=[\text{the normalized map in }\pi H\text{ has an accepting proof for }(X,\pi X,H)].
$$

The verifier need not compute this existence bit deterministically. At index one it is identically one. At index two take an isomorphism of the two components and its inverse on the other component. Together they give an involution $\sigma$ interchanging roots. Then $f(\pi)+f(\pi\sigma)=1$, since the two tests are on the same instance and use different candidates.

## Theorem

The following are equivalent.

1. $\mathrm{GI}\in\mathsf{UP}\cap\mathsf{coUP}$.
2. There is such a selector with dimension of the real span of right translates of $f$ polynomial in $m$ for every index-two source.
3. There is such a selector and a constant $d$ with the following property. On each index-two source, for at least one root-exchanging involution written as the product of its $r$ disjoint swaps, restrict $f$ to the Boolean cube of subproducts. The sums of its Walsh coefficients at each weight are nonzero at at most $d$ positive weights.

### From unambiguous decisions to small dimension

Use the unique transcripts of both decision verifiers to find the least isomorphism, taking the first source root first in the priority order and then the remaining points in ordinary order. Such priority still minimizes within the selected coset because both root images are fixed there. At index two the selected coset sends the first root to the smaller target root. Thus for source roots $a,b$,

$$
f(\pi)=[\pi(a)<\pi(b)].
$$

Its right translates span a space of dimension at most $m^2$ by varying $a,b$. This proves condition 2.

### From dimension to few levels

Use right translations $R_g f(\pi)=f(\pi g)$. Extend the disjoint swaps of the involution to a matching of size $u=\lfloor m/2\rfloor$. Its commuting right translations act on the translate span. This space decomposes into simultaneous eigenspaces with signs indexed by subsets of the matching. Permutations of the matched pairs normalize the subgroup and carry any occurring eigenspace to all others of the same weight $j$. Hence one such eigenspace forces dimension at least $\binom uj$.

For a fixed polynomial dimension bound choose a constant $c$ so that $\binom u{c+1}$ exceeds it for all sufficiently large $m$. Enlarge $c$ to cover finite exceptions. Only weights at most $c$ or at least $u-c$ can occur. Restricting to subproducts of the original $r$ swaps discards coordinates, so a sign pattern still has at most $c$ negative signs or at most $c$ positive signs. Evaluation at identity gives the Walsh expansion on that cube. Thus even before summing the coefficients there are at most $2c+2$ possible weights.

### A polynomial list without knowing the involution

On the promised cube write $f(x)=\sum_{S\subseteq[r]} a_S(-1)^{\sum_{i\in S} x_i}$. Put $A_j=\sum_{|S|=j}a_S$. The average on the sphere of weight $i$ is

$$
\sum_{j=0}^r A_j P_i(j),\qquad
P_i(j)=\frac{\sum_{h=0}^i(-1)^h\binom jh\binom{r-j}{i-h}}{\binom ri}.
$$

Indeed $h$ counts selected swaps in a specified $j$-set. As a polynomial in $j$, $P_i$ has degree $i$ with leading coefficient $(-2)^i/(i!\binom ri)$.

Suppose $f$ equals one at all weights through $d$. If $r\le d$ this includes the full product. Otherwise subtract one from $f$, modifying only $A_0$. At most $d+1$ weights, including zero, now need be considered. The first $d+1$ spherical averages vanish. Since the polynomials $P_0,\ldots,P_d$ span all polynomials of degree at most $d$, interpolation at the indicated distinct weights forces every modified coefficient sum to vanish. In particular the weight-$r$ average, a single value, gives $f(\sigma)=1$.

To certify index one, enumerate **all** products of at most $d$ disjoint transpositions of the source, including identity, in fixed order. For each compute the known normalized candidate and require its proof. There are $m^{O(d+1)}$ tests. At index one the proof list is unique. At index two it cannot exist since $f(\mathrm{id})=f(\sigma)=1$ contradicts the two-coset identity. The actual matching and its spectral levels are never guessed.

For index two use the least component isomorphism with the supplied component group, obtained by projecting $H$. The two-pin simulation now gives condition 1 without advice.

## Scope

The proof supplies a uniform test list conditional on the selector. The complementation identity alone does not imply a bound on the number of levels. For example one can accept on all vectors of weight less than $r/2$, reject above $r/2$, and break ties oppositely on complementary vectors. The interpolation argument itself forces the number of nonzero positive levels of this function to grow with $r$. This example concerns a single cube and gives no lower bound against all selectors.
