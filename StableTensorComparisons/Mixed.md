# Partition costs that survive tensor factors and powers

Fix $h\ge3$, $r,s\ge1$, $D=2r+s$ and a finite set of objects. Give the objects $(h-1)r$ arbitrary partitions, indexed by a slot $j<h$ and a position $i\le r$. For any nonempty subfamily $B$ let $b_{ji}(B)$ count the parts of that partition meeting $B$.

**Theorem.** For any threshold $X$ there are integral order-$h$ tensors $P_a$ of common leg dimension $D$ in one special-linear orbit over the rationals and over each $\mathbb Z_p$, such that for every positive $k$ the simultaneous localization cost of

$$
P_a^{\otimes k}\otimes W,\qquad a\in B,
$$

is precisely

$$
\sum_{j<h,i\le r}(b_{ji}(B)-1).
$$

Here cost counts distinct rational primes inverted for a single orbit under independent GL changes, or under independent SL changes. At least the displayed number above $X$ are necessary. One optimal set works for all $k$ and all allowed $W$ for that $B$, avoiding any prescribed finite exclusions.

The allowed $W$ are nonempty integral coordinate direct sums of concise tensors with scalar rational centroid and odd dimensions on every leg. This includes the scalar tensor, arbitrary products of such sums, and all direct sums of products of odd-dimensional diagonal wires on proper subsets of the parties. In particular pairwise costs realize Hamming distances, while costs on larger sets count independent label choices beyond a reference choice.

## Arithmetic construction

Use the independent square classes of order two from the companion construction in *Tensor separation laws*, as follows. Assign a distinct prime $p_\nu>X$ to each part of each partition, even for repeated partitions. Choose each successively congruent to one modulo eight, modulo each odd prime at most $X$, and modulo each earlier prime. For $P=\prod p_\nu$ choose a prime $d>4P$ congruent to three modulo eight and minus one modulo all $p_\nu$, with $-d$ nonsquare modulo each odd prime at most $X$. CRT and Dirichlet give these choices. In $K=\mathbb Q(\sqrt{-dP})$ all small primes are inert. Write $O$ for its integer ring.

The ramified ideals above the $p_\nu$ give independent two-torsion classes. A generator for a nonempty subproduct would have nonsquare norm at most $P$, but every nonrational integer has norm at least $dP/4$. Each class is a square. Indeed $p_\nu u^2+(dP/p_\nu)v^2=w^2$ has local points everywhere. At two and infinity the first coefficient is square, at $p_\nu$ the second is square, and at odd primes dividing the second the first is square by reciprocity. Elsewhere use smooth reduction and lifting. Hasse–Minkowski gives a rational point. The element $(p_\nu u+\sqrt{-dP}v)/w$ has norm $p_\nu$, so its ideal divided by the ramified ideal has norm one, hence is $J/\bar J$ by factorization. This proves the square assertion.

In $A=K^r\times\mathbb Q^s$ give object $a$ in slot $j<h$ the product of the selected ideals on its quadratic coordinates and ordinary integer lattices elsewhere. In the last slot use the coordinatewise inverse product of the first $h-1$ lattices. Take $\operatorname{Tr}_{A/\mathbb Q}(x_1\cdots x_h)$ in positively oriented lattice bases. The product condition gives integrality.

Fix one object in $B$. At each position and slot compare each other **part** met by $B$ with the reference part. For the ideal ratio $I$ choose a split prime ideal $\mathfrak l$ in a square-root class of $[I]$ by Chebotarev in the Hilbert class field. Choose distinct underlying primes outside all exclusions. The principal ideal $I\bar{\mathfrak l}/\mathfrak l$ has a generator of norm $N(I)$. Its multiplication takes the reference ideal to the target after inverting the underlying prime. Use identity for unchanged parts and rational coordinates. The norm is precisely the covolume ratio, giving determinant one in the oriented bases. In the last slot use the reciprocal product. Reuse the same choices for each occurrence of a part. This proves the upper bound and local assertions, since a specified prime may be avoided. The witnesses tensor with themselves and with identities.

## Recovering the obstruction in a product

For a concise multilinear form over a field, its centroid consists of tuples of endomorphisms giving the same new form when applied separately in any one slot. Concision makes the representation on each leg faithful. For order at least three this algebra is commutative: two actions can be moved to distinct spare slots, where they commute, then moved back. More explicitly an action $P$ followed on the same argument by $Q$ can be evaluated by moving the outer action first to a second argument, then the inner to a third. Reversing their order permits the same final placements.

