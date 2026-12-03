# Further cases

Throughout, c is even and ≥ 2 unless stated otherwise. "The hard (2c+1)-manifold" means the manifold M of [AnyFundamentalGroup.md](AnyFundamentalGroup.md) §3, together with its map h: M → X.

## 1. Non-orientable closed manifolds

**Hardness (proved).** Immersibility in R^{m+c} of closed non-orientable m-manifolds is c.e.-complete for every m ≥ 2c+1.

Let N_0 = S¹ ×~ S^{2c} be the mapping torus of a reflection. Its stable tangent bundle is pr^*L, where L is the Möbius line bundle, and its stable normal bundle is also L. Put M′ = M # N_0. By the connected-sum lemma, ν_{M′} = pinch^*(ν_M ∨ L).
- **(⇐)** Take the solution bundle F on M and form F ∨ (L ⊕ ε^{c−1}). Pull it back along the pinch map, then apply Hirsch–Smale.
- **(⇒)** Restrict a rank-c normal bundle to M° = M minus a ball. There w_1 vanishes, so the bundle is orientable. The (⇒) argument of AnyFundamentalGroup §4 uses only:
  - H_c;
  - the slice classes in H_{2c}(M°) = H_{2c}(M);
  - the variable spheres.

  None of these meets the ball.

For m ≥ 2c+2, take products with spheres.

**Decidability for m ≤ 2c−1.** Known (Manin–Weinberger, Thm 3.1(i)).

**m = 2c (plausible).** For closed non-orientable M^{2c}, H^{2c}(M; Q) = 0. The twisted Euler class squares into H^{2c}(M; Z) = Z/2, so there is no rational quadratic condition. What is missing is a twisted version of the base periodicity lemma, for a fibrewise Eilenberg–MacLane space over BZ/2.

## 2. Compact manifolds with boundary

**Any π1 (proved).** For compact orientable manifolds with boundary, immersibility is:
- decidable for m ≤ 2c;
- c.e.-complete for m ≥ 2c+1.

Hardness uses M minus a ball, since Hirsch–Smale applies to compact manifolds with boundary in positive codimension. Decidability holds because H^{2c}(M; Q) = 0 for a connected 2c-manifold with nonempty boundary, which leaves only finite obstructions.

**Simply connected, m = 2c+1 (open in general; decidable with at most two boundary components, see [SimplyConnectedBoundary.md](SimplyConnectedBoundary.md)).** H^{2c}(N; Q) ≅ H_1(N, ∂N; Q) can be nonzero, so test classes exist. The surgery step fails, however:
- a row sphere in a boundary-parallel slice is homologous into ∂N;
- it pairs to zero with every absolute (c+1)-class;
- so its meridian survives and adds a free Euler variable, which relaxes the system.

**Relative problem, with a prescribed immersion germ on ∂M (plausibly decidable at m ≤ 2c).** The obstruction is one inhomogeneous quadratic in H^{2c}(M, ∂M; Q) = Q. The relative Euler bookkeeping has not been written out.

## 3. Equivariant immersions

**Free actions, trivial action on the target (proved).**
- An equivariant immersion is the same as an immersion of the quotient, composed with the covering map. So the cutoffs are those of the quotient.
- Hardness for m ≥ 2c+1 follows from finite covers of the hard manifold.

**Free actions on a linear representation V (plausible).**
- By Gromov's h-principle for ample relations, existence reduces to a bundle monomorphism TQ → M ×_G V.
- That bundle is flat, so the rational picture, and with it the cutoffs, are unchanged.
- **For review:** ampleness in this setting.

**Non-free actions.** Open. Fixed-point strata impose conditions stratum by stratum.

## 4. Fixed closed targets

By Hirsch, M immerses in N iff there are a map f: M → N and a rank-c bundle ν with TM ⊕ ν ≅ f^*TN.

**Stably parallelizable targets (proved).** Examples are tori, spheres, products of spheres and Lie groups. M immerses in N iff M immerses in R^{m+c}:
- (⇐) use a ball;
- (⇒) f^*TN is stably trivial.

All cutoffs therefore transfer unchanged.

