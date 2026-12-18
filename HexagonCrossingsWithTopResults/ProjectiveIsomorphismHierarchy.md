# Arithmetical placement of isomorphism, cancellation and derived equivalence for smooth projective varieties

## Headline

**Theorem (projective obstruction plus exact placement).** For smooth projective varieties over a number field or over $\overline{\mathbb Q}$, isomorphism, stable isomorphism (products with projective or affine spaces, or more generally with chain-connected factors, and projective bundles) and linear derived equivalence of $D^b(\mathrm{coh})$ all have computably enumerable positive instances against every fixed target. So the "neither side c.e." phenomenon of Liang's Theorem D (Hexagon 2612.03852) cannot occur for smooth projective varieties. On one fixed smooth projective, simply connected target of Kodaira dimension zero, isomorphism and every one of these stable isomorphism problems is exactly $\Sigma^0_1$-complete. That is the projective, characteristic-zero counterpart of Liang's Theorem B.


## Results

| # | Statement | Status |
|---|---|---|
| 1 | For smooth projective varieties over a number field or $\overline{\mathbb Q}$, isomorphism (over $k$, over $\bar k$, over $\mathbb C$), stable isomorphism and $\bar k$-linear derived equivalence of $D^b(\mathrm{coh})$, $\mathrm{Perf}$ or $D_{qc}$ are all $\Sigma^0_1$. For a fixed target the positive instances are always c.e. | PROVED (derived part uses cited effectivity of direct images, see 1(c)) |
| 2 | No smooth projective analogue of Liang's Theorem D: for no fixed smooth projective target and none of the comparisons in Theorem 1 is the set of positive instances non-c.e. In particular no such set is complete among differences of c.e. sets. | PROVED (from 1) |
| 3 | Cancellation: let $X,Y$ be projective, geometrically integral and not uniruled in characteristic 0. Suppose $P\to X$ and $Q\to Y$ are faithfully flat with geometrically reduced fibre squares and $\mathbb A^1$-chain-connected geometric fibres (for example $X\times\mathbb P^a$, $X\times\mathbb A^a$, $X\times W$ with $W$ rationally connected, or projective bundles). Then $P\cong Q$ implies $X\cong Y$, with an isomorphism over $k$ compatible with the projections. | PROVED |
| 4 | Fix a smooth projective target $X_1$ over $\mathbb Q$ that is simply connected with $\kappa=0$, taken from the family in ManinGanzOrdinaryIsomorphism/SimplyConnected. Each of the following is $\Sigma^0_1$-complete over every field of characteristic 0: $X_p\cong X_1$; $X_p\times\mathbb P^a\cong X_1\times\mathbb P^b$ for some $a,b$; $X_p\times\mathbb A^a\cong X_1\times\mathbb A^b$ for some $a,b$; $X_p\times W\cong X_1\times W$ for a fixed rationally connected $W$; $\mathbb P_{X_p}(E)\cong\mathbb P_{X_1}(F)$ for some vector bundles $E,F$. The negative instances are $\Pi^0_1$-complete. | PROVED (relies on the repository theorem) |
| 5 | Derived equivalence on the same family: $D^b(X_p)\simeq D^b(X_1)$ is $\Sigma^0_1$, and it is $\Sigma^0_1$-hard if derived equivalence implies isomorphism on the family. | CONDITIONAL (on that rigidity, which is open) |
| 6 | Reconstruction barrier: any family on which derived equivalence is recovered through the canonical or anticanonical ring with $\pm K$ big has a decidable isomorphism problem, so the undecidability of Open Question 1 must come from varieties with $\kappa(\pm K)<\dim$. | PROVED as a remark, using cited inputs |

---

### Conventions

