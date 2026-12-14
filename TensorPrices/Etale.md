# Catalysts for two finite étale algebras

Let $B,D$ be finite étale algebras of the same positive dimension over an arbitrary field $k$. Fix a finite Galois extension $L/k$ splitting both, write $G=\operatorname{Gal}(L/k)$ and put
$$
 \Omega=\operatorname{Hom}_{k\text{-alg}}(B,L),\qquad
 \Psi=\operatorname{Hom}_{k\text{-alg}}(D,L).
$$
Call a subgroup $H\le G$ admissible if the two sets are isomorphic as $H$-sets. By the [classification of étale schemes over a field](https://stacks.math.columbia.edu/tag/03QR), this means $B,D$ become isomorphic over $L^H$. The trivial subgroup is always admissible.

## Theorem

Let $C$ be a nonzero tensor, and write its [centroid on concise supports](Centroid.md) as a product of local algebras $Z(C)=\prod_i Z_i$. Write $K_i$ for the residue field of $Z_i$, choosing an embedding into an algebraic closure of $k$. Regard
$$
 H_i=\operatorname{Gal}(L K_i/K_i)
$$
as a subgroup of $G$ by restriction. Embedding choices only change conjugacy classes. The following conditions are equivalent.

1. For some $n\ge1$ there is a restriction
$$
 M_B^{\otimes n}\otimes C\longrightarrow M_D^{\otimes n}\otimes C.
$$
2. Every $H_i$ is admissible.
3. $B\otimes K_i\simeq D\otimes K_i$ as $K_i$-algebras for every $i$.
4. $M_B\otimes C$ and $M_D\otimes C$ are isomorphic on their concise supports.

The simultaneous minimum of the three catalyst mode ranks is
$$
 \min_{H\text{ admissible}} [G:H].                             \tag{1}
$$
Every working catalyst restricts to a working multiplication tensor $M_{L^H}$ for an admissible $H$.

### Necessity

The source and target in condition 1 have equal mode ranks. The restriction induces an isomorphism on concise supports. By the product rule for centroids proved in [Centroid.md](Centroid.md),
$$
 B^{\otimes n}\otimes Z(C)\simeq D^{\otimes n}\otimes Z(C).
$$
Apply $\operatorname{Hom}_{k\text{-alg}}(-,\bar k)$, with $\bar k$ an algebraic closure. Since maps from a tensor product into a commutative field correspond to arbitrary pairs of maps, one obtains
$$
 \Omega^n\times\Theta\simeq\Psi^n\times\Theta,\qquad
 \Theta=\operatorname{Hom}_{k\text{-alg}}(Z(C),\bar k)
$$
as sets with the action of $\operatorname{Aut}(\bar k/k)$. The set $\Theta$ sees the residue fields, including any inseparability, and forgets nilpotents.

Fix $i$. For each subgroup $J\le H_i$, take the inverse image of $J$ in $\operatorname{Aut}(\bar k/K_i)$. Its image in $G$ is exactly $J$ by extension of field automorphisms. This group fixes the chosen element of $\Theta$ induced by $Z_i\to K_i$. Counting its fixed points in the two products permits cancellation of the positive factor from $\Theta$, giving $|\Omega^J|^n=|\Psi^J|^n$. Hence $|\Omega^J|=|\Psi^J|$ for every such $J$.

These fixed-point counts determine an $H_i$-set. To recover orbit multiplicities, descend in order of subgroup size, working up to conjugacy. A transitive orbit with stabilizer $U$ contributes to the $J$-fixed points only if some conjugate of $U$ contains $J$. After removing all larger stabilizers, the only contribution is from stabilizers conjugate to $J$. Each such orbit contributes $|N_{H_i}(J)|/|J|$ fixed points. This determines all orbit multiplicities and proves condition 2. Conditions 2 and 3 are equivalent by the same finite Galois correspondence applied over $K_i$ with splitting field $L K_i$.

### Sufficiency and optimal size

The field $E_i=L^{H_i}$ is a subfield of $K_i$, by taking fixed elements in the Galois extension $L K_i/K_i$. Since $E_i/k$ is separable, this inclusion lifts to a unital map $E_i\to Z_i$ by the simple-root lifting argument in [Centroid.md](Centroid.md).

Let $e_i$ be the centroid idempotents for this product. They decompose each mode into summands. Applying two different idempotents in different modes annihilates $C$, because both actions can be moved into a common mode. Consequently $C=\bigoplus_i C_i$ with all $C_i$ nonzero by faithfulness. The action of $Z_i$ on $C_i$ puts $E_i$ in its centroid. Isomorphisms $B\otimes E_i\simeq D\otimes E_i$ now give $M_B\otimes C_i\simeq M_D\otimes C_i$ by replacing field coefficients by centroid operators, exactly as in Section 3 of [Centroid.md](Centroid.md). Combining the blocks proves condition 4. Reuse of the same catalyst gives condition 1 in every power.

By projection and the field extraction in [Centroid.md](Centroid.md), $C\to C_i\to M_{E_i}$. Conversely, for every admissible $H$, $M_{L^H}$ works by the centroid action and has mode ranks $[G:H]$. This proves (1). In particular all ordinary spectral points agree on $M_B$ and $M_D$ even if there is no admissible subgroup of index one.

## Realizing all subgroup tests

The admissible subgroups always form a conjugacy-invariant family closed under passage to subgroups and containing the trivial subgroup. Conversely **every such family** $\mathcal F$ occurs for a pair of finite étale algebras split by the specified $L$.

Indeed the fixed-point matrix, with rows indexed by subgroups up to conjugacy and columns indexed by transitive sets $G/U$, is triangular after ordering by size, with nonzero diagonal as in the proof above. Solve over $\mathbb Q$ for a formal difference of sets with fixed-point count zero on $\mathcal F$ and one elsewhere. Clear denominators and separate the positive and negative orbit multiplicities to obtain actual sets $\Omega,\Psi$. Add a common trivial orbit if necessary. They have equal positive size because the trivial subgroup belongs to $\mathcal F$. The restricted sets are isomorphic over each $H\in\mathcal F$ since their counts agree at every subgroup of $H$. For $H\notin\mathcal F$ the count at $H$ itself differs. Taking the finite étale algebras corresponding to the two sets proves the claim.

**Consequence for witnesses.** Given any geometrically nonempty finite étale $k$-scheme $X$, choose $L$ splitting it. Use the family of subgroups fixing at least one point of $X(L)$. The resulting two multiplication tensors then satisfy, for every nonzero three-factor tensor $C$ and every $n\ge1$,
$$
 M_B^{\otimes n}\otimes C\ \longrightarrow\
 M_D^{\otimes n}\otimes C
 \quad\Longleftrightarrow\quad X(Z(C))\ne\varnothing.
$$
Indeed the fixed-point test at $H_i$ says exactly that $X(K_i)$ is nonempty. A residue point lifts to $Z_i$ by lifting the corresponding separable field embedding as in the proof. Combine the local factors to get the result. Thus even for arbitrary catalysts the existence problem is a precise arithmetic point test in the centroid. Taking $C=M_A$ for any nonzero finite-dimensional commutative $k$-algebra $A$ gives the point test on $A$ itself. The two tensors have equal spectral values even when the original scheme has no rational point. This construction uses the full subgroup lattice. It gives no polynomial size guarantee.

## An everywhere local isomorphism with no global isomorphism at any power

Take $k=\mathbb Q$ and $L=\mathbb Q(\sqrt{13},\sqrt{17})$ with group $G$ of order four and exponent two. Form the two six-dimensional étale algebras
$$
 B=L\times\mathbb Q\times\mathbb Q,\qquad
 D=\mathbb Q(\sqrt{13})\times\mathbb Q(\sqrt{17})\times\mathbb Q(\sqrt{221}).
$$
The example uses the classical relation for the Klein four group, in the setting of [Bartel and Dokchitser on Brauer relations](https://ems.press/content/serial-article-files/32073#page=2). Their sets are the regular $G$-set plus two fixed points, and the disjoint union of the three coset sets of order-two subgroups. There are two global fixed points on the first side and none on the second. Each nonidentity element fixes two points on **both** sides. Thus every proper subgroup is admissible, and $G$ is not. The global comparison has the following features.

* No positive tensor power restricts to the corresponding power in either direction over $\mathbb Q$, by applying the theorem with the scalar catalyst.
* The simultaneous minimum in (1) is two. Multiplication in any of the three quadratic subfields works.
* The two tensors are isomorphic over $\mathbb R$ and every $\mathbb Q_p$. Indeed, over each of these fields the compositum of the two square-root extensions has degree at most two. Over $\mathbb R$ both numbers are positive. At $13$ the number $17$ is a square modulo $13$ and at $17$ the number $13$ is a square modulo $17$, using $2^2$ and $8^2$ respectively, so Hensel lifting applies. At $2$ use $17\equiv1\bmod 8$, which is a square in $\mathbb Z_2$ by successive lifting of odd squares. At any other odd prime both numbers are units and the unit square-class group has order two by the finite-field criterion and Hensel lifting. The local action on embeddings thus factors through an admissible subgroup. The étale algebras themselves become isomorphic and so do their multiplication tensors.

The last argument also gives isomorphisms modulo every positive integer for the integral multiplication tensors on the products of the rings of integers. Indeed a local algebra isomorphism preserves the elements integral over $\mathbb Z_p$, and the completion of a number field's ring of integers at $p$ is the product of the corresponding local integer rings. This follows by applying the Chinese remainder theorem to the powers of $p$ and passing to the inverse limit, using [Sutherland, Theorem 11.23](https://math.mit.edu/classes/18.785/2018fa/LectureNotes11.pdf#page=8) for the field decomposition. Reduce the resulting integral isomorphisms at prime powers and combine by the Chinese remainder theorem. These are separate local isomorphisms. Their existence imposes no compatibility with a global rational isomorphism.
