# Which tensors can cancel a finite étale factor?

**Written proof for independent review.** We classify arbitrary returned tensors for conversions between multiplication tensors of finite étale algebras. The argument gives an exact graph construction over the integers.

For every finite simple graph with $m\ge1$ edges and minimum vertex cover size $\tau$, there are two integral multiplication tensors of format $6m\times6m\times6m$ with the following properties at **every positive power**.

1. They are isomorphic over the reals, over every $\mathbb Z_p$ and $\mathbb Q_p$, and over every finite commutative ring.
2. Over the rationals, the minimum catalyst has dimension $2^\tau$ in each mode. No catalyst with a smaller dimension in even one mode works. There is one optimal choice for all powers.
3. Over the integers **no nonzero catalyst works**, even for one-way restriction. Over a localization of the integers a catalyst exists exactly when the inverted vertex primes form a vertex cover. The minimum dimension in each mode is then two raised to the size of the smallest cover using only those primes.

Here one vertex prime is assigned to each vertex. For a matching this gives an exponential rational cost in the mode dimension. For graphs of maximum degree three the construction runs in deterministic polynomial time. It follows that deciding whether the rational catalyst cost is at most a binary threshold is NP-hard even given local isomorphism as a promise. The least number of primes one must invert for a catalyst to exist is NP-hard to compute as well.

## 1. A criterion for arbitrary catalysts

Let $k$ be a field, $k_s$ a separable closure and $\Gamma$ its absolute Galois group. Let $A,B$ be finite étale $k$-algebras of equal positive dimension, with finite $\Gamma$-sets $X,Y$ of homomorphisms to $k_s$. Write $M_A\in A\otimes A^*\otimes A^*$ for multiplication. A catalyst is a nonzero finite-dimensional three-tensor $C$ returned unchanged under three independent linear maps
$$
 M_A^{\otimes a}\otimes C\longrightarrow M_B^{\otimes a}\otimes C .
$$
We group corresponding modes. The support in a mode is the image of contraction on the other modes. On these supports each map must be an isomorphism, as the source and target dimensions agree and the target support is contained in the image. We may pass to supports before doing anything else.


The centroid $D(C)$ consists of triples of endomorphisms acting equally on $C$ in the three modes. It is a commutative unital algebra. To see commutativity, move two operations on the first mode to different spare modes, where they commute. More explicitly, for triples $f,g$,
$$
 f_1g_1 C=f_1g_2 C=g_2f_1 C=g_2f_3 C=f_3g_2 C=f_3g_1 C=g_1f_1 C.
$$
Full support implies equality of the operators. The same calculation in each mode also gives closure under products by moving both operations to the same other mode in reverse order. Centroids are preserved under tensor isomorphism by conjugation and commute with field extension by linear algebra.

Let $Z$ be the finite $\Gamma$-set of primitive idempotents of $D(C)\otimes k_s$. These are the identities of the local factors of a finite-dimensional commutative algebra. For $z\in Z$ let $\Gamma_z$ denote its stabilizer.

**Criterion.** The conversion holds for some positive $a$ if and only if
$$
 X|_{\Gamma_z}\simeq Y|_{\Gamma_z}\qquad\text{for every }z\in Z.
$$
In that case it holds for every positive $a$.

Over $k_s$ the multiplication tensor splits into scalar diagonal blocks indexed by $X$. The centroid of a direct sum of full-support three-tensors is the product of their centroids. An off-diagonal map from block $i$ to $j$ on the first mode contributes at labels $(j,i,i)$, impossible for a second-mode action. Full support kills that map, and likewise the others. Thus a conversion implies an isomorphism of $\Gamma$-sets
$$
 X^a\times Z\simeq Y^a\times Z.
$$
For any subgroup $H\le\Gamma_z$, count its fixed points. The factor $|Z^H|$ is positive. Cancelling it and taking the positive integer power function's inverse on nonnegative values gives $|X^H|=|Y^H|$.


These counts determine the restricted sets. Pass to a finite group acting on both and subtract common transitive orbits. A stabilizer of largest order still present fixes points only on remaining orbits of its own type, contradicting equality of counts. This is the fixed-point argument for the table of marks.

Conversely split $C$ according to its centroid idempotents. Mixed blocks vanish by moving an idempotent from one mode to another. Each block is nonzero in all three modes by full support and faithfulness. Choose an equivariant bijection from $X$ to $Y$ for the stabilizer of one representative in each orbit of $Z$. Transport it by Galois action to every element of that orbit. The choice is well defined by stabilizer equivariance. On the block of $z$, permute the copies according to that bijection, acting identically on the underlying block spaces. Apply the same permutation in all modes, coordinatewise for powers. These maps are $\Gamma$-equivariant, hence defined over $k$ by taking matrices in bases over $k$. This proves sufficiency.