**CP^k with m + c = 2k, c ≥ 4 even, m ≥ 2c+2 (proved).** On a single homotopy type, immersibility is c.e.-complete. The base theorem's tests read ν only on:
- connected sums of S^c × S^c, where H² = 0;
- c-spheres, where π_c(CP^k) = 0.

On both, f^*TCP^k is stably trivial.

The case c = 2 is open, because the factor (1 + x²)^{k+1} changes p_1 on the test slices.

**CP^{3c/2} with m = 2c (open).** The rational condition becomes one Diophantine equation

Q_M(u) = P(x),  where  P(x) = Σ_j C(k+1, j)·⟨x^{2j} ∪ p_{c/2−j}(ν_M), [M]⟩.

Here u is the Euler variable in H^c and x ranges over H² in a coset. P has degree c in b_2 variables.
- Indefinite Q_M of large rank is decidable.
- Taking H^c = 0 removes Q_M entirely. For even c ≥ 10 this plausibly gives c.e.-completeness; see [ComplexProjectiveTargets.md](ComplexProjectiveTargets.md).
- c = 4 and c = 8 are open. The first test case is 8-manifolds in CP⁶, where P is quartic.

## 5. Structures with only linear data: decidable

**Stable almost complex structures (proved, any dimension, any π1).** A stable bundle τ lies in the image of realification r: K̃U(M) → K̃O(M) iff

η·[τ] = 0 in K̃O(ΣM),

by the Bott–Wood exact sequence.

The relations between Chern and Pontryagin classes look quadratic but are triangular: p_i(rξ) = 2(−1)^i c_{2i} + (terms in lower classes). Intrinsically, r is an infinite loop map, linear in Chern character coordinates. Decidability follows either:
- from Manin's extension algorithm for rational H-space targets ([arXiv:2007.10632](https://arxiv.org/abs/2007.10632)); or
- from effective computation of K̃U(M), K̃O(M) and r in the stable range, followed by a Smith normal form test.

**Lagrangian and totally real immersions in C^n (decidable).** By Gromov–Lees, existence is equivalent to TM ⊗ C being trivial, which is again a linear condition.

**Almost complex structures on closed 2n-manifolds (no undecidable dimension).** Here simple connectivity is assumed for convenience. M is almost complex iff some stable complex lift y of TM has c_n(y)[M] = χ(M).
- **n odd (proved).** A shift supported on the top cell changes c_n by exactly ±2(n−1)!. So the condition is a finite residue check.
- **n even, middle-only case.** The condition is one integral quadratic equation, decidable by Grunewald–Segal. For n = 2 this recovers Wu's criterion c² = 3σ + 2χ.
- **n even, otherwise.** A Poincaré-dual pair of free directions turns the condition into a divisibility problem. This is proved, modulo p-adic quantifier elimination, when the relevant Betti number is ≥ 2. When it equals 1 it is plausible, via effective Chebotarev.

**k-plane fields.** There is no Diophantine hardness, because a free summand absorbs every relation. Decidability is plausible.

**The lesson.** Hardness needs a non-H-space fibre whose rational k-invariant is a cup square, as for BSO(c) → BSO with p_{c/2} = e², together with many independent test cycles below the top dimension. A single top-degree polynomial condition on a lattice is always defused by a Poincaré-dual free direction.

## 6. Already known or blocked

- **Odd codimension, any π1:** decidable (Manin–Weinberger, Thm 3.1(i); for targets, Epelbaum, [arXiv:2406.07788](https://arxiv.org/abs/2406.07788)).
- **PL immersion in codimension ≥ 3:** decidable (Manin–Weinberger). The smooth and PL problems therefore differ by more than torsion.
- **Topological immersion.** Decidable for even c ≥ 6 and m ≤ 5c/2 − 5; see [TopologicalImmersion.md](TopologicalImmersion.md).
- **Closed embeddings.** A closed embedded oriented submanifold has normal Euler class zero, so immersion-theoretic hardness does not apply; see [ClosedEmbeddings.md](ClosedEmbeddings.md).
- **Normal bundles with sections** reduce to immersions in lower codimension.
- **Spin, spin^c and string structures** are cohomological conditions.
