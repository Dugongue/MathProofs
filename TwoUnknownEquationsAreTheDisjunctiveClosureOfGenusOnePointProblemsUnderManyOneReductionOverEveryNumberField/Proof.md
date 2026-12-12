# Two-unknown equations are the disjunctive closure of genus-one point problems under many-one reduction, over every number field: proofs

Status: written proof, not independently audited. Unconditional apart from the confirmed effective Mordell theorem (Alpöge et al., statements 14–16), which is used only to decide components of genus ≥ 2.

## 0. Problems

K is a number field. All objects are given by equations with coefficients in K.

- **D_2(K)**: polynomials F ∈ K[x, y] with a zero in K².
- **HTP_2(K)**: finite systems in the two unknowns x, y with a common zero in K².
- **CUR(K)**: finite systems in any number of unknowns whose zero set has dimension ≤ 1, with a K-point.
- **GO(K)**: nice genus-one curves C/K with C(K) ≠ ∅.
- **GO^Z(K)**: pairs (C, Z), with C a nice genus-one curve and Z a finite Galois-stable set of closed points, such that C(K) ⊄ Z.

By TheGenusOneLayerIsOneTuringDegreePerNumberFieldAndGrowsWithTheField, cited as [HUB], all of these are c.e. and Turing-equivalent to the rank function, a degree g_K. Here we compare them under many-one (≤_m) and disjunctive truth-table (≤_dtt) reductions.

## 1. Same-unknown Boolean closure

**Lemma 1.1.** HTP_2(K) ≡_m D_2(K), and D_2(K) is closed under finite disjunction by a many-one map.

*Proof.* Let M/K be a field extension of degree k and N its norm form in k variables. For a ∈ K^k, N(a) = 0 iff a = 0. So the system f_1 = ⋯ = f_k = 0 has the same K-zeros as the single equation N(f_1, …, f_k) = 0. Disjunction: F = 0 or G = 0 has a K-solution iff F·G = 0 has one, after renaming both instances to the same unknowns x, y. ∎

Conjunction of two independent instances is not available: it needs four unknowns. This is the source of every open question in §5.

## 2. Genus-one points with exclusions reduce many-one to one two-unknown equation

**Theorem 2.1.** GO^Z(K) ≤_m D_2(K), uniformly in K.

*Proof.* We describe a total algorithm that, given (C, Z), outputs F ∈ K[x, y] such that F has a zero in K² iff C(K) ⊄ Z. "Output YES" means: output the fixed polynomial x (which has K-zeros). Throughout, finite sets of closed points are computed by primary decomposition and factorisation over K, and K-rationality of a closed point (residue field K) is decidable.

**Step A (affine open with no new K-points).** Cut C with a hyperplane, giving a finite set of closed points. If one of them is a K-point not in Z, output YES. Otherwise let Z″ be the union of Z and these points. Then (Z″ ∖ Z)(K) = ∅, so

  C(K) ⊄ Z ⇔ U(K) ≠ ∅,  U := C ∖ Z″.

**Step B (coordinates).** Let D := Σ_{Q ∈ Z″} Q (a K-rational reduced effective divisor) and D′ := kD with deg D′ ≥ 3. Then |D′| embeds C projectively normally in ℙ^M (Mumford: degree ≥ 2g + 1 suffices). Choose a basis s_0, …, s_M of H^0(C, D′) with div(s_0) = D′, and put f_i := s_i/s_0. By projective normality,

  O(U) = ⋃_j L(jD′) = K[f_1, …, f_M].

**Step C (a finite birational plane model).** Search for a, b ∈ K^M such that:
- (i) u := Σ a_i f_i has a pole at every point of Z″, that is, Σ a_i s_i does not vanish at any point of Z″(K̄);
- (ii) K(u, v) = K(C) for v := Σ b_i f_i.

Both conditions are checkable: (i) by evaluation, (ii) by computing the degree of the map C → ℙ^2 onto its image. The good pairs form a nonempty Zariski-open set. For (i) this is clear. For (ii): there are finitely many fields between K(u) and K(C), and the span of the f_i lies in none of the proper ones, since it generates K(C). So the search terminates.

Then u^{−1}(∞) = Z″, so u: U → 𝔸^1 is finite, and φ := (u, v): U → 𝔸² is finite and birational onto its image Γ = {F = 0}, with F irreducible and computed by elimination. Let ν: C → Γ̄ ⊂ ℙ^2 be the normalisation of the projective closure (the morphism extending φ). We maintain two invariants for the current plane model (Γ, ν):

