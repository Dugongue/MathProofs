# Computing equations of bounded degree through all rational points in general type families

**Conditional theorem.** Assume [OpenAI, *Vojta's conjecture and strong Bombieri–Lang*, Theorem A](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/paper.pdf). Let $Y\subseteq T\times\mathbb P^N$ be given by a constructible formula over $\mathbb Q$, with $T$ a constructible subset of a product of projective spaces. Assume that every complex fiber is a closed irreducible variety of positive dimension and general type. All fibers are taken with reduced structure.

Given the family and $d\ge1$, one can compute integers $D,M$. Given also any number field $F$ of degree at most $d$ and $t\in T(F)$, one can compute a homogeneous form $G$ over $F$ such that

$$
Y_t(F)\subseteq V(G),\qquad Y_t\not\subseteq V(G),\qquad
\deg G\le D,\qquad
h(G)\le M(1+h(t)+\delta_F),
\quad
\delta_F=\frac{\log|\operatorname{Disc} F|}{[F : \mathbb Q]}.
$$

Here $h$ is absolute logarithmic projective height, summed over parameter blocks. No hypothesis on the proper subvarieties of $Y_t$ is required. The formula $G$ may depend on the field even above the same geometric parameter. The general type condition is a promise on the input.

The two difficulties are finding a bounded-degree equation without already knowing all rational points and descending such equations from a product of conjugates. A proper subvariety of a product can dominate every factor. We repeat the construction on precisely those components.

## 1. A height observation

For a fixed constructible relation over $\mathbb Q$ with finite fibers $u\mapsto\{v\}$, allowing any finite cardinality, every output satisfies

$$
h(v)\le c(1+h(u))
$$

for computable $c$. In affine charts project each output coordinate separately. On an irreducible parameter stratum it satisfies a nonzero univariate equation over the function field, obtained by elimination and clearing denominators. Indeed the constructible graph over the generic point has finite fibers, and taking its closure adds no positive-dimensional generic fiber. Omit a proper closed subset to keep the leading coefficient nonzero and repeat there. The elementary root height inequality and the finitely many coordinate charts give the claim. This also applies to finitely many choices of component data and to maps specified by constructible graphs.

We use the [geometric procedures in Section 2 of the uniform Mordell bound](../ComputableUniformMordellBoundAtBoundedFieldDegree/README.md). In particular the closed sets in a constructible family admit piecewise homogeneous equations and computable degree sum bounds. One can encode a closed set of bounded degree sum by the full space of forms of a fixed sufficiently large degree vanishing on it, in Grassmannian coordinates. These forms cut it out set-theoretically by linear projection and separation. A reduced row echelon basis on each chart is canonical. The relation that a given such code describes a geometric component of a fiber is constructible. Test irreducibility, containment and maximality among irreducible subsets of the same bounded format. Each component itself has this format, so the maximality test suffices. Thus component codes form a finite-valued relation and the height observation applies.

## 2. The rational ground field

First take $F=\mathbb Q$. Stratify and induct on the dimension of the parameter base. Work over a smooth geometrically integral base open where the reduced total space is integral with geometrically integral generic fiber. As in the cited geometric procedures, rational parameters on non-invariant geometric components occur on the pairwise intersections, and discarded lower-dimensional bases are treated by induction.

Two effective constructions are needed on a dense open of this base.

**Correlation.** For some computable $n\ge1$ there is a computable closed $E\subset Y_T^n$ with

$$
Y_t(\mathbb Q)^n\subseteq E_t\subsetneq Y_t^n.
$$

Indeed [Abramovich's fibered power theorem](https://arxiv.org/abs/alg-geom/9604024) applied to a spread of a resolution of the generic fiber gives a dominant rational map from a fiber power to a positive-dimensional smooth projective variety $W$ of general type. Search for $n,W$, the map and a nonzero section of $mK_W-H$ for some $m>0$ and embedding bundle $H$ over finite extensions $L/\mathbb Q$. These data exist by spreading and specializing a complex witness as in the [uniform Mordell argument](../ComputableUniformMordellBoundAtBoundedFieldDegree/README.md). Apply Theorem A on $W$ over $L$ with empty boundary, degree one, $A=K_W$ with the same height on both sides, tolerance one and prescribed constant strictly below $-\delta_L$. The heights cancel. Pull the exceptional set back, include the complement of the domain and take the union of conjugates. Shrink the base so the resulting closed set remains proper on every fiber, an effective constructible test.

**Height outside a proper closed set.** One can compute a closed $Z\subset Y$ proper in every remaining fiber and an integer $c$ with

$$
h(P)\le c(1+h(t))\qquad(P\in Y_t(\mathbb Q)\setminus Z_t).
$$

Take a smooth projective resolution $X$ of the total closure in the product. Let $H,B$ be the pullbacks of the point and parameter bundles using the Segre embedding on parameters. On the smooth generic fiber, $K_X$ restricts to the canonical bundle and is big there. Find positive $q$ and nonnegative $a$ with

$$
H^0(X,qK_X+aB-H)\ne0.
$$

Bigness gives such a section generically for some $q$. The direct image to the projective base closure then has positive rank and twisting by a sufficiently high power of its embedding bundle supplies the global section. Enumerate the pairs and test by coherent cohomology.

Off its zero set the [height comparison (3) for moving curves](../ComputableConstantsForMovingMarkedCurves/README.md), which applies in every dimension, gives a presentation with $qh_{K_X}\ge h_H-a h_B-c_0$ for computable $c_0$. In brief, for a high very ample twist $U$, the section multiplied by an $H$ coordinate and a $q$th power of a basis section of $U$ is a polynomial of bidegree $(q,a)$ in $U+K_X$ and $B$ coordinates. Surjectivity follows by Serre vanishing on the small diagonal and on the kernel of evaluation for $aB$. The polynomial height bound gives the assertion for $h_{K_X}=h_{U+K_X}-h_U$.

Use Theorem A over $\mathbb Q$ with empty boundary, degree one, big bundle $H+B$ and tolerance $1/(2q)$. On the birational open a rational point lifts rationally. Combining the inequalities gives the stated height bound. Include the complement of this open and the images of both exceptional sets in $Z$, then shrink the base again to ensure proper fibers. All shrinks cost only lower-dimensional parameter spaces.

### Computing the equation

Let $b\ge1$ bound the separate point-block degrees of equations for $E$ on the remaining parameter charts. For a rational parameter $t$, enumerate the finite set $S$ of rational points of $Y_t$ of height at most a computable upper bound for $c(1+h(t))$, increased by at most two. Rational coordinates can be enumerated as primitive integer vectors in a bounded box.

There is a form of degree $b$ vanishing on $S$ without vanishing on $Y_t$. Otherwise the same vanishing implication holds for all smaller degrees by multiplication with monomials, and over the algebraic closure by scalar extension of the evaluation matrix. Each equation of $E_t$ vanishes on $S^n$. Applying the implication in one block at a time gives vanishing on $Y_t^n$, contradicting properness.

Use row reduction to find a kernel basis, then select a member nonzero on $Y_t$. Only as many independent evaluation rows as there are degree $b$ monomials are needed. Their heights are bounded by $b$ times the point height, so the minors formula gives a computable bound $c_1(1+h(t))$ on the basis heights, independent of the enumeration length. Multiply the selected form by one equation of $Z_t$ nonzero on $Y_t$. This second factor has bounded degree and height at most $c_2(1+h(t))$ by specialization on the fixed charts. If $Z_t$ is empty use the constant one. The product works by irreducibility. This proves the theorem over $\mathbb Q$.

## 3. Products of conjugates

Fix $e\le d$, $e\ge1$. Encode a monic separable degree $e$ polynomial $f$ over $\mathbb Q$ and parameter coordinates as polynomials of degree $<e$ in a root. Use affine parameter charts. For roots $\alpha_i$ impose the parameter conditions on each evaluated $t_i$. As in [Section 3 of the uniform Mordell bound](../ComputableUniformMordellBoundAtBoundedFieldDegree/README.md), encode the product of the $Y_{t_i}$ by the projective coefficients of

$$
\prod_{i=1}^e\left(\sum_{j=0}^N\sum_{\ell=0}^{e-1}
             \alpha_i^\ell p_{ij}z_{j\ell}\right),
\qquad P_i=(p_{ij})_j\in Y_{t_i}.
$$

This is a Segre embedding up to a linear change and inclusion, by the Vandermonde determinant. Its image and the relation to the labeled factors are constructible by elimination. For $F=\mathbb Q(\alpha_1)$ of degree $e$ with $f$ minimal, every $F$-point gives a rational point of this product by taking all conjugates.

The rational encoding parameter $u$ can be found with

$$
h(u)\le c_3(1+\delta_F+h(t)).
$$

Indeed the Minkowski lattice of the integers of $F$ has covolume at most $\sqrt{|\operatorname{Disc} F|}$ and shortest vector bounded below by a positive degree-dependent constant by the norm. Minkowski's second theorem gives $e$ independent algebraic integers of archimedean sizes at most $c_e\sqrt{|\operatorname{Disc} F|}$ with computable $c_e$. A bounded integer linear combination separates the $e$ embeddings. The product of their pairwise linear differences is nonzero of degree $\binom e2$ and cannot vanish on the entire grid from $0$ to $\binom e2$ in every coordinate. This supplies a primitive element by finite search, including the trivial case $e=1$. Its minimal polynomial has the required height bound. Interpolate each normalized parameter coordinate from its conjugates in this power basis. Cramer's rule for the Vandermonde system proves the same bound for the resulting rational coefficients.

## 4. Forcing proper projection

We work with rationally defined geometrically irreducible subvarieties $R$ of the encoded product, starting with the full product. Whenever $R$ projects dominantly to every factor, it is of general type. Indeed by [Abramovich's Lang map, Theorem 1.1](https://arxiv.org/abs/alg-geom/9512015) over $\mathbb C$, all these projections factor rationally through a common dominant rational map from $R$ to a variety of general type. As the projections jointly embed $R$, the factorization makes the common map birational. This observation also applies to complex parameters where the polynomial splits with no arithmetic transitivity.

At each step parameterize $R$ by its bounded-degree code in addition to $u$. Geometric irreducibility, containment in the product and dominance to all factors are constructible tests over $\mathbb Q$, quantifying over root orderings. The preceding paragraph guarantees the promise of Section 2 for this family. That section computes a proper hypersurface section of $R$ containing all $R(\mathbb Q)$, with degree bounded in terms of the family and coefficient height at most a computable multiple of one plus the current parameter height.

Split this section into geometric components. Keep invariant components, and for any non-invariant one intersect with a distinct conjugate and repeat on the components of the intersection. This preserves coverage of rational points. The number of components and their degrees have computable uniform bounds by Bézout and the dimension drop at each intersection. Their codes have height at most a computable multiple of one plus the preceding parameter height by Section 1. Here individual conjugates can be selected from the same finite list of components, so the height bound requires no definability test for Galois conjugacy.

On the retained rationally defined components dominating every factor repeat the procedure. Every iteration lowers dimension. In particular there are only finitely many bounded formats to prepare, computed successively by depth. All resulting codes have height at most $c_4(1+h(u))$.

On a retained component failing dominance to some factor, transitivity of the Galois action on the roots of the actual irreducible $f$ and rational definition of the component imply failure at **every** factor. Project to the factor labeled by $\alpha_1$. Its image is closed and proper, defined over $F$ since this projection is invariant under the subgroup fixing $\alpha_1$. The image code is computed by elimination and its height is bounded by Section 1, using the root as an additional parameter. Select an equation of this image nonzero on $Y_t$ from its row echelon basis.

Multiply the selected equations over all terminal components, using one for the empty product. The resulting form is nonzero on the irreducible $Y_t$ and vanishes at every $F$-point. The number and degrees of factors are uniformly bounded and all coefficient heights satisfy the desired linear bound. The ordinary polynomial product inequality finishes the proof after maximizing over $e$.