Varieties are separated, geometrically integral schemes of finite type over a field. A smooth projective variety over a computable field $k$ is given by generators of a homogeneous ideal in $k[x_0,\dots,x_N]$. In this report $k$ is a number field with its standard presentation, or $\overline{\mathbb Q}$ presented by minimal polynomials and isolating data. A set of inputs is c.e. ($\Sigma^0_1$) if an algorithm lists it. A variety $Y$ over an algebraically closed field of characteristic 0 is *uniruled* if a family of rational curves dominates it. If $\kappa(Y)\ge0$ then $Y$ is not uniruled, since a smooth projective uniruled variety has $H^0(\omega^{\otimes m})=0$ for all $m\ge1$ (Kollár, *Rational Curves on Algebraic Varieties*, IV.1.11). A variety $W$ over an algebraically closed field is *$\mathbb A^1$-chain connected* if any two closed points are joined by a finite chain of curves, each the image of a nonconstant morphism $\mathbb A^1\to W$. Examples are $\mathbb A^a$ and $\mathbb P^a$, and every smooth projective rationally connected variety in characteristic 0, where any two points lie on one rational curve (Kollár IV.3.9) and every rational curve is the union of two images of $\mathbb A^1$.

---

### 1. Upper bounds

**Theorem 1.** Let $k$ be a number field or $\overline{\mathbb Q}$, and let $X,Y$ be smooth projective varieties over $k$. Each of the following relations on pairs $(X,Y)$ is $\Sigma^0_1$. Relations (b)–(d) are unchanged if $\bar k$ is replaced by any algebraically closed field $\Omega\supseteq k$, for example $\mathbb C$.

- (a) $X\cong Y$ over $k$.
- (b) $X_{\bar k}\cong Y_{\bar k}$.
- (c) There is a $\bar k$-linear exact equivalence $D^b(\mathrm{coh}\,X_{\bar k})\simeq D^b(\mathrm{coh}\,Y_{\bar k})$. Equivalently $\mathrm{Perf}(X_{\bar k})\simeq\mathrm{Perf}(Y_{\bar k})$, or a $\bar k$-linear equivalence $D_{qc}(X_{\bar k})\simeq D_{qc}(Y_{\bar k})$.
- (d) $X_{\bar k}\times\mathbb P^a\cong Y_{\bar k}\times\mathbb P^b$, or $X_{\bar k}\times\mathbb A^a\cong Y_{\bar k}\times\mathbb A^b$, for some $a,b\ge0$.

*Proof.* (a) A morphism $f:X\to\mathbb P^M$ is given by finitely many tuples $(F^{(j)}_0,\dots,F^{(j)}_M)$ of forms with three properties. The forms in each tuple have a common degree. The tuples have no common zero on $X$, which means the irrelevant ideal lies in the radical of $I(X)$ together with all the $F^{(j)}_i$. They agree on overlaps, meaning $F^{(i)}_aF^{(j)}_b-F^{(i)}_bF^{(j)}_a\in I(X)$. Every morphism has such a description: take $f^*\mathcal O(1)\otimes\mathcal O_X(m)$ for $m\gg0$ and cover $X$ by the nonvanishing loci of finitely many sections of $\mathcal O_X(m)$. That $f(X)\subseteq Y$, and that two composites equal the identity, are ideal-membership and saturation statements, and these are decidable by Gröbner bases over a computable field. Enumerate candidate pairs $(f,g)$ with their certificates.

(b) Enumerate finite extensions $k'/k$ inside $\bar k$ and apply (a) over $k'$. For $\Omega\supseteq\bar k$: an isomorphism $X_\Omega\cong Y_\Omega$ and its inverse are defined over a finitely generated $\bar k$-subalgebra $A\subset\Omega$, and so are the identities they satisfy, after enlarging $A$. Specialising at a $\bar k$-point of $\operatorname{Spec}A$, which exists by the Nullstellensatz, gives $X_{\bar k}\cong Y_{\bar k}$.

