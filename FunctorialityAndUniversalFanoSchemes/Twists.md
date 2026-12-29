# Prescribing the fields over which smooth hypersurfaces become isomorphic

Let $\Gamma$ be a finite group, $I$ a finite index set and $\Pi_D$ a partition of $I$ for each subgroup $D\le\Gamma$. Call a system of partitions compatible if

* $\Pi_1$ has just one block,
* conjugate subgroups have equal partitions,
* $\Pi_D$ refines $\Pi_J$ whenever $J\le D$.

Let $L/K$ be a finite Galois extension with group $\Gamma$ in characteristic $p$. For any field extension $E/K$ write $D_E$ for the image of the absolute Galois group of $E$ on a chosen copy of $L$ in a separable closure of $E$. It is defined up to conjugacy. Equivalently use a connected component of the base change of the Galois torsor.

## 1. A realization theorem

**Theorem.** Assume the [earlier whole-plane and comparison construction](../SimultaneousPlaneSchemesAndTensorIsomorphism/README.md). Given any compatible system, any projective scheme $Z/\mathbb F_p$ including nilpotents, and any fixed ordered tensor format over a finite field $k/\mathbb F_p$, there exist smooth degree-$p+1$ Fano hypersurfaces $X_{T,i}$ over $K$ with the following properties for one common sufficiently large $r$.