### Minimum size and the normal closure

Choose a finite common Galois splitting field $L$ for $A,B$ with group $G$. The minimum in all three modes at once is
$$
 \min\{[G:H]\mid H\le G,\ X|_H\simeq Y|_H\}.
$$
Indeed each orbit of $Z$ costs at least its size in every mode. Its size is at least the index of the image of a stabilizer in $G$. Conversely $M_{L^H}$ has precisely the coset set $G/H$ as its geometric centroid blocks, by diagonalization over $k_s$. The same proof works for a list of separate tasks with one catalyst by imposing every restricted-set test on the same $H$.

For $A=k^d$ and $B$ a separable field of degree $d$, $H$ must act trivially on every embedding. The cost is the degree of the normal closure, which can reach $d!$ for a full symmetric Galois group. This differs from the degree needed to obtain just one embedding. The formula also applies to products of fields.


## 2. Converting a graph into a pair of orders

Choose distinct primes $p_i\equiv1\bmod 8$ so that for each edge $ij$ the two primes are squares modulo one another. Section 5 gives the algorithm. Let $O_i$ be the ring of integers of $\mathbb Q(\sqrt{p_i})$, and use subscripts $ij$ for the quadratic field with radicand $p_i p_j$. For each edge take the following two rings of rank six over $\mathbb Z$.
$$
 A_e=(O_i\otimes O_j)\times\mathbb Z\times\mathbb Z,\qquad
 B_e=O_i\times O_j\times O_{ij}.
$$
Take the direct products over the edges and their multiplication tensors. Use the bases $1,(1+\sqrt d)/2$ on each quadratic ring and their tensor products. The multiplication table uses $\omega^2=\omega+(d-1)/4$. All entries are integral. The tensor order $O_i\otimes O_j$ is the full biquadratic ring of integers. Indeed at every prime at least one quadratic order is étale by the coprime discriminants. Base change by it leaves the other maximal order a product of unramified extensions of complete discrete valuation rings, hence normal.

The splitting group is $G=\mathbb F_2^V$ by independent prime square classes. To see independence gives the full degree, induct on the primes. Any square root of a rational in the preceding field is an eigenvector for all sign changes, so is proportional to a single squarefree monomial in the earlier roots. The next prime has odd valuation at a new place and cannot have such a root.

On an edge the action factors through the two vertex coordinates, a Klein four group. The first set is the regular orbit and two singletons. The second consists of the three two-element orbits for the three nonzero characters. This is the classical Klein four relation of permutation characters. Their fixed point counts agree on every proper subgroup, with six at the identity and two at each subgroup of order two. For the whole Klein group the counts are two and zero.


At an odd prime outside the edge pair the two quadratic fields are unramified locally, so the local action is cyclic. At either vertex prime the other field splits by the residue assumption and Hensel lifting. Both split at two by the congruence modulo eight and at infinity by positivity. Thus the two sets are isomorphic under every local Galois action. Equivariantly permuting factors over a splitting field gives isomorphic local algebras. Their rings of integers agree under these isomorphisms, proving the integral local statement. Reduction modulo prime powers, the Chinese remainder theorem and extension from the prime subring give the finite-ring assertion.

## 3. The exact rational optimum

For any subgroup $H\le G$ the difference $|X^H|-|Y^H|$ is twice the number of edges on which $H$ projects surjectively. Hence the restricted sets agree if and only if no edge has full projection. Necessity follows by the counts. Sufficiency follows edge by edge by the proper-subgroup calculation.

Take a matrix whose rows are a basis of $H$. Any set of $\dim H$ independent columns is an independent vertex set because two independent columns give full projection on their pair. Conversely any independent vertex set supports the full coordinate subspace on those vertices, which passes all edge tests. Therefore the largest possible dimension is the independence number, $|V|-\tau$. Section 1 gives cost $2^\tau$ for every positive power.

## 4. The integral obstruction and its exact repair

Let $R$ be $\mathbb Z$ with any set of primes inverted. All catalysts here are nonzero tensors on finite free modules. First we show that a one-way restriction would be an isomorphism on saturated supports. Saturate each rational support by intersecting with the ambient lattice. These submodules split over the principal ideal domain $R$, and the original tensor lies in their product by choosing adapted bases. The maps on the supports are square and rationally invertible. Their restrictions have entries in $R$ since they preserve the rational supports and send lattice points to lattice points. The saturated supports of a product with a full-support rational factor are the full lattices of that factor tensored with the saturated supports of the other.