The centroid identifies linearly with the intersection of the spaces of forms obtained by arbitrary endomorphisms on each respective slot. For grouped tensor products the individual spaces tensor, since endomorphisms are spanned by simple products. Their intersections tensor too, by intersecting first the constraints on one ambient factor and then the other. Hence the natural tensor map on centroids is an isomorphism. For direct sums the centroid is the product algebra. Testing with all arguments but one in one block shows off-diagonal components vanish by moving the action to a different argument and using a third untouched argument. For an étale trace product the centroid is the algebra itself acting by multiplication, by moving an action to a slot set to one and using trace nondegeneracy. Compare [Centers of multilinear forms and applications](https://arxiv.org/abs/2110.07915).

A product of diagonal wires on proper subsets has scalar centroid. For each wire some slot lies outside it, so the common resulting form must remain on the original line in that wire factor. Intersect over wires. The products are concise on the natural leg spaces since each incident diagonal wire has full individual ranks (take wire sizes of at least two parties). This also proves closure of the allowed class under products by distributing over sums.

For the tensors in the theorem the centroid is consequently a copy of $A^{\otimes k}$ per block of $W$. An equivalence conjugates centroids, so permutes their simple factors and acts semilinearly on the corresponding leg spaces. By $K\otimes K\simeq K\times K$ the factors are rational or quadratic. Take the span of each leg lattice under the maximal order of this centroid before projecting. This is intrinsic under equivalence because the maximal order is preserved, and works after localization as well.

On each quadratic factor the projected lattice in a leg is $J^{\oplus t}$ for the corresponding block leg size $t$, with $J$ a product of selected coordinate ideals or conjugates. Indeed projecting pure tensors multiplies the selected entries with the embeddings of that factor, and their maximal-order span gives the ideal product. Its top exterior power has class $t[J]=[J]$ since $t$ is odd and the classes have exponent two. Conjugation fixes these classes. Each originally selected ideal occurs alone by taking its quadratic coordinate once and rational coordinates elsewhere, using $s\ge1$.

Thus for each object the projected determinant classes span exactly its space of $(h-1)r$ selected independent classes. After inverting primes $S$, their images must span the same space for all objects in $B$ modulo the subgroup generated by prime ideals over $S$. Before quotienting the combined dimension was $\sum b_{ji}(B)$. Hence the subgroup contains elementary two-torsion of dimension at least the claimed cost. Each rational prime supplies at most one generator as conjugate classes are inverse. Inert primes supply none. The structure theorem for finite abelian groups finishes the proof.

## Simultaneous extremality

Put $m=\lfloor h/2\rfloor$ and choose odd $n>1$. Partition the parties into $m$ blocks of size at least two, put a tree inside each and connect them by a tree of bridges. Let $W$ be a sum of $m$ products. The first has dimension $n$ on all internal edges and the others each have dimension $n$ on their own bridge, with all unspecified dimensions one.

Over the complex numbers $P_a^{\otimes k}$ is equivalent to a diagonal tensor of size $D^k$ by splitting the algebra. Thus for $U=P_a^{\otimes k}\otimes W$,

$$
Q(U^{\otimes N})=D^{kN}\sum_{w\in[m]^N} n^{\min_i \#_i(w)}
=\Theta\left((D^k m n^{1/m})^N N^{-(m-1)/2}\right).
$$

Here $\#_i$ counts occurrences. Each word restricts to its smallest bond by propagating equality, and partition rank across a smallest edge bounds the sum above by [Naslund's theorem](https://arxiv.org/abs/1701.04475). For the estimate, uniform multinomial counts have maximal mass of order $N^{-(m-1)/2}$ by Stirling, attained at nearly equal counts. A minimum deficit from $N/m$ of at most $j+1$ confines every count within $m(j+1)$ of its mean, giving only polynomially many count vectors in $j+1$ against the factor $n^{-j}$. This proves both bounds.

Every cut crosses an edge and every vertex meets an internal edge. The least cut rank and least singleton quantum bound are both at least $D^k(n+m-1)$ by direct-sum additivity of each functional and maximally mixed one-leg marginals on the intrinsic supports of every normalized wire product. For fixed $k,D$ the logarithm of the smaller benchmark divided by the logarithm of asymptotic subrank tends to $m$ by the single-bridge or internal-edge cut. Thus the same family exhibits the sharp separation, the polynomial correction and the full prescribed arithmetic costs.