$$
 \begin{aligned}
 F_{r-1}(X_{T,i})&\simeq Z_K,\\
 (X_{T,i})_E\simeq (X_{T',j})_E
   &\iff T\simeq_k T'\quad\text{and}\quad i\sim_{\Pi_{D_E}}j .
 \end{aligned}                                                   \tag{1}
$$

The second line is for **abstract** isomorphisms and every extension $E/K$. The first line prescribes the whole scheme of planes, with no incidence restriction. In particular one can use cubics in characteristic two. We make no claim that all twists are rational.

For fixed $T$ compatibility is necessary when the forms become isomorphic over $L$ and their equivalence relations are recorded over $L^D$. Indeed base change preserves isomorphisms and conjugation identifies the intermediate fields over $K$. The theorem gives sufficiency with the additional requirement that the same rule work over all $E$.

## 2. Simultaneous finite sets

Use the marks of a finite $\Gamma$-set, namely the numbers of points fixed by each subgroup. On conjugacy classes of subgroups the matrix of marks of the transitive sets $\Gamma/H$ is triangular after ordering by size. Its diagonal is $|N_\Gamma(H):H|$. It is therefore invertible over the rationals. For background see [Bartel and Dokchitser](https://arxiv.org/abs/1103.2047) and the [earlier finite-action and curve notes](../ArbitraryArityFrobeniusBlindnessCurvesBrauerManinAndMixedUnipotentHierarchy/README.md).

Assign each block of $\Pi_D$ a distinct integer label within this partition, identically for conjugate subgroups. Give $i$ its vector of labels over the subgroup classes. Invert the mark matrix, clear denominators by one common positive integer, and add one common vector of transitive multiplicities large enough that all multiplicities become nonnegative. The resulting genuine sets $\Omega_i$ have the same cardinality $N$ by the mark at $1$. Add a common fixed point if necessary. Write $\rho_i\colon\Gamma\to S_N$ for their actions. Then
$$
                 \Omega_i|_D\simeq\Omega_j|_D
                  \iff i\sim_{\Pi_D}j .                           \tag{2}
$$
Indeed the $D$-mark is necessary. If it agrees then by refinement all marks for subgroups of $D$ agree, which suffices by the mark matrix for $D$. These arguments also cover actions with kernel.

## 3. Realizing the comparison and descending it

Use two separately named parts of the earlier [diagram construction](../SimultaneousPlaneSchemesAndTensorIsomorphism/comparison.md). In one encode $T$ by restriction of scalars and the finite-field marking there. In the other use the algebra $\mathbb F_p^N$ with coordinatewise multiplication. On geometric field points its automorphisms permute the primitive coordinate idempotents. With names kept separate, the decoded comparison set is
$$
                         \operatorname{Iso}_k(T,T')\times S_N .
$$
In particular the target of decoding is constant with respect to the Galois action. The [whole-plane construction](../SimultaneousPlaneSchemesAndTensorIsomorphism/planes.md) and [transport proof, Sections 1–2](../SimultaneousPlaneSchemesAndTensorIsomorphism/transport.md) give a hypersurface $X_T$ with $F_{r-1}(X_T)=Z$, a composition-compatible decoder, and a section. We use the version with all vectors of the comparison space as labels. The lifts permute these labels in the special blocks, preserve the actual polynomial and fix $Z$ as a scheme. In particular restriction to the $S_N$ factor gives an honest linear action $s_T$ in the ambient vector space. Abstract isomorphisms are covered by the hyperplane-class argument of the comparison proof. No assertion on the entire automorphism group scheme is needed.

Twist $X_T$ along $L/K$ by $s_T\rho_i$. Linear descent gives a vector space over $K$, hence an ordinary projective space, and the polynomial descends. Smoothness, degree and the Fano property persist. Formation of the plane scheme commutes with base change and its descent datum is trivial on $Z$. An isomorphism over $E$ becomes a geometric comparison $g$ satisfying
$$
                  g\,s_T(\rho_i(\sigma))=
                s_{T'}(\rho_j(\sigma))\,\sigma(g)
$$
for each Galois element $\sigma$, using its image in $D_E$. Applying the decoder forces an original tensor comparison and a conjugator between the actions restricted to $D_E$. Conversely the constant section of such a pair satisfies the displayed equation. Galois descent and (2) give (1), without a lifting problem in the unknown kernel.

For a finite étale $\Gamma$-torsor over a smooth projective curve $C$, the same descent gives smooth projective hypersurface families in projective bundles over $C$, with plane scheme $Z\times C$. Their generic fibers have everywhere good reduction. If all cyclic partitions are indiscrete, then for fixed $T$ all the forms are isomorphic over every completed local ring using the cyclic residue decomposition group and the lifted conjugator. This gives the same zeta function for every closed fiber and for the total spaces. Geometrically connected torsors as in [the orthogonal construction](Excursions.md) keep the full image under every extension of constants. Distinct global classes therefore persist after every constant extension.

## 4. Matching an excursion threshold exactly

Use the very same $\Gamma=\mathbb F_5^d\rtimes\{\pm1\}$ and everywhere unramified torsor as in [the excursion theorem](Excursions.md), and put $V=\mathbb F_5^d$. Take two indices, identified at $D$ exactly when $D$ does not contain $V$. This prescription is compatible.

**Corollary.** For any $E/K$ the two twists for a fixed $T$ are isomorphic over $E$ if and only if the two oriented parameters restricted to the absolute Galois group of $E$ are special orthogonally conjugate. Both conditions hold exactly when $V\nsubseteq D_E$. The least finite extension degree giving isomorphism is five.

Indeed if $D$ contains $V$, its orthogonal centralizer has only determinant-one elements by the distinct character lines. Otherwise choose a nontrivial additive character trivial on $D\cap V$. On its paired two-space the translation subgroup acts trivially, and all elements of negative sign, if present, induce the same reflection. Use that reflection on this summand and identity elsewhere, or a line interchange if the sign is always positive. This is a determinant-minus-one isometry centralizing $D$, as required. Finally every subgroup failing to contain $V$ has index divisible by five, and a hyperplane extended by inversion has index five. For a finite extension the degree is a multiple of the image index, since the corresponding fixed subfield embeds into the extension.

For any tuple one can also take the fixed field of the subgroup generated by its images. Every tuple of fewer than $d$ elements identifies the twists, while $d$ basis translations distinguish them. This is a bridge between two comparison problems on the same Galois quotient. It does not identify the cohomology of the unmarked hypersurface with the oriented parameter.

## 5. Exact label cost in the elementary abelian case

Let $\Gamma=\mathbb F_s^d$ for a prime $s$, $d\ge2$. Suppose $m\ge2$ distinct $\Gamma$-sets of equal size are pairwise isomorphic on every proper subgroup. The least possible common permutation degree is
$$
                          (m-1)s\prod_{j=1}^{d-1}(1+s^j).
$$
Here the minimum concerns the finite sets, without a claim about hypersurface dimensions.

In fact all differences lie in the one-dimensional rational kernel of the proper marks. The element with top mark $s$ and all other marks zero has coefficient
$$
                   s\,(-1)^c s^{c(c-1)/2-c}
$$
on $\Gamma/H$ for codimension $c$. This follows by Möbius inversion on the subspace lattice, whose Möbius number is $(-1)^c s^{\binom c2}$ by the finite binomial identity. The coefficients are integral and primitive by $c=1$. Thus the differences are integer multiples. The positive and negative parts have the same degree because the mark at the trivial group vanishes. Their combined degree is
$$
                 s\sum_c {d\brack c}_s s^{\binom c2}
                      =s\prod_{j=0}^{d-1}(1+s^j).
$$
The two extreme sets along this integral line differ by at least $m-1$ primitive steps, giving the lower bound by nonnegativity. The mixtures of $i$ positive and $m-1-i$ negative parts for $0\le i<m$ attain it. Each pair of corresponding twists becomes isomorphic over every degree-$s$ intermediate field of the cover and remains distinct over every extension of degree prime to $s$.