Every mode flattening of a multiplication tensor here has a one-sided inverse over $R$, by inserting the unit or evaluating at it. Hence its matrix is equivalent to an identity padded with zeros. On tensoring with a catalyst, the maximal minors of a given flattening on both sides generate the same nonzero ideal, since both matrices are equivalent up to permutations and invertible changes to the same repeated catalyst flattening with zeros. Under restriction these minors become combinations of the old maximal minors multiplied by the determinant of the map on that mode, by Cauchy–Binet. Equality of ideals forces this determinant to be a unit. This applies in all three modes, also at every power.

Write $D$ for the centroid of the catalyst on its saturated supports. This is a finite free commutative unital $R$-algebra, by the argument of Section 1 over the fraction field and the defining integral equations. For a commutative finite free algebra $U$ with unit we have
$$
 D(M_U\otimes C)= U\otimes_R D .
$$
Indeed $U$ acts in the centroid by multiplication on the output and transpose multiplication on the inputs. All centroid endomorphisms commute with this action. An endomorphism commuting with $U$ on the regular module is multiplication by its value at one, and on the dual the same assertion follows by transpose. Writing the three operators as matrices of such endomorphisms in catalyst bases and expanding coefficients in an $R$-basis of $U$, the centroid identities hold coefficient by coefficient. This is because the tensors obtained from $M_U$ by output multiplication by the basis elements are independent, as evaluation at $(1,1)$ shows. This proves the formula, including the algebra structure.

A restriction would therefore imply an isomorphism
$$
 A^{\otimes a}\otimes_R D\simeq B^{\otimes a}\otimes_R D
$$
after extension of the orders to $R$. We now give a multiplicative invariant that rules this out when both primes of any edge survive.


For each uninverted prime $p$, fix a place of $\overline{\mathbb Q}$ over $p$. For a nonzero finite free commutative unital $R$-algebra $U$ use the finite nonempty set of homomorphisms $x:U\to\overline{\mathbb Q}$ over $R$. Its elements reduce into $\overline{\mathbb F}_p$ by integrality. Let $c_p(x)$ count homomorphisms having that same reduction. For two uninverted primes define
$$
 J_{p,q}(U)=\sum_x c_p(x)c_q(x).
$$
It is a positive integer, additive on ring products and multiplicative on tensor products. Indeed homomorphisms from a tensor product are pairs, and reduction agrees exactly when it agrees on both components. Nilpotents cause no issue. Thus existence of a catalyst would imply $J_{p,q}(A)=J_{p,q}(B)$ after cancelling the positive factor from $D$ and taking roots.

Take $p=p_i,q=p_j$ on an edge. For a quadratic order the two embeddings have the same reduction exactly at primes dividing its discriminant, by the difference of the two generator values. On the selected edge the totals are
$$
 J_{p,q}(A_e)=4\cdot2\cdot2+2=18,\qquad
 J_{p,q}(B_e)=2\cdot2+2\cdot2+2\cdot4=16.
$$
On an edge containing just one of the two vertices the totals are both ten, and on a disjoint edge both six. The difference survives summation. This proves necessity of a vertex cover, including impossibility over the integers.

Conversely suppose the inverted vertices contain a cover $S$. Use the catalyst given by multiplication on $E=\bigotimes_{i\in S}(O_i\otimes R)$. This is a finite étale $R$-algebra. On each edge choose an endpoint $i\in S$. Over $E$ its quadratic algebra splits into two copies of $E$, since the generator roots differ by a unit. The algebra for $ij$ becomes isomorphic to that for $j$, by sending

$$
 \omega_{ij}\longmapsto\sqrt{p_i}\,\omega_j+(1-\sqrt{p_i})/2 .
$$
The constant term is $1-\omega_i$ and the linear coefficient is a unit. The quadratic relation follows directly. Thus both base-changed algebras are two copies of the $j$ algebra and two copies of $E$ on this edge. The resulting algebra isomorphism gives the catalytic tensor isomorphism over $R$ because multiplication of a tensor product is grouped tensor multiplication. The same catalyst can be reused at every positive power.

For one edge, the primes 13 and 17 also work. At two the second splits and the first is unramified. We have $17\equiv4\bmod13$ and $13\equiv8^2\bmod17$. The tensors have format $6\times6\times6$, cost two over $\mathbb Q$, and become catalytically isomorphic on inverting either prime.

