# The rank–excess wall law for block geometries: proofs

Status: informal, not independently audited.

K is an infinite field. "Modulo Theorem A" means: using Theorem A of DesarguesForcingAndTheConcurrenceWallAtThree. That theorem says that faithful realisability in P²(K) of line-schemes with every line of exactly 3 points (point-degree ≤ 8) is equivalent to Th_∃⁰(K), uniformly. It rests on the unaudited degree-4 construction of BoundedDegreeConcurrenceUniversality. 𝒯 denotes that class of schemes. As in the companion package, we assume that every point of T ∈ 𝒯 lies on a line and that T has ≥ 2 points.

## 0. Block geometries and walls

A *block geometry* G = (X, ℬ) is a set X of points and a family ℬ of distinct subsets of X (blocks). A *scheme* (𝒫, 𝒮, I) is *faithfully realisable* in G if there are injections 𝒫 → X and 𝒮 → ℬ under which p ∈ B ⟺ (p, B) ∈ I.

Equivalently, the scheme is a finite induced substructure of the two-sorted structure (X, ℬ, ∈). Real(G) is therefore the age of that structure (see the package ExistentialTheoriesAsAgesAndTheLimitsOfWalls).

Real_{≤s}(G) and Real_{=s}(G) restrict to schemes with all blocks of size ≤ s, respectively = s. When Real(G) is many-one equivalent to Th_∃⁰(K), the *wall* d*(G) is the least s with Real_{=s}(G) (equivalently Real_{≤s}(G)) equivalent to Th_∃⁰(K).

**Axioms.** Let r ≥ 2. There is a notion "in general position" for finite sets of points such that the following hold.

- (GP) For every N there are N points every subset of which is in general position.
- (F) *Free below r.* Let B be a set of ≤ r − 1 points in general position. Call a subset of ℬ_B = {blocks ⊇ B} *small* if it lies in a finite union of sets of the form {β} and {β ∈ ℬ_B : q ∈ β}, where B ∪ {q} is in general position and q ∉ B. Then ℬ_B is not small.
- (U) *Uniqueness at r.* r points in general position lie on exactly one block β(B). That block contains no point q ∉ B such that B ∪ {q} is in general position.
- *Excess at r:* some two distinct blocks share ≥ r points. *No excess:* any two distinct blocks share ≤ r − 1 points.

**Theorem L (lower bounds).**
1. Under (GP) and (F), every scheme with blocks of size ≤ r − 1 is faithfully realisable.
2. Under (GP), (F), (U) and no excess, a scheme with blocks of size ≤ r is realisable iff no two of its blocks share r points. This is decidable in polynomial time.

Consequently d*(G) ≥ r, and d*(G) ≥ r + 1 when there is no excess, for every K whose Th_∃⁰ is not polynomial-time.

*Proof.* Place the points so that every set of them is in general position (by (GP)).

1. Place the blocks one at a time. A block with point set B (|B| ≤ r − 1) must lie in ℬ_B, avoid the finitely many other declared points, and differ from the blocks already placed. The excluded set is small, so by (F) a choice exists.
2. *Necessity:* if two declared blocks share r points, their images are distinct blocks sharing r points, which no excess forbids. *Sufficiency:* send a block with |B| = r to β(B). By (U) it contains no other declared point. Two such blocks with different r-sets are different, because β(B) contains no point of B′ ∖ B. A block with the same r-set as another is excluded by hypothesis. Blocks of size < r are placed as in 1, avoiding also the blocks β(·) already chosen. ∎

**The law.** Let G be a block geometry over an infinite field K satisfying (GP), (F), (U), with Real(G) ≡ Th_∃⁰(K). Then

  d*(G) = r if G has excess at r, and d*(G) = r + 1 otherwise.

Theorem L proves the lower bound in general. We prove the upper bound in every instance below. The general upper bound is a conjecture.

## 1. Lines and flats (from the companion package)

GrassmannianWallsForPointFlatIncidences proves:

- Lines in P^n: r = 2, no excess, d* = 3.
- k-flats in P^n (2 ≤ k ≤ n − 1): r = k + 1, excess (two k-flats can meet in a (k−1)-flat), d* = k + 1.

Both agree with the law. There, general position means "any ≤ n + 1 points independent", and (F), (U) are Propositions 1.1–1.2 of that package.

## 2. Circles: the Miquelian inversive plane

Let L/K be a quadratic field extension. M(K, L) has:

- points: P¹(L) = L ∪ {∞};
- circles: the sets g(P¹(K)) for g ∈ PGL₂(L).

PGL₂(L) maps circles to circles and acts transitively on points.

**Lemma 2.1.** The circles through ∞ are exactly the sets {∞} ∪ (aK + b), with a ∈ L^× and b ∈ L. These are the affine K-lines of L ≅ K², each with ∞ added.