(d) Apply (b) to the pairs $(X\times\mathbb P^a,\ Y\times\mathbb P^b)$ in their Segre embeddings, dovetailing over $a,b$. For $\mathbb A^a$, enumerate polynomial maps in the affine coordinates together with forms on $X$, $Y$ as in (a), patched over an affine cover. The same certificate method applies, and the spreading argument of (b) is unchanged.

(c) *Reduction to kernels.* By Orlov's representability theorem (Orlov, J. Math. Sci. 84 (1997); Huybrechts, *Fourier–Mukai Transforms in Algebraic Geometry*, Thm. 5.14), every $\bar k$-linear exact equivalence $F:D^b(X)\to D^b(Y)$ is isomorphic to $\Phi_P$ for a unique object $P\in D^b(X\times Y)$, and its quasi-inverse is $\Phi_{P'}$ with $P'\in D^b(Y\times X)$. Composition corresponds to convolution $P'*P=p_{13*}(p_{12}^*P\otimes^{\mathbf L}p_{23}^*P')$. Kernels of fully faithful Fourier–Mukai functors are unique, and the identity has kernel $\mathcal O_\Delta$. So:

$D^b(X)\simeq D^b(Y)$ if and only if there exist $P\in D^b(X\times Y)$ and $P'\in D^b(Y\times X)$ with $P'*P\cong\mathcal O_{\Delta_X}$ and $P*P'\cong\mathcal O_{\Delta_Y}$.

The converse direction is immediate, because $\Phi_{P'}$ is then a two-sided quasi-inverse of $\Phi_P$.

For smooth projective $X$, $\mathrm{Perf}(X)=D^b(\mathrm{coh}\,X)$, and these are the compact objects of $D_{qc}(X)$ (Bondal–Van den Bergh, Thm. 3.1.1, or Neeman). An equivalence of the unbounded categories preserves coproducts, hence compact objects. Conversely $\Phi_P$ extends to $D_{qc}$. So the three formulations agree.

*Finite certificates.* By Serre's theorem, $\mathrm{coh}(Z)$ for $Z\subset\mathbb P^{N_1}\times\cdots\times\mathbb P^{N_r}$ is the quotient of finitely generated multigraded modules over the multihomogeneous coordinate ring by the modules annihilated by a power of the irrelevant ideal. Every object of $D^b(\mathrm{coh}\,Z)$ is therefore the sheafification of a bounded complex of finitely generated multigraded modules. Every isomorphism in $D^b(\mathrm{coh}\,Z)$ is a roof $C\leftarrow C''\to C'$ of such complexes whose two cones have irrelevant-torsion cohomology. Each such cohomology test is a finite Gröbner computation. The derived pullbacks along projections and the derived tensor products are computed by finite multigraded free resolutions. Derived direct images along the projections $\mathbb P^{a}\times\mathbb P^{b}\to\mathbb P^{a}$, and along their products with further factors, are computable over a computable field. This is the input we cite: Eisenbud–Erman–Schreyer, *Tate resolutions for products of projective spaces*, Acta Math. Vietnam. 40 (2015), which computes the direct image complexes of coherent complexes under such projections. Direct images along closed embeddings do not change the modules. Hence, given finite descriptions of $P$ and $P'$, finite descriptions of $P'*P$ and $P*P'$ are computable.

The algorithm dovetails over all finite descriptions of $P$ and $P'$ and over all roofs witnessing the two isomorphisms. It halts exactly on derived-equivalent pairs, so (c) over $\bar k$ is $\Sigma^0_1$.

*Independence of $\Omega$.* Suppose $D^b(X_\Omega)\simeq D^b(Y_\Omega)$. Choose kernels $P_\Omega,P'_\Omega$ and isomorphisms $\alpha:P'_\Omega*P_\Omega\to\mathcal O_\Delta$ and $\beta:P_\Omega*P'_\Omega\to\mathcal O_\Delta$. All of these are defined over a finitely generated $\bar k$-algebra $A\subset\Omega$, with $P_A,P'_A$ perfect on $X\times Y\times\operatorname{Spec}A$. Shrinking $\operatorname{Spec}A$, we may assume:

- the cones of $\alpha_A$ and $\beta_A$ are zero. They are perfect complexes whose support is closed with image in $\operatorname{Spec}A$ closed, by properness, and this image misses the generic point;
- convolution commutes with base change to every point of $\operatorname{Spec}A$. The projection $p_{13}$ is flat and proper and the complexes are perfect, so Tor-independent base change applies (Stacks Project, Tag 08IB).

Specialising at a $\bar k$-point gives the kernels over $\bar k$. $\square$

**Remark.** We treat $\bar k$-linear equivalences, which is the standard notion in algebraic geometry. Liang compares abstract triangulated categories without assuming linearity. Whether a non-linear equivalence between derived categories of $\overline{\mathbb Q}$-varieties defined over $\mathbb Q$ can always be made linear is not addressed here. Open Question 4 records it.

### 2. No smooth projective analogue of Liang's Theorem D

**Corollary 2.** Let $\sim$ be any of the relations (a)–(d) of Theorem 1, and fix a smooth projective target $Y_0$. Then $\{X:X\sim Y_0\}$ is c.e.

So, in contrast with Liang's Theorem D, no fixed smooth projective target has positive instances that fail to be c.e. The set of pairs $(n,r)$ in any computable family of smooth projective inputs with $X_{n,r}\sim Y_0$ is $\Sigma^0_1$. It therefore cannot be complete among differences of two c.e. sets, since such a set is not $\Sigma^0_1$.

*Proof.* Fix the second argument in Theorem 1. $\square$

**Where Liang's mechanism breaks.** Liang detects $r\notin K$ through infinitely many Euler weights. These make $H^{d_0}$ infinitely generated, so the endomorphism ring of a perfect object is non-Noetherian. For a smooth projective variety, every $\mathrm{Hom}$ space in $D^b(\mathrm{coh})$ is finite-dimensional (properness), so no such invariant exists. Theorem 1 makes this precise at the level of the arithmetical hierarchy: properness turns every one of Liang's comparisons into a search problem.

### 3. A cancellation theorem for non-uniruled bases

**Lemma 3.1.** Let $Y$ be a projective variety over an uncountable algebraically closed field $\Omega$ of characteristic 0 that is not uniruled. Let $B\subset Y$ be the union of all rational curves on $Y$. Then $B$ is contained in a countable union of proper closed subsets. In particular $B$ contains no dense constructible subset.

*Proof.* $\mathrm{Mor}(\mathbb P^1,Y)$ is a countable union of quasi-projective schemes $M_i$ (Kollár II.1). For each component $M_i$ of nonconstant maps, the evaluation map $M_i\times\mathbb P^1\to Y$ is not dominant, because otherwise $Y$ would be uniruled (Kollár IV.1.3). So $B$ lies in the countable union of the closures of the images of these maps. A dense constructible set contains a dense open set, and over an uncountable field a dense open set is not covered by countably many proper closed subsets. $\square$

**Theorem 3 (cancellation).** Let $k$ be a field of characteristic 0 and let $X,Y$ be projective varieties over $k$ that are geometrically not uniruled. Let $\pi:P\to X$ and $\rho:Q\to Y$ be faithfully flat morphisms of finite type such that:

- $P\times_XP$ and $Q\times_YQ$ are geometrically reduced;
- every geometric fibre of $\pi$ and $\rho$ is $\mathbb A^1$-chain connected.

Then for every $k$-isomorphism $\varphi:P\to Q$ there is a unique $k$-isomorphism $g:X\to Y$ with $\rho\circ\varphi=g\circ\pi$.

The hypotheses hold for:

- $P=X\times W$, where $W$ is any geometrically reduced variety over $k$ whose base change is $\mathbb A^1$-chain connected, for example $\mathbb A^a$, $\mathbb P^a$ or a smooth projective rationally connected variety;
- $P=\mathbb P_X(E)$ for a vector bundle $E$, or a Brauer–Severi scheme over $X$. Here $\pi$ is smooth, so $P\times_XP$ is smooth over $X$ and reduced.

*Proof.* Put $f=\rho\circ\varphi:P\to Y$. Base change to an uncountable algebraically closed field $\Omega\supseteq k$, keeping the notation.

*Step 1: $f$ is constant on every fibre of $\pi$.* Let $\Gamma\subset P\times_XP$ be the closed subscheme where $f\circ\mathrm{pr}_1=f\circ\mathrm{pr}_2$. It is closed because $Y$ is separated. Its complement $V$ is open. The map $P\times_XP\to X$ is flat and of finite type, hence open, so the set $X^{\rm nc}$ of points $x$ whose fibre $f$ does not contract is open; it is the image of $V$.

Suppose $X^{\rm nc}\neq\emptyset$. Take a closed point $x\in X^{\rm nc}$ and a point $p\in P_x$, and pick $p'\in P_x$ with $f(p')\ne f(p)$. Join $p$ to $p'$ by a chain $p=p_0,\dots,p_r=p'$ in which $p_{j-1},p_j$ lie on the image of a nonconstant $\alpha_j:\mathbb A^1\to P_x$. Let $j$ be minimal with $f\circ\alpha_j$ nonconstant; such a $j$ exists because $f(p)\ne f(p')$. Then $f(p)=f(p_{j-1})$ lies on the closure of the image of $f\circ\alpha_j$. Since $Y$ is projective, $f\circ\alpha_j$ extends to $\mathbb P^1\to Y$, so this closure is a rational curve. Hence $f(\pi^{-1}(X^{\rm nc}))\subseteq B$.

But $\varphi(\pi^{-1}(X^{\rm nc}))$ is a dense open subset of $Q$, and $\rho$ is flat, hence open. So $f(\pi^{-1}(X^{\rm nc}))$ is a dense open subset of $Y$ contained in $B$, contradicting Lemma 3.1. Hence $X^{\rm nc}=\emptyset$. Every pair of closed points of $P\times_XP$ lies in $\Gamma$, and $P\times_XP$ is reduced, so $f\circ\mathrm{pr}_1=f\circ\mathrm{pr}_2$. This equality descends from $\Omega$ to $k$, since equality of two morphisms can be checked after field extension.

*Step 2: descent.* $\pi$ is faithfully flat of finite type, hence an fpqc covering. Morphisms to $Y$ form an fpqc sheaf. Since $f$ equalises the two projections of $P\times_XP$, it factors uniquely as $f=g\circ\pi$ with $g:X\to Y$ defined over $k$.

*Step 3: inverse.* Applying Steps 1–2 to $\varphi^{-1}$ (the hypotheses are symmetric) gives $h:Y\to X$ with $\pi\circ\varphi^{-1}=h\circ\rho$. Then
$$
 h\circ g\circ\pi=h\circ\rho\circ\varphi=\pi\circ\varphi^{-1}\circ\varphi=\pi .
$$
Since $\pi$ is faithfully flat, hence an epimorphism of schemes, $h\circ g=\mathrm{id}_X$. Symmetrically $g\circ h=\mathrm{id}_Y$. $\square$

*Credit.* For $P=X\times\mathbb A^a$ with $X$ of nonnegative log Kodaira dimension, the conclusion is the strong cancellation theorem of Iitaka and Fujita (J. Fac. Sci. Univ. Tokyo 24 (1977)). Theorem 3 is a variant of that argument, for proper non-uniruled bases and general $\mathbb A^1$-chain-connected fibrations. It is included because Theorem 4 needs exactly this form.

### 4. Exact placement of the projective cancellation problems

**Input used.** We use the theorem of the repository note ManinGanzOrdinaryIsomorphism, file SimplyConnected, §1, together with its §§2–3. It provides a smooth projective morphism $\mathcal X\to\mathbb P^1_{\mathbb Q}$ with geometrically integral fibres $X_p$, which are simply connected over $\mathbb C$ and have Kodaira dimension 0. For one fixed rational parameter, denoted $1$, the set of rational parameters $p$ with $X_p\cong X_1$ is c.e.-complete, and the answer is the same over every field of characteristic 0. That note is an unrefereed draft, and Theorem 4 inherits its status. I found no error in the steps used here: the recovery of the product in §2 and freeness at the point $1$ in §3.

**Theorem 4.** Let $k$ be any field of characteristic 0, let $W$ be a fixed smooth projective rationally connected variety over $\mathbb Q$ with a rational point, and let $p$ range over the rational parameters. Each of the following sets is $\Sigma^0_1$-complete, and its complement is $\Pi^0_1$-complete:

1. $\{p: (X_p)_k\cong(X_1)_k\}$;
2. $\{p:\exists a,b\ \ (X_p\times\mathbb P^a)_k\cong(X_1\times\mathbb P^b)_k\}$;
3. $\{p:\exists a,b\ \ (X_p\times\mathbb A^a)_k\cong(X_1\times\mathbb A^b)_k\}$;
4. $\{p: (X_p\times W)_k\cong(X_1\times W)_k\}$;
5. $\{p:\exists$ vector bundles $E$ on $(X_p)_k$ and $F$ on $(X_1)_k$ with $\mathbb P(E)\cong\mathbb P(F)\}$.

All five sets coincide.

*Proof.* Each $X_p$ is smooth projective with $\kappa=0$, hence not uniruled, and stays so after any extension of the field. By Theorem 3 with the indicated $\pi,\rho$, membership in any of sets 2–5 implies $(X_p)_k\cong(X_1)_k$. Conversely, an isomorphism $X_p\cong X_1$ gives membership in sets 2–5 with $a=b$ and $E,F$ trivial. So all five sets equal set 1, which is c.e.-complete by the input theorem. Upper bounds over $\overline{\mathbb Q}$ and $\mathbb C$ come from Theorem 1. For set 5, also enumerate finite presentations of locally free sheaves. Over an arbitrary field of characteristic 0 the set is the same set of rational parameters, by the input theorem and Theorem 3 applied over that field. $\square$

**Relation to the sources.** Liang's Theorem B shows that $E_{n,k}[\mathbf w]\cong E_{*,k}[\mathbf w']$ is undecidable for smooth rational affine hypersurfaces, which is cancellation of affine factors in the affine category, over every field. Theorem 4 is the corresponding statement for smooth projective varieties in characteristic 0. It covers affine-space factors, projective-space factors, rationally connected factors and projective bundles, with the exact hierarchy placement $\Sigma^0_1$-complete, and by Corollary 2 no fixed-target variant of it can be harder.

### 5. Derived equivalence on the same family

**Proposition 5 (CONDITIONAL).** Suppose $X_p$ and $X_1$ are derived equivalent only when they are isomorphic, for rational $p$. Then $\{p:D^b(X_p)\simeq D^b(X_1)\}$ is $\Sigma^0_1$-complete.

*Proof.* The upper bound is Theorem 1(c), and the lower bound is Theorem 4.1 under the hypothesis. $\square$

The hypothesis is **open**. Two facts make it nontrivial.

- The building blocks of $X_p$ are K3 surfaces of Picard rank five, and such surfaces can have non-isomorphic Fourier–Mukai partners.
- Orlov's blowup formula gives $D^b(X_p)=\langle D^b(C_p),\dots,D^b(C_p),D^b(W)\rangle$, and the centres $C_p$ are mutually isomorphic. So the obvious derived invariants are constant in $p$.

### 6. A barrier for derived equivalence

**Remark 6.** The two standard ways of deducing isomorphism from derived equivalence go through the canonical or anticanonical ring. Bondal–Orlov covers $\pm K$ ample, and Kawamata (J. Differential Geom. 61 (2002)) gives K-equivalence when $\pm K$ is big. Both read off isomorphism or birationality from data that is effectively bounded. For smooth projective varieties with $K$ or $-K$ big, the isomorphism problem is decidable. This is recorded by Yasuda (arXiv 2107.09277) for big canonical or big anticanonical sheaf. In the ample case it follows directly: pluricanonical embeddings reduce isomorphism to projective equivalence of two subschemes of $\mathbb P^M$, a first-order sentence over $\bar k$, which is decidable by quantifier elimination.

Consequently any family on which derived equivalence is undecidable *by these reconstruction theorems* is impossible. A proof of undecidability for derived equivalence must use varieties with $\kappa(X)<\dim X$ and $\kappa(-K_X)<\dim X$, for which derived equivalence is genuinely coarser than isomorphism, and must control their Fourier–Mukai partners directly.

## What is new relative to the sources

1. Theorem 1: neither Liang's paper nor our repository notes state the $\Sigma^0_1$ upper bound for derived equivalence of smooth projective varieties via Orlov kernels plus effective direct images, nor its independence of the algebraically closed field.
2. Corollary 2: a clean negative answer to the projective version of Liang's Theorem D. The cause is properness, which is absent from Liang's non-proper DG algebras.
3. Theorem 3: a variant of Iitaka–Fujita cancellation for proper non-uniruled bases and $\mathbb A^1$-chain-connected fibrations, including projective bundles. It is not claimed as a new idea.
4. Theorem 4: new combination. Undecidability, with exact $\Sigma^0_1$-completeness, of stable isomorphism and cancellation of projective-space, affine-space, rationally connected and projective-bundle factors for smooth projective varieties. Liang does the affine case; the repository note ManinGanzOrdinaryIsomorphism treats plain isomorphism only.
5. Proposition 5: reduces derived-equivalence hardness on our family to a single rigidity statement.
6. Remark 6: places the barrier for derived-equivalence hardness outside the big $\pm K$ regime. The decidability input is Yasuda's.

## Enumeration-only data

None. No computation was used.

## Open questions

1. **Derived equivalence.** Is $\bar k$-linear derived equivalence of smooth projective varieties over $\overline{\mathbb Q}$ undecidable, and is it $\Sigma^0_1$-complete with a fixed target? Concretely, for the family $X_p$ of Theorem 4, does $D^b(X_p)\simeq D^b(X_1)$ imply $X_p\cong X_1$? By Remark 6 any positive answer must use varieties with neither $K$ nor $-K$ big.
2. **Positive characteristic.** Over $\overline{\mathbb F}_p$, is isomorphism, or cancellation of $\mathbb P^a$ factors, undecidable for smooth projective varieties? Liang's Theorem B gives the affine answer in every characteristic. Theorem 3 needs non-uniruledness, which in characteristic $p$ does not follow from $\kappa\ge0$ (unirational surfaces of general type exist). The repository family is constructed in characteristic 0 only.
3. **Natural difference-of-c.e. problems in projective geometry.** Is there a natural comparison between smooth projective varieties with a fixed target, beyond the equivalence-type relations of Theorem 1, whose positive set is complete among differences of two c.e. sets? Corollary 2 shows that it cannot be any relation certified by finitely many morphisms or kernels.
4. **Non-linear equivalences.** If $D^b(X_{\overline{\mathbb Q}})\simeq D^b(Y_{\overline{\mathbb Q}})$ as abstract triangulated categories, with $X,Y$ defined over $\mathbb Q$, is there a $\overline{\mathbb Q}$-linear equivalence? A positive answer would extend Theorem 1(c) to Liang's non-linear setting.