### Exact size when only some primes are inverted

Let $S$ be the vertices with inverted primes. Assume $S$ contains a cover. Then the simultaneous minimum of the three catalyst ranks is
$$
 2^{\tau_S},\qquad \tau_S=\min\{|U|\mid U\subseteq S,\ U\text{ covers all edges}\}.
$$
The construction just given, applied to a smallest allowed cover, proves the upper bound. In particular the choice of which primes to invert can affect cost even among localizations permitting conversion.

For necessity combine a single reduction with a Galois fixed-point count. For any $\gamma\in\operatorname{Gal}(\overline{\mathbb Q}/\mathbb Q)$ and uninverted $p$ define
$$
 J_{p,\gamma}(U)=\sum_{x\,\mid\,\gamma x=x} c_p(x).
$$
It is still additive on ring products and multiplicative on tensor products by the same pair argument. The chosen reduction need not be Galois invariant since an algebra isomorphism induces a bijection preserving both the fixed set and the reduction relation separately.

Pick any geometric homomorphism of $D$ and let $H\le G$ be the image of its stabilizer. Such homomorphisms are precisely the geometric centroid blocks of Section 1, since the centroid equations over $R$ commute with passage to the rational field and each geometric local factor has one residue map. Every $\gamma$ in the stabilizer has $J_{p,\gamma}(D)>0$, so the two orders must have equal $J_{p,\gamma}$ by cancellation at the given power.

For $i\notin S$ take $p=p_i$. An edge not incident with $i$ contributes no difference since all reduction classes have size one there and cyclic fixed counts agree. On an incident edge $ij$, if $\gamma$ flips the $j$ root, only the two singleton points are fixed on the first side. On the second side the fixed pair belongs to $O_i$ or $O_{ij}$, both ramified at $p_i$. The two weighted totals are therefore two and four. If $\gamma$ flips only the $i$ root, both totals are two. If it flips neither, both are ten. Hence all differences have the same sign, and equality forces the $j$ coordinate to vanish on $H$ for every neighbor of an uninverted vertex.

By Section 3 any maximal family of independent columns of a basis matrix for $H$ is an independent vertex set. It can include no neighbor of an uninverted vertex. Adjoin all uninverted vertices to that independent set. They are mutually nonadjacent by the cover hypothesis. Its complement is an allowed cover of size at most $|V|-\dim H$. Thus $[G:H]\ge2^{\tau_S}$. The orbit bound of Section 1 now proves the lower bound in every mode.

For example on a star with $b\ge2$ leaves, inverting just the center prime gives cost two. Inverting every leaf prime but leaving the center prime uninverted gives cost $2^b$.


## 5. Polynomial construction for graphs of bounded degree

Number the vertices from one to $v$. Greedily color with at most four colors for maximum degree three. Process entire color classes in order. Take a power of two $Q$ with $8v+1<Q\le 2(8v+1)$. For vertex $i$ select the least prime satisfying
$$
 p_i\equiv1+8i\bmod Q,\qquad p_i\equiv1\bmod p_j
$$
for all earlier neighbors $j$. The residue class is coprime to the product modulus and the distinct first residues prevent repeats. Quadratic reciprocity gives both square conditions. By [Linnik's theorem, for example Matomäki, Merikoski and Teräväinen](https://arxiv.org/abs/2401.17570), the least prime is polynomially bounded in the modulus. Each modulus uses at most three prior primes, and there are only four stages, so even trial division and sequential search are polynomial in $v$. The exponents in this argument are large. It is a complexity bound.


Now apply hardness of [minimum vertex cover on cubic graphs, Alimonti and Kann](https://doi.org/10.1016/S0304-3975(98)00158-3). A cover bound $b$ with $0\le b\le v$ maps to the binary dimension bound $2^b$, or to $b$ inverted primes. The reduction requires no search for an arbitrary catalyst. It proves hardness, with no assertion of NP membership for unrestricted tensor inputs.

## Context and scope

The passage from étale algebras to finite Galois sets and restriction to decomposition groups is classical. See [Andrew V. Sutherland on stronger arithmetic equivalence](https://arxiv.org/abs/2104.01956) for the local comparison. The Klein four permutation relation is used here as a known identity. The extra conclusions concern arbitrary tensor catalysts, their exact size at all powers, and the simultaneous reduction invariant at two primes. The orders used in the graph construction are products. These examples do not assert the same obstruction for a pair of number fields.
