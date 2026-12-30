# A Cantor family of field characters on the comparison kernel

Retain the notation of [Manin's systems in the comparison kernel](../ManinComparisonKernel/README.md). Thus
$$
 R=K_0(\operatorname{Var}_{\mathbb Q}),\qquad \bar R=R/(\mathbb L),
$$
and $I$ is the common kernel of all completions of the constants, algebraic closure and the integral Chow motivic measure. Write $\bar I$ for its image in $\bar R$. For a field $K$ over $\mathbb Q$ let $\chi_K$ be the integer-valued ring character obtained by base change to $K$ and counting connected components having a $K$-point on smooth projective varieties. It kills $\mathbb L$. The blowup and product proof in the cited result works for every characteristic-zero field, including infinite algebraic extensions. In particular, a smooth connected component with a rational point is geometrically connected and the product of two such components contributes one.

**Theorem.** There is a Cantor space $P$ of pairwise nonisomorphic infinite algebraic extensions $K_x/\mathbb Q$, indexed by $x\in P$, such that evaluation gives surjective ring maps
$$
 R\longrightarrow C(P,\mathbb Z),\qquad
 \bar R\longrightarrow C(P,\mathbb Z),\qquad
 a\longmapsto (x\longmapsto\chi_{K_x}(a)).
$$
Here the integers are discrete, so the target is the ring of locally constant integer-valued functions. For every $k\ge1$ the restrictions to $I^k$ and $\bar I^k$ are still surjective. In fact the characteristic function of any clopen subset of $P$ is the image of a **single difference** in $I$ of smooth projective geometrically integral varieties with ample canonical bundles, isomorphic over every completion and with isomorphic integral Chow motives. The pair can be realized as full one-step extension schemes of two marks on a smooth rational cubic. The pair and cubic may depend on the clopen subset.

In particular, in every prime characteristic there are continuum many distinct maximal ideals of $R$ and of $\bar R$ whose contractions to every indicated ideal power still distinguish the points of $P$. Any prescribed finite list of rational places can be required to split completely throughout the defining towers. No integer-definition hypothesis is used.

## 1. A tree of extensions preserving one auxiliary curve

Fix the group data for two labels in [Exact companions, §§2–3](../ExactCompanions/README.md) with bound one. Denote its finite Galois splitting field by $M$ and the two coset schemes before twisting by $T_1,T_0$. Over $\mathbb Q$ a twist has a single fixed coset on the matching scheme and none on the other. Also fix the finite scheme $Z$ of [Towers, §2](../LinesAndFieldsOnCubics/Towers.md) with two distinct odd prime point degrees $s,s'$. It has points over every completion of $\mathbb Q$.

Take a non-CM elliptic curve $E/\mathbb Q$, for example the Legendre curve with parameter $3$, whose nonintegral rational $j$-invariant excludes complex multiplication. Choose a smooth geometrically integral curve $C\subset E^2$ of genus at least two through the origin. Indeed a general rational divisor through the origin in a sufficiently high very ample power is smooth by Bertini and generation of first derivatives at the origin. Geometric connectedness follows from Kodaira vanishing and the restriction sequence, and adjunction gives positive canonical degree. Faltings' theorem makes $C(\mathbb Q)$ finite.

Following the stability construction of [Infinite field tests, §3](../InfiniteFieldTests/README.md), use [Mazur and Rubin, *Diophantine stability*, Definition 1.1 and Theorem 1.2](https://arxiv.org/pdf/1503.04642#page=2). Over every number field the curve $E$ remains simple with all geometric endomorphisms defined over that field. At every step there is a positive-density set of primes $q$ for which we can take a cyclic extension of degree $q$ preserving all points of $E$ and splitting simultaneously at a given finite list of places.

Index finite words by $w\in\{0,1\}^{<\mathbb N}$. Put $F_\varnothing=\mathbb Q$. In breadth-first order, for each nonempty word $w$ with parent $w^-$ take a cyclic extension
$$
 F_w/F_{w^-}\quad\text{of prime degree }q_w
$$
inside one algebraic closure. Choose $q_w$ distinct from every earlier prime in the **whole tree** and prime to $ss'[M: \mathbb Q]$. At each step require $E(F_w)=E(F_{w^-})$ and complete splitting at all places above the prescribed rational places. Only finitely many primes have been excluded when any edge is chosen.

For a branch $x\in P_0=\{0,1\}^{\mathbb N}$ put $K_x=\bigcup_n F_{x|n}$, where $x|n$ is the prefix of length $n$. Coordinates of any point descend to some finite layer. Thus
$$
 E(K_x)=E(\mathbb Q),\qquad C(K_x)=C(\mathbb Q).
$$
Every finite subfield degree divides the degree of a layer and is prime to $ss'[M: \mathbb Q]$. In particular $K_x$ is linearly disjoint from $M$ and $Z(K_x)$ is empty. All coset actions on restriction to $K_x$ retain the full splitting group.

For every finite word $w$ one has
$$
 F_w\hookrightarrow_{\mathbb Q} K_x
 \quad\Longleftrightarrow\quad w\text{ is a prefix of }x.
$$
The forward implication for a nonempty word follows because $q_w$ must divide the degree of some layer on the branch. That prime occurs only on the edge ending at $w$. The reverse implication is inclusion. This also distinguishes the branch fields up to abstract isomorphism, since every field isomorphism fixes the rationals.

## 2. Realizing finite unions of cylinders

Let $U$ be a finite union of prefix cylinders in $P_0$ with defining words $w_1,\ldots,w_h$. Use the finite scheme $D=\coprod_i\operatorname{Spec}F_{w_i}$, allowing the empty scheme and the root word. Apply the one-level construction of [Exact companions, §§4 and 6](../ExactCompanions/README.md) over a point, with the block
$$
 (T_1\times D)\ \sqcup\ Z
$$
and no additional block for label zero. The group acts only on $T_1$. Use the curve $C$ from §1 for the auxiliary product $A=C^u$ with the number of factors chosen after the equations. Here the superscript on $C$ denotes a product, and the number of factors can be arbitrarily large. The only arithmetic property needed of the auxiliary curve is the finite accessible set $C(\mathbb Q)$ including the origin. This suffices simultaneously on all branches by §1. Its canonical bundle is ample, so the positivity and smoothness arguments of the construction apply.

Explicitly, over the distinguished origin of the auxiliary product the column equations cut out the prescribed union on geometric points. They have full column rank on every other accessible slice, using invariant generating forms. Away from those slices the invariant variations generate, and at the origin the available auxiliary derivatives give the expected rank for general choices with sufficiently many factors. This gives a smooth geometrically integral projective incidence with ample canonical bundle. The two twists $X_1,X_0$ are realized by the same quadratic presentation and simultaneous cubic construction as in the cited result. The comparisons are induced by conjugacy over the cyclic decomposition groups and by the integral group-ring intertwining unit. Therefore
$$
 \delta_U=[X_1]-[X_0]\in I .
$$

Over $K_x$ every point lies over the distinguished origin and the common finite block has none. The unique matching coset on the first twist leaves precisely the existence test for $D(K_x)$, and the second twist has no matching coset. The varieties are geometrically integral, so each contributes at most one to the character regardless of the number of embeddings of the finite fields. It follows that
$$
 \chi_{K_x}(\delta_U)=\mathbf 1_U(x)
 \qquad(x\in P_0).
$$
In particular the root gives a single class with constant value one. On the whole tree these particular evaluations are continuous. An arbitrary element of $R$ requires a further step.

## 3. Making every character evaluation continuous

For a smooth projective variety $V/\mathbb Q$ and a geometric connected component $D$ of $V_{\overline{\mathbb Q}}$ consider
$$
 O_{V,D}=\{x\in P_0\mid V(K_x)\text{ contains a point lying on }D\}.
$$
Here the fixed embeddings into $\overline{\mathbb Q}$ make membership in $D$ meaningful. This set is open. A witnessing point is already defined at some finite layer, and then the entire corresponding prefix cylinder works. Moreover
$$
 \chi_{K_x}([V])=\sum_D\mathbf 1_{O_{V,D}}(x).
$$
Indeed a $K_x$-point fixes its unique geometric component under the absolute Galois action, and the component descends. Conversely each connected component over $K_x$ having a point contributes just one geometric component, since a Galois orbit of components containing a fixed member is a singleton.

There are only countably many pairs $(V,D)$ up to the choices needed here, since $\mathbb Q$ is countable and each variety has finitely many geometric connected components. Enumerate the resulting open sets as $O_1,O_2,\ldots$. Construct a closed Cantor subset $P\subset P_0$ by the following induction. Begin with the entire space. At stage $i$ take each of the finitely many cylinders retained at the preceding stage. If it meets $O_i$, shrink it to a nonempty cylinder inside that intersection. Otherwise keep it. In either case retain two disjoint nonempty child cylinders of the resulting cylinder, increasing the prefix length by at least one. Take the intersection over all stages of the finite unions retained.

The binary choices identify $P$ homeomorphically with Cantor space since the nested cylinder diameters tend to zero. Each $O_i\cap P$ is a union of finitely many stage-$i$ pieces and hence clopen in $P$. All smooth projective evaluations are therefore locally constant on $P$. They generate $R$ additively by the characteristic-zero blowup presentation, so evaluation on $P$ has values in $C(P,\mathbb Z)$ on the entire ring. This step uses no claim of local constancy on the original full tree for arbitrary varieties.

## 4. Surjectivity and maximal ideals

Every clopen subset $V\subset P$ is the intersection with $P$ of a finite union $U$ of prefix cylinders in $P_0$. Indeed cover it by cylinders whose intersections with $P$ lie in $V$ and use compactness. Section 2 exhibits its characteristic function as the image of $\delta_U$. For any $k\ge1$ the power $\delta_U^k\in I^k$ has the same image. A locally constant integer-valued function on a compact space has finite image and is an integral linear combination of characteristic functions of clopen subsets. This proves all surjectivities, including the assertions modulo $\mathbb L$ since all the characters kill that class.

For every rational prime $p$, evaluation at $x\in P$ followed by reduction modulo $p$ gives a surjection to $\mathbb F_p$. Distinct $x$ are separated by a cylinder and therefore by a class $\delta_U^k$ for each $k$. In particular the maximal ideals in the theorem are distinct already after restriction to any of the indicated powers. Before reduction modulo $p$ the same argument gives distinct prime kernels with quotient $\mathbb Z$.

More precisely the maximal ideals containing the kernel of the map to $C(P,\mathbb Z)$ are exactly these evaluation kernels modulo primes, as $x$ and $p$ vary. In a field quotient each characteristic function of a clopen set has image zero or one. The clopen sets with image one have the finite intersection property and exactly one of each complementary pair is chosen. Compactness and separation by clopen sets give a unique point in all the chosen sets. By the finite-image decomposition of locally constant functions, every class in the quotient is then the image of its integer value at this point. The resulting field quotient of $\mathbb Z$ is reduction modulo a prime. This also describes the corresponding maximal ideals in $\bar R$.