- **(S1)** ν^{−1}(Γ) ⊆ U: points of Z″ never land in the affine plane.
- **(S2)** No K-point of U lands on the line at infinity.

Initially both hold, because ν^{−1}(line at infinity) = {poles of u or v} = Z″.

**Consequence of (S1) and (S2).** Let γ ∈ Γ(K).
- If γ is a smooth point of Γ, then ν^{−1}(γ) is a single point. It is Galois-fixed, hence in C(K), and it lies in U by (S1).
- If γ is singular, ν^{−1}(γ) is a finite K-scheme. Call γ *good* if it has a K-point and *bad* otherwise.

Conversely, every P ∈ U(K) has ν(P) ∈ Γ(K) by (S2). Hence: if Γ has no bad singular K-points, then Γ(K) ≠ ∅ ⇔ U(K) ≠ ∅.

**Step D (remove bad points).** Compute the singular K-points of Γ (finitely many) and their preimages.
- If one is good, output YES. This is correct: its preimage is a point of U(K) by (S1).
- If none is bad, output F. This is correct by the consequence above.

Otherwise take a bad γ = (a, b) of multiplicity μ ≥ 2. Compute the finite set ν^{−1}(Γ ∩ {u = a}). If it contains a K-point P with v(P) ≠ b, output YES (P ∈ U(K) by (S1)). Otherwise pass to the chart

  w := (v − b)/(u − a),  F′(u, w) := F(u, b + w(u − a)) / (u − a)^μ,

and let Γ′ = {F′ = 0}, the strict transform of Γ under the blow-up of γ in this chart. ν′: C → Γ̄′ is again the normalisation, because the coordinate change is birational.

(S1) still holds: a point of C landing in the affine (u, w)-plane has u finite, so it is not a pole of u, so it is not in Z″.

(S2) still holds: a K-point P of U goes to infinity in the new chart only if u(P) = a and w(P) = ∞, that is, v(P) ≠ b. Such points were just excluded. Points with u(P) = a and v(P) = b lie over the bad point γ, so they are not K-points.

**Termination.** Let δ(Γ) be the sum of the δ-invariants of the affine singular points of Γ. Points of Γ off the line u = a are unchanged. Points of Γ ∩ {u = a} other than γ leave the affine chart. The points of Γ′ on {u = a} are the infinitely near points of γ, and the standard formula δ_γ = μ(μ − 1)/2 + Σ δ_{γ′} over infinitely near γ′ (Brieskorn–Knörrer, *Plane Algebraic Curves*, §8.4) gives δ(Γ′) ≤ δ(Γ) − μ(μ − 1)/2 < δ(Γ). So Step D repeats at most δ(Γ) times and then outputs YES or a polynomial F_final with

  F_final has a zero in K² ⇔ U(K) ≠ ∅ ⇔ C(K) ⊄ Z. ∎

**Corollary 2.2.** GO(K) ≤_m D_2(K) (take Z = ∅).

## 3. The many-one top and the disjunctive closure

**Theorem 3.1.** Uniformly in K:
(a) CUR(K) ≡_m D_2(K) ≡_m HTP_2(K);
(b) D_2(K) ≤_dtt GO^Z(K) and GO^Z(K) ≤_m D_2(K). So D_2(K) is, up to many-one equivalence, the closure of GO^Z(K) under finite disjunction;
(c) GO(K) ≤_m GO^Z(K) ≤_m D_2(K).

*Proof.* (b), first half. Given F ∈ K[x, y]:
- If F = 0, output a constant YES query.
- Otherwise compute the components of {F = 0} over K.
- A component that is not geometrically irreducible has its K-points among the finitely many points where it meets its conjugates. Compute them.
- For a geometrically irreducible component X_i, compute its singular K-points. Any such point is a K-point of X; if one exists, answer YES.
- Otherwise compute the normalisation C_i of the projective closure, its genus g_i, and the finite set Z_i of points over singular points and points at infinity. Then X_i(K) ≠ ∅ ⇔ C_i(K) ⊄ Z_i.
  - g_i = 0: decidable by Hasse–Minkowski, and C_i(K) is then either empty or infinite.
  - g_i ≥ 2: C_i(K) is finite and computable by effective Mordell (Alpöge et al., statements 14–16, confirmed).
  - g_i = 1: emit the query (C_i, Z_i) ∈ GO^Z.

The answer is the disjunction of the queries, or a constant if a component was decided YES (or if no query remains, a constant NO). Second half: Theorem 2.1.

