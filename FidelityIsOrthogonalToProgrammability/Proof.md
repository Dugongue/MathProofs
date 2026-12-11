# Proofs — fidelity is orthogonal to programmability

Status: informal, not independently audited.

## 0. Conventions

**Programmable** (FullGateLawForExistentialUniversality): a structure M is programmable if there are a pp-formula φ(s, t; z̄) = ∃ȳ ψ(s, t, z̄, ȳ) (ψ a conjunction of atoms), a pp-interpreted abelian group (Q, +), elements p₁, p₂ ∈ Q and parameters b̄ with M ⊨ φ(e·p₁, n·p₂; b̄) ⟺ n ∈ W_e for all e, n ∈ ℕ.

**Instance family and witness sets of φ.** Instances are pairs i = (e, n) ∈ ℕ²; the witness set is Wit_φ(e, n) = {ȳ : M ⊨ ψ(e·p₁, n·p₂, b̄, ȳ)}.

**Fidelity** (FidelityHierarchyOfReductionsFoundations): a reduction from problem P to problem P′ consists of an instance map r and, for each instance i, a map of solution spaces between Sol_P(i) and Sol_{P′}(r(i)); fidelity n means that this map is an equivalence of n-truncations, uniformly in i (pointwise, effective or natural). Fidelity ∞ with the identity as the solution map is the strongest case in every uniformity.

**Rectangular / Mal'tsev** (RectangularityObstructionAcrossDecidabilityCountingAndGeometry, Theorem 1): if a structure has a Mal'tsev polymorphism m (m(a, a, c) = c, m(a, c, c) = a), every pp-definable relation is rectangular, any two sections of a pp-formula (parameters included among the section variables) are equal or disjoint, and the structure is not programmable.

## 1. Theorem 1 (orthogonality)

**Construction.** Given M and a programmable φ as above, let W = {(i, ȳ) : i ∈ ℕ², ȳ ∈ Wit_φ(i)} and let M_φ be the one-sorted structure with domain D = ℕ² ⊔ W and one binary relation U = {(i, (i, ȳ)) : (i, ȳ) ∈ W}. Write f : W → ℕ², f(i, ȳ) = i, so U is the graph of f read as a relation from ℕ² to W.

The problem P′ is: given i ∈ ℕ², does ∃w U(i, w) hold in M_φ? Its witness set at i is Wit′(i) = {(i, ȳ) : ȳ ∈ Wit_φ(i)}.

**Reductions.** r(e, n) = (e, n) is the identity on instances in both directions, and ȳ ↦ (i, ȳ) is a bijection Wit_φ(i) → Wit′(i), natural in every sense (it is a renaming of the same data), with inverse (i, ȳ) ↦ ȳ. Hence P and P′ are equivalent at fidelity ∞, pointwise, effectively and naturally, and in particular they have the same yes-instances {(e, n) : n ∈ W_e}.

**Mal'tsev polymorphism of M_φ.** Define m : D³ → D by

1. m(a, b, c) = c if a = b;
2. otherwise m(a, b, c) = a if b = c;
3. otherwise, if a, b, c ∈ W and f(a) = f(b), m(a, b, c) = c;
4. otherwise m(a, b, c) = a.

Rules 1–2 give the Mal'tsev identities. m is idempotent, so it also preserves any singleton (constants may be added). We check that m preserves U: let (k_j, w_j) ∈ U for j = 1, 2, 3, so k_j = f(w_j); we need f(m(w₁, w₂, w₃)) = m(k₁, k₂, k₃).

- w₁ = w₂: m(w̄) = w₃ with f-value k₃; and k₁ = k₂, so m(k̄) = k₃.
- w₁ ≠ w₂, w₂ = w₃: m(w̄) = w₁ (value k₁); k₂ = k₃, so m(k̄) = k₃ = k₁ if k₁ = k₂, and m(k̄) = k₁ by rule 2 otherwise.
- w₁ ≠ w₂ ≠ w₃, k₁ = k₂: rule 3 gives w₃ (value k₃); rule 1 gives m(k̄) = k₃.
- w₁ ≠ w₂ ≠ w₃, k₁ ≠ k₂: rule 4 gives w₁ (value k₁); m(k̄) = k₁ by rule 2 (if k₂ = k₃) or rule 4.

Equality is preserved by any operation. So m is a Mal'tsev polymorphism of M_φ, and by Law IV, Theorem 1, M_φ is not programmable (with or without parameters). ∎

**Remarks.** (a) P′ has the same Turing degree as P (Σ⁰₁-complete), so M_φ is a further example of (U1) without (U2), in the sense of UniversalityLadderAndTheIndependenceProperty. (b) The construction does not depend on M being countable; if M is uncountable so is W, and the reduction is still the identity on data. (c) Nothing here contradicts Law I: M_φ does not pp-interpret M; the reduction is not an interpretation. That is the point — programmability is a property of the definable presentation (which pp-interpretations preserve), and solution spaces do not record it.

## 2. Theorem 2 (what the levels transport)

(−1) A many-one reduction preserves membership, hence transports decidability backwards and Σ⁰₁-hardness forwards. Fixed-instance universality (U2) is not transported (Theorem 1).

(0) A parsimonious reduction r preserves |Sol(i)|. If r is polynomial-time, FP and #P-hardness of counting transfer along it; so the counting rungs of the feasible ladder (Law II) are invariants of polynomial-time fidelity-0 equivalence. ∎

(1) For an orbit problem ORB(G, X) take as solution space at (x, y) the action groupoid 𝒯(x, y) = T(x, y)//Stab(x): objects g ∈ T(x, y), morphisms g → gs for s ∈ Stab x. By the torsor lemma (TorsorLawForOrbitAndIsomorphismProblems, Theorem 1), Stab x acts on T(x, y) freely and transitively when x ∼ y. A free transitive action groupoid is connected with trivial automorphism groups, hence equivalent to the one-object trivial groupoid; when x ≁ y it is empty. So 𝒯(x, y) is (−1)-truncated (a proposition), and for finite G its groupoid cardinality Σ_{components} 1/|Aut| equals [x ∼ y]. The discrete set T(x, y) has cardinality |Stab x|·[x ∼ y]. Thus a fidelity-1 reduction between orbit problems is the same as a many-one reduction, and the set-level count differs from the groupoid count exactly by the stabiliser order — the counting collapse of Law V. ∎

## 3. Theorem 3 (structure axis)

By TwistUniversalityAndTheLocalGlobalGap (1191b8a, Theorem 1; resolution step checked in 20a2074 via Kollár's functorial resolution and Poonen's Theorem 1.3), for every c.e. set W there is a smooth projective X/ℚ with an involution whose quadratic twists X^{(d)} have a rational point iff d = p_n with n ∈ W. All X^{(d)} are isomorphic over ℚ̄. A reduction that factors through ℚ̄-isomorphism classes sends all instances d to the same output, so it is constant on the family and cannot reduce the family's (Σ⁰₁-complete, for W Σ⁰₁-complete) point problem to anything. Fidelity level never enters: the obstruction is that the reduction forgets the Galois descent datum, which is the structure axis ∞⁺. ∎

## 4. Theorem 4

Restated from the source packages, which carry the proofs: FidelityReducibilityArithmeticalComplexityAndBlindness (58a0aab: finite-type pointwise = effective = spectrum inclusion, Π⁰₂-complete; MRDP at fidelity 0 vs single-fold) and FidelityOfTheBridgesForWilliamsProblem (7ad2aad).