*Proof.* Let C = g(P¹(K)) ∋ ∞, say ∞ = g(t₀) with t₀ ∈ P¹(K). PGL₂(K) is transitive on P¹(K) and preserves it, so choose h ∈ PGL₂(K) with h(∞) = t₀. Then C = (g∘h)(P¹(K)), and g∘h fixes ∞, so it is z ↦ az + b. Conversely, each such map sends P¹(K) to {∞} ∪ (aK + b). ∎

**Lemma 2.2.**
- Three distinct points lie on exactly one circle, and two distinct circles share ≤ 2 points. So r = 3 and there is no excess.
- Axioms (GP), (F), (U) hold, with "general position" meaning "no four of the points concyclic".

*Proof.*
- *Uniqueness.* Move one of the three points to ∞. The circles through ∞, z₁ and z₂ are the affine K-lines through z₁ and z₂. There is exactly one: z₁ + K(z₂ − z₁).
- *(GP).* In K-coordinates on L = K², a circle through ∞ is an affine line. A circle not through ∞ is the image of a line under z ↦ 1/z followed by an affine map, which is a proper Zariski-closed curve of degree ≤ 2. Finitely many such curves do not cover K² when K is infinite. So points can be added one at a time off every circle through three earlier points.
- *(F) for |B| = 2.* Move one point to ∞. The circles through ∞ and z are the K-lines through z, one for each direction in P¹(K), an infinite set. Containing a further q fixes one direction, and each "≠ β" excludes one circle.
- *(F) for |B| = 1.* Move the point to ∞. The circles are all affine K-lines. A finite union of pencils (lines through given q's) and single lines omits, in a fixed direction, all but finitely many of the infinitely many parallels.
- *(F) for |B| = 0.* Clear.
- *(U).* Uniqueness was proved above. A fourth point in general position is not concyclic with the three. ∎

**Theorem M.** In M(K, L):

1. every scheme with circles of size ≤ 2 is realisable;
2. circles of size ≤ 3 are realisable iff no two circles share 3 points;
3. Th_∃⁰(K) ≤ Real_{=4}(M(K, L)), uniformly and in polynomial time, modulo Theorem A;
4. Real(M(K, L)) ≤ Th_∃(K; s, t), where θ² = sθ + t for a generator θ of L. This is parameter-free when s, t lie in the prime field, e.g. for ℂ/ℝ and ℚ(i)/ℚ.

So d*(M(K, L)) = 4 = r + 1.

*Proof.* Items 1–2 are Theorem L with Lemma 2.2.

*Item 3.* First, a scheme T ∈ 𝒯 is realisable in P²(K) iff it is realisable in A²(K), with lines as affine lines. Given a projective realisation, pick a line at infinity that avoids all declared points and differs from all declared lines.

Let T^∞ be T with one new point ∞ added to every line. All its blocks have exactly 4 points.

- *Soundness.* Take a faithful realisation of T^∞ in M(K, L) and apply g ∈ PGL₂(L) sending the image of ∞ to ∞. The other points become distinct points of L = A²(K). Every block contains ∞, so by Lemma 2.1 it is an affine K-line with ∞ added. Incidences, non-incidences and distinctness carry over. This gives a faithful affine realisation of T.
- *Completeness.* Reverse the argument: line ↦ line ∪ {∞}.

*Item 4.* Write points as homogeneous pairs over L, and L = K ⊕ Kθ. For distinct a, b, c, d, concyclicity says that the cross-ratio [a,c][b,d] / ([a,d][b,c]) lies in K. Here [x, y] = x₀y₁ − x₁y₀. Write the numerator as N = n₀ + n₁θ and the denominator as D = d₀ + d₁θ. Since D ≠ 0, concyclicity is the polynomial equation n₀d₁ − n₁d₀ = 0 over ℤ[s, t].

- Represent each declared circle by three distinct auxiliary points on it.
- Non-incidence and distinctness are disjunctions of inequations. Each becomes Σ mᵢzᵢ = 1. ∎

*Remark (native gadget).* Miquel's theorem is a closure theorem on 8 points and 6 four-point circles (the faces of a cube). Five concyclic faces force the sixth. It is the natural circle analogue of the Desargues gadget, and it would make "virtual circles". We do not need it, because the point ∞ transports Theorem A. The cost is that ∞ has unbounded degree. Removing that point is open.

## 3. Smooth conics: Cremona transport

The blocks are the smooth conics of P²(K), that is, the zero sets of ternary quadratic forms q with nonzero half-discriminant

  Δ(q) = 4a₀₀a₁₁a₂₂ + a₀₁a₀₂a₁₂ − a₀₀a₁₂² − a₁₁a₀₂² − a₂₂a₀₁²,

where q = Σ_{i≤j} a_ij x_i x_j. The condition Δ(q) ≠ 0 characterises smoothness in every characteristic. We use only the following, all classical. A smooth conic with a K-point has infinitely many K-points, and they determine q up to scalars. A line meets it in ≤ 2 points. Through 5 points with no three collinear there is exactly one conic, and it is smooth.

**Lemma 3.1.**
- r = 5 and there is no excess: two distinct smooth conics share ≤ 4 points.
- (GP), (F), (U) hold, with "general position" meaning "no three collinear, no six on a conic".

*Proof.*
- *No excess.* Five common points of a smooth conic have no three collinear, so they determine the conic.
- *(GP).* The general-position conditions are finitely many non-vanishing minors.
- *(F).* For j ≤ 4 points in general position, the conics through them form a linear system of dimension 5 − j ≥ 1. Its smooth members form a nonempty open subset (for j = 4 the pencil has at most three singular members). Its base locus is exactly the j points. So "contains q" cuts out a proper linear subsystem.
- *(U).* Five points in general position lie on one conic, it is smooth, and by (GP) it contains no sixth point. ∎

**Theorem C.** For smooth conics in P²(K):

1. every scheme with blocks of size ≤ 4 is realisable;
2. blocks of size ≤ 5 are realisable iff no two blocks share 5 points;
3. Real_{=6} ≡ Th_∃⁰(K), uniformly and in polynomial time, modulo Theorem A.

So d* = 6 = r + 1.

*Proof.* Items 1–2 are Theorem L.

*Upper bound in 3.* A smooth conic is given by 6 coefficients with Δ ≠ 0. Incidence is q(x) = 0. The negative conditions are handled as before.

*Lower bound in 3.* For T ∈ 𝒯, let T^c be T with three new points I, J, M added to every line. Every block has exactly 6 points. Let E₁, E₂, E₃ be the coordinate points and T₀ = {xyz ≠ 0}. The standard quadratic transformation σ(x:y:z) = (yz : xz : xy) is a bijective involution of T₀.

The conics through E₁, E₂, E₃ are q = a·yz + b·xz + c·xy. For them Δ(q) = abc, so they are smooth iff abc ≠ 0. For p ∈ T₀ with σ(p) = (X:Y:Z), we have q(p) = aX + bY + cZ, because X = yz, Y = xz and Z = xy. Hence

  p ∈ {q = 0} ⟺ σ(p) ∈ {aX + bY + cZ = 0}   (p ∈ T₀).

A smooth such conic meets the triangle xyz = 0 only in E₁, E₂, E₃. On z = 0 the equation becomes cxy = 0 with c ≠ 0, and similarly on the other sides.

- *Soundness.* Take a faithful realisation of T^c.
  - I, J, M are distinct and lie on a smooth conic, so they are not collinear. A projectivity sends them to E₁, E₂, E₃ and preserves smooth conics.
  - Each point p of T lies on some block and is not I, J or M, so p ∈ T₀.
  - Send p ↦ σ(p) and each block a·yz + b·xz + c·xy = 0 to the line aX + bY + cZ = 0. By the displayed equivalence this preserves incidence and non-incidence. σ is injective on T₀, and distinct conics have non-proportional (a, b, c), hence distinct lines.
  - The result is a faithful realisation of T in P²(K).
- *Completeness.* Take a faithful realisation of T in P²(K). Choose E₁, E₂, E₃ one at a time, generically:
  - each off every declared line;
  - each off every line joining a declared point to an earlier E_i.

  After a projectivity, they are the coordinate points. Now every declared point lies in T₀, and every declared line aX + bY + cZ = 0 has abc ≠ 0. Apply σ and send the lines to the smooth conics a·yz + b·xz + c·xy = 0. Put I, J, M = E₁, E₂, E₃, which lie on every block. Incidence, non-incidence and distinctness hold by the displayed equivalence. ∎

## 4. Smooth plane cubics: a test case with excess

The blocks are the smooth plane cubics, so r = 9: nine general points impose independent conditions on the 10-dimensional space of cubics.

- *Excess.* By Cayley–Bacharach, the cubics through 8 general points form a pencil with a 9th base point. When the base points are rational and distinct, two smooth members share 9 points. Example: for char K ≠ 2, 3, the pencil spanned by x(x−z)(x+z) and y(y−z)(y+z) has the nine distinct base points {0, ±1}² (with z = 1), and its general member is smooth.
- *(F) below 9.* For j ≤ 8 general points the linear system has dimension 9 − j ≥ 1 and contains smooth members. Its base locus is the j points plus, for j = 8, one further point. Generic declared points avoid that further point. So Theorem L(1) gives d* ≥ 9.

The law predicts d*(cubics) = 9: two declared cubics through the same 9 points should force a Cayley–Bacharach condition strong enough to encode collinearity. **Open.** No upper bound is proved here.

## 5. Summary of instances

| geometry over infinite K | r | excess | wall proved | law |
|---|---|---|---|---|
| lines in P^n | 2 | no | 3 | 3 |
| planes / k-flats in P^n (k ≥ 2) | k+1 | yes | k+1 | k+1 |
| circles of M(K, L) | 3 | no | 4 | 4 |
| smooth conics in P² | 5 | no | 6 | 6 |
| smooth cubics in P² | 9 | yes | ≥ 9 | 9 |

The forcing gadget in each proved case:

- **lines:** Desargues;
- **k-flats:** a pair of blocks;
- **circles:** Desargues transported through the derived affine plane at a point;
- **conics:** Desargues transported by the quadratic Cremona map.