(a) CUR ≤_m D_2: decompose the zero set into components, as above. Zero-dimensional components and non-geometrically-irreducible components have computable finite sets of K-points. Curve components are treated as in (b), now with the normalisation of each component in its ambient space. This gives a disjunction of GO^Z instances (or a decided answer). Map each GO^Z instance to D_2 by Theorem 2.1 and take the product (Lemma 1.1). D_2 ≤_m CUR: a nonzero F defines a plane curve, and F = 0 is sent to a fixed YES instance. HTP_2 ≡_m D_2 is Lemma 1.1.

(c) GO is GO^Z with Z = ∅. ∎

**Remark 3.2 (where BLIN_3 and GT_2 sit).** HTP_2(K) ≤_m BLIN_3(K) (FewLeftUnknownsOverEveryNumberField, Theorem 1.1(2)), so D_2(K) ≤_m BLIN_3(K). The reductions BLIN_3 ≤ GO^Z and GT_2 ≤ GO in the literature are Turing reductions. Whether they can be made disjunctive, which would put BLIN_3 ≡_m D_2, is not settled here.

## 4. Conjunction inside one Jacobian

**Proposition 4.1.** Let C_1, C_2 be genus-one curves over K with K-isomorphic Jacobians E and coprime periods dividing given m_1, m_2 (for example, given K-rational divisors of coprime degrees m_1, m_2). Then one can compute a genus-one curve C_3 with Jacobian E such that

  C_3(K) ≠ ∅ ⇔ C_1(K) ≠ ∅ and C_2(K) ≠ ∅.

*Proof.* Fix isomorphisms Jac C_i ≅ E (decidable, by comparing j-invariants and twists). The classes α_1, α_2 ∈ H^1(K, E) have coprime orders, so α_1 + α_2 = 0 iff α_1 = α_2 = 0. Let C_3 be the torsor of class α_1 + α_2, the contracted product C_1 ∧^E C_2 = (C_1 × C_2)/E with E acting by (x, y) ↦ (x + P, y − P).

It is computable by Galois descent. Choose closed points on C_1 and C_2, and let M be the Galois closure of their residue fields. Over M both curves become E, with explicit translation cocycles a_σ, b_σ ∈ E(M), and C_3 is the twist of E by the cocycle a_σ + b_σ acting by translations.

Changing the isomorphisms by automorphisms of E replaces α_2 by ζα_2 with ζ ∈ Aut(E). This does not change the conclusion, since ζα_2 has the same order as α_2. ∎

Together with the primary decomposition of GenusOnePointProblemsOfPeriodPrimeToTheDegreeAreManyOneInvariantUnderFiniteExtensionsOfNumberFields (Theorem 2.3: C(K) ≠ ∅ iff each q-primary torsor Pic^{e_q}_C has a point), this shows that on a fixed Jacobian, GO is many-one closed under conjunction of coprime-period instances, and every instance splits into prime-power-period instances.

## 5. What is open

1. **D_2(K) ≤_m GO(K)?** It would make GO(K) many-one closed under disjunction up to equivalence. Conversely, GO^Z(K) ≤_m GO(K) together with a many-one disjunction gadget for GO would give it. No construction of a genus-one curve with points iff one of two given genus-one curves has points is known, even for curves with the same Jacobian and equal periods.
2. **The set {(E, k) : rank E(K) ≥ k}** is c.e. and in g_K. Reducing it many-one to D_2(K) needs conjunctions of independent point conditions (k independent points), which two unknowns cannot express directly.
3. **BLIN_3(K) ≡_m D_2(K)?** See Remark 3.2.

## References

- D. Mumford, *Varieties defined by quadratic equations* (projective normality in degree ≥ 2g + 1).
- E. Brieskorn and H. Knörrer, *Plane Algebraic Curves* (δ-invariant under blow-up).
- J. W. S. Cassels; S. Lichtenbaum (torsors, period and index).
- L. Alpöge et al. (Dec 2026, confirmed), statements 14–16 (effective Mordell); M. Bhargava and A. Burungale (arXiv 2612.08971), through the hub package.
- Repository packages: TheGenusOneLayerIsOneTuringDegreePerNumberFieldAndGrowsWithTheField; FewLeftUnknownsOverEveryNumberField; TwoLeftUnknownBilinearSystemsAreNPCompleteAndTheCurveLayerIsDecidableOverEveryNumberField; GenusOnePointProblemsOfPeriodPrimeToTheDegreeAreManyOneInvariantUnderFiniteExtensionsOfNumberFields.
