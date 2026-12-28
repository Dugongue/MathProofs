# Exact local genera with a prescribed splitting extension

Let $E/K$ be a finite Galois extension of global fields with group $G$. For $H\le G$ write $T_H=\mathbf Z[G/H]$. Use the additive category of finite permutation lattices with **all** integral $G$-linear maps. Let $F$ be an additive contravariant functor from this category to finite abelian groups killed by a fixed $m\ge2$. This is the permutation-module description of cohomological Mackey functors.

Call a subgroup local if it is contained in a conjugate of a decomposition group of $E/K$. Include the archimedean places. In particular all cyclic subgroups are local by Chebotarev.

**Theorem 1.** The following conditions are equivalent.

1. $F(T_H)=0$ for every local $H$.
2. There is a finite commutative étale group scheme $A$ killed by $m$, split by $E$, with
$$
F(T_H)\simeq\Sha^1(E^H,A)
$$
naturally for all permutation-lattice morphisms, where $\Sha^1$ denotes the kernel of restriction to all completions.
3. There is one concise absolutely indecomposable three-tensor in consecutive dimensions whose full special-linear stabilizer is such an $A$, whose ordinary stabilizer is the product with the scalar torus, and whose based everywhere locally equivalent classes over the intermediate fields give exactly $F$ under both equivalences.

In the tensor formulation the additive structures and transfers are those of the stabilizer cocycles, with the given tensor as base. The result concerns entire genera. No auxiliary splitting extension is added. For the construction below one has the stronger formula
$$
\Sha^1(B,A)\simeq F(T_J),\qquad J=\operatorname{Gal}(E/(E\cap B))
$$
for every finite extension $B/K$ in a common algebraic closure, compatibly with restrictions. Thus enlarging the base without changing its intersection with $E$ introduces no new locally trivial classes for these examples.

## 1. Necessity and the functor

Write $M=A(E)$. A locally trivial class over $E^H$ becomes trivial over $E$. Indeed over the splitting field a cocycle is a homomorphism to a finite abelian group, and local triviality kills it by Chebotarev in the extension cut out by the homomorphism. Inflation therefore identifies the genus with the subgroup of $H^1(H,M)$ trivial on every $H\cap gD_vg^{-1}$, for decomposition groups $D_v$ of $E/K$. This follows by inflation-restriction globally and injectivity of inflation locally. In particular a local $H$ gives zero.

The functoriality can be seen by applying $H^1(G,\operatorname{Hom}_{\mathbf Z}(T,M))$ to permutation lattices $T$ and taking the kernel of restriction to every $D_v$. On $T_H$ Shapiro's lemma gives the preceding description, since restriction of the permutation basis to $D_v$ splits into orbits with precisely the indicated stabilizers up to conjugacy. Maps of lattices commute with this kernel construction. This also specifies the meaning of naturality beyond subgroup inclusions.

## 2. Presenting the functor

Choose finite permutation lattices $P_0,P_1$ and a presentation
$$
\operatorname{Hom}_G(-,P_1)\xrightarrow{u_*}
\operatorname{Hom}_G(-,P_0)\longrightarrow F\longrightarrow0 .
$$
For existence, take a copy of $T_H$ for each generator of $F(T_H)$ over one representative of each subgroup class. Yoneda gives the surjection. At each representative its kernel is a subgroup of a finite rank free abelian group, hence finitely generated. Repeat the construction for that kernel. Additivity extends exactness to every object. Evaluation at $T_1$ shows that $u:P_1\to P_0$ is onto, since $F(T_1)=0$.

Reduce modulo $m$, writing bars for reductions, and put $M=\ker(\bar u)$. This is an exact sequence
$$
0\longrightarrow M\longrightarrow\bar P_1\longrightarrow\bar P_0\longrightarrow0.
$$
For each $H$ the cokernel on $H$-invariants is exactly $F(T_H)$. Indeed orbit sums give integral bases and reduce to bases of the invariant modules even when $|H|$ is not invertible. Cokernels commute with reduction and $mF=0$. These identifications are natural for all lattice maps, by reducing the Hom presentation. Let $A$ be the étale group with module $M$, including when the field characteristic divides $m$.

## 3. Why the connecting image exhausts the genus

Let $B/K$ be finite and let $J$ be the image on $E$ of its absolute Galois group. Invariants in the sequence over $B$ are just $J$-invariants. The connecting map injects $F(T_J)$ into $H^1(B,A)$. At any completion the image subgroup is local, so the connecting image vanishes there by the same cokernel calculation. Conversely a locally trivial class maps to a locally trivial class for $\bar P_1$. A finite permutation module with constant coefficients $\mathbf Z/m$ has zero locally trivial first cohomology: decompose its basis into orbits and use Shapiro over the corresponding finite separable extensions, then Chebotarev on the constant-coefficient homomorphisms. This proves surjectivity onto the genus. Inseparable base extensions cause no change in this argument.

