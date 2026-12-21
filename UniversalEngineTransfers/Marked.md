# A sharp retraction threshold for a marked identity block

Let $n\ge4$ be even. The input is a finite zero-one cost matrix $C$ with $n$ marked rows and $n$ marked columns inducing the identity matrix $I_n$. In the product of the two probability simplices write

$$
Y_t(C)=\{(p,q):p^\top C q\le t\}.
$$

Inside this space for $t\ge0$ mark the fixed set $D_n$ of distributions supported in the block and satisfying $p_i q_i=0$ for every marked index $i$. A retraction is a continuous map to $D_n$ fixing every point of $D_n$.

**Theorem.** For each fixed rational $0\le t<1/n$, deciding whether $Y_t(C)$ retracts onto $D_n$ is undecidable. At every $t\ge1/n$ the answer is always negative. The same input construction works simultaneously for all levels below $1/n$. For $n=4$ the marked set is a two-sphere.

This concerns a topological observation of an expected cost. Every instance has a zero-cost witness inside the marked block.

## The marked sphere and the upper regime

The difference vector $p-q$ identifies $D_n$ homeomorphically with the sphere of $\ell^1$ radius two in the hyperplane of coordinate sum zero. The inverse takes positive and negative parts. In particular $D_n\cong S^{n-2}$. For $t\ge1/n$ first interpolate $q$ to uniform on the marked columns, then $p$ to uniform on the marked rows. These motions contract the inclusion of $D_n$ in $Y_t(C)$ since the cost of a uniform marked law against any law on the other marked side is $1/n$. A retraction would contract the identity of a sphere, which is impossible.

## The source decision problem

Put $k=n-2$ and $A=\partial\Delta^{n-1}$. By [Čadek, Krčál, Matoušek, Vokřínek and Wagner, Theorem 1.1(a)](https://arxiv.org/pdf/1302.2370#page=3), extension from a subcomplex into the fixed sphere $S^k$ is undecidable for even $k\ge2$. We may use the triangulation $A$ as target. Indeed, compose with a fixed simplicial approximation to a homotopy equivalence to $A$ after suitable subdivision. Extendability is unchanged under homotopy of the given map by the homotopy extension property of a subcomplex, and a homotopy inverse gives the converse.

For clarity, convert a simplicial map $f:B\to A$ with $B\subseteq X$ to a retraction question. Start with disjoint $X$ and $A$ and adjoin the joins $\sigma*f(\sigma)$ for all nonempty simplices $\sigma$ of $B$. Call the finite complex $L$. An extension of $f$ over $X$ gives a retraction of $L$ by sending the $B$ vertices of each join by $f$, fixing the $A$ vertices and extending affinely there. Conversely the straight segments inside these joins from $x\in|B|$ to $f(x)$ give a homotopy. After any retraction this identifies its restriction to $|B|$ up to homotopy with $f$. Homotopy extension gives an actual extension. Thus retraction onto the marked $|A|$ is undecidable.

## Keeping the mark while making the other obstructions small

Subdivide $L$ relative to $A$ as follows. Keep the vertices of $A$. For each nonempty face $\sigma$ of $L$ outside $A$ introduce its barycenter. A simplex of the subdivision $K$ consists of a face $\tau$ of $A$ (possibly empty) and a chain of faces outside $A$ whose least member contains $\tau$ when the chain is nonempty. This subdivision is obtained recursively by coning the subdivided boundary of every simplex outside $A$ to its barycenter. It fixes $A$ pointwise.

Every nonface of $K$ contains either a nonface pair or the full set of $n$ marked vertices. Indeed pairwise compatible outside vertices form a chain. Pairwise compatibility with a marked vertex forces that vertex into the least member of the chain. A proper subset of the marked vertices is a face of $A$, giving exactly the displayed simplex rule.

Use the vertices of $K$ as rows and its maximal faces as columns. Include also the $n$ facets of $A$ as columns whenever missing. Put $C_{vF}=\mathbf1_{v\notin F}$. The marked columns are the facets of $A$ indexed by the vertex omitted. This gives the prescribed block.

## The comparison of pairs

Write $U_t=\{p: \min_F\sum_{v\notin F}p_v\le t\}$. By the proof in [The reverse direction from expected cost to games on faces](Games.md), projection $Y_t(C)\to U_t$ is a homotopy equivalence, and the inclusion of the largest simplicial subcomplex contained in $U_t$ is a homotopy equivalence.

For $0\le t<1/n$ that largest subcomplex is exactly $K$. Each of its simplices has a containing column and hence cost zero against that column. Any nonface contains a nonface on at most $n$ vertices. Uniform mass on this smaller nonface costs at least $1/n$ against every column. Restricted to marked rows the same reasoning gives $|A|$ as the boundary of the marked row simplex. In particular projection $D_n\to|A|$ is a homotopy equivalence by the same projection argument applied to $I_n$ at zero.

We therefore have maps of pairs

$$
(Y_t(C),D_n)\longrightarrow (U_t,|A|)\longleftarrow (|K|,|A|)
$$

which are homotopy equivalences on spaces and separately on marked sets. All inclusions of marks are cofibrations by compatible triangulation of compact semialgebraic pairs. For such a pair $(P,Q)$, retraction is equivalent to the inclusion having a left inverse up to homotopy, by extending a homotopy on $Q$ to $P$. The existence of this left inverse is invariant under either arrow, since in the homotopy category each arrow gives a commutative square with invertible horizontal maps. This proves exactly the claimed equivalence of retraction questions and completes the reduction.

No bound on the second Betti number is imposed here. The construction transfers an unrestricted extension problem and does not decide retraction under a prescribed small Betti bound.

## A directly decidable subclass

Suppose the real rank equals $n$, the smallest value compatible with the block. For $0\le t<1/n$ retraction exists exactly when the matrix has no all-zero row or all-zero column.

An all-zero row lets one move $p$ to that row and then contract the full column simplex without increasing cost on the first move. This contracts the marked sphere in the total space. The transpose handles an all-zero column.

Conversely, write $C=UV$ with $U$ its marked columns and $V$ its marked rows. The equality follows since the marked columns form a basis, and the identity block reads off the coefficients. Every row of $U$ and every column of $V$ has sum at least one by the absence of zero rows and columns and the zero-one hypothesis. Normalize $p^\top U$ and $Vq$ to probability laws $a,b$ respectively. Then $a\cdot b\le t<1/n$, so $a\ne b$ by the sum of squares inequality. Scale $a-b$ to have $\ell^1$ norm two and take positive and negative parts. These give a continuous retraction onto $D_n$ because the original pair is recovered on $D_n$. This construction works for odd $n\ge3$ as well.