For intermediate fields the connecting maps are natural even on arbitrary integral permutation morphisms. Apply $\operatorname{Hom}_{\mathbf Z}(T,-)$ to the short exact sequence and take $G$-cohomology. The resulting connecting map on $T_H$ is the subgroup connecting map by Shapiro; inflation gives the absolute one. This proves the full assertion about maps.

Use *Small tensors for abelian Galois modules* to realize this $A$. Its stabilizer calculation and Hilbert 90 give the same classes under both actions and the same local kernels. For fixed $m$ and fixed $G$ the largest side is at most quadratic in the rank of $P_1$: the kernel module is a subgroup of $(\mathbf Z/m)^{\operatorname{rank} P_1}$ and needs at most that many generators. This completes the proof.

## 4. Which selected partitions are possible with abelian stabilizers?

Consider the partitions of *Prescribing equivalence over every intermediate field*. For a finite list of classes becoming equivalent over $E$, write $\Pi_H$ for their partition by equivalence over $E^H$. Assume conjugacy invariance, refinement under subgroup enlargement, and one block at the identity.

**Theorem 2.** For finite commutative étale special stabilizers split by $E$ the additional necessary and sufficient condition is
$$
\Pi_H=\bigwedge_{p\mid |H|}\Pi_{S_p(H)},
$$
where the meet means agreement at every chosen Sylow subgroup. If the exponent must divide $m$, use only primes dividing $m$ as well as $|H|$, with the empty meet universal. The same partition rule then holds over every extension by taking its image in $G$. To require a single local genus, impose one block on every decomposition group.

Indeed differences of the selected classes inflate from $H^1(G,M)$ since the classes agree over $E$. A restricted difference is zero if and only if its restrictions to the relevant Sylow subgroups are zero. Restriction followed by corestriction multiplies by the subgroup index, and $H^1(H,M)$ is killed by $|H|$ and by any exponent of $M$. This proves necessity and explains the prime filter.

For sufficiency take one representative $P$ of each nontrivial $p$-subgroup class for the allowed primes. Over $\mathbf F_p$ use the surjection
$$
\bigoplus_{L\text{ maximal proper in }P}\mathbf F_p[G/L]
\longrightarrow \mathbf F_p[G/P]
$$
induced by the projections of sets. In the first cohomology of its kernel take the connecting class of the sum of all basis elements of the target. Its restriction to $H$ vanishes exactly when $H$ contains no conjugate of $P$.

To prove this, on each $H$-orbit of the target basis choose a representative $gP$. An invariant lift of the orbit sum exists precisely when the stabilizer of $gP$ has an orbit of size prime to $p$ in the fiber. Indeed the coefficient of $gP$ in the image of a source orbit sum is that fiber orbit size. The stabilizer conjugated into $P$ is $g^{-1}Hg\cap P$. If proper it lies in a maximal proper subgroup and fixes a point of the fiber. If it is all of $P$, every orbit there has size divisible by $p$. This proves the test.

For each $P$ label the blocks of $\Pi_P$ by distinct vectors over $\mathbf F_p$, using as many coordinates as needed. In separate copies of the kernel take the indicated multiples of its connecting class. Sum these modules and classes over the representatives. Two entries agree on $H$ precisely when their codes agree on all allowed prime-power subgroups inside $H$, which is equivalent to the stated meet by refinement. Inflation remains injective over each extension for its image subgroup. Realize the direct sum by the tensor theorem and use its cohomological orbit bijection. The zero module covers the constant case.

In particular when $G$ is a $p$-group all the unrestricted partition patterns are realized already with elementary abelian stabilizers. In contrast, for a group of non-prime-power order the two-object pattern separating only at $G$ cannot be realized with a commutative stabilizer split by $E$. It is realized by the permutation construction. This separates the roles of commutative and general finite stabilizers.

## Background

The presentation argument uses the permutation-module method for cohomological Mackey functors, as in T. Yoshida, *On G-functors. II. Hecke operators and G-functors*, and the results on permutation presentations in *Stabilizer quotients, sparse tensor rank, and curve companions*. We give the argument for the prescribed splitting extension and its base changes explicitly. For Galois cohomology see J.-P. Serre, *Galois Cohomology*. Transfer here is a cohomological operation on based classes. It need not be a map on raw tensor coordinates.
