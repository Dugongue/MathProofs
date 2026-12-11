# The trap-field law, final dichotomy: definitions and proofs

Status: written proof, not independently audited.

Conventions are those of UpstairsSpecialSetsAreH10OfTheTrapField (§0 there): structures expand (ℂ, +, ·) by constants for all algebraic numbers, ∃⁺ means positive-existential, field inequations are allowed (x ≠ y ⇔ ∃z (x − y)z = 1). H10(k) is Hilbert's tenth problem over a number field k. Bhargava–Burungale (arXiv 2611.16130, 2612.08971): ℤ is Diophantine in ℚ and in every totally real field, so H10 of a totally real field is Σ⁰₁-complete.

This package closes the remaining open items of the round-2 trap-field law: Siegel q-coordinates (§1), the graph of j (§2), CM-power exponentials (§3) and the universal abelian scheme (§4). §5 states the final law. The Shimura-datum side is completed by the companion package QuaternionicSubdataExistOutsideUnitaryDivisionType.

## 1. Siegel q-coordinates: the flip happens at U(ℤ)

Let 𝔥_g be Siegel space and U(ℤ) = Sym_g(ℤ) acting by translations Z ↦ Z + B. Put N = g(g + 1)/2 and

  q: 𝔥_g → (ℂ^×)^N,  q_{kl}(Z) = e^{2πi Z_{kl}} (k ≤ l).

q is constant exactly on U(ℤ)-orbits (an integral symmetric B shifts every entry by an integer), so q identifies U(ℤ)∖𝔥_g with an open subset of (ℂ^×)^N, the q-chart at the Siegel cusp. Let Q_g = q(𝔥_g^CM), where 𝔥_g^CM is the set of special (CM) points. For g = 1 this is the set Q_CM of QCoordinatesAlreadyFlipAndTheGraphOfJDefinesZ.

**Lemma 1 (one imaginary quadratic field suffices).** Let K be imaginary quadratic and Z ∈ 𝔥_g ∩ Sym_g(K). Then Z is a CM point.

*Proof.* Λ = ℤ^g + Zℤ^g is a lattice in ℂ^g because Im Z is positive definite. Λ ⊗ ℚ = ℚ^g + Zℚ^g has ℚ-dimension 2g and lies in K^g, which has ℚ-dimension 2g, so Λ ⊗ ℚ = K^g. Multiplication by elements of K is ℂ-linear and preserves K^g, so K ⊆ End⁰(A_Z) for A_Z = ℂ^g/Λ. Since Λ is commensurable with O_K^g, A_Z is isogenous to E^g with E = ℂ/O_K, which has complex multiplication. So A_Z is of CM type and Z is special. ∎

**Lemma 2.** CM points of 𝔥_g have algebraic entries (Shimura).

For m ≥ 1 index the coordinates of (ℂ^×)^{mN} by (r, k, l), r ≤ m, k ≤ l. A ℚ-subspace W ⊆ ℚ^{mN} is *positive* if W ⊗ ℝ contains a vector b whose m blocks (b_{r,kl}), read as symmetric g × g matrices, are all positive definite. Since this cone is open and W(ℚ) is dense in W(ℝ), a positive W contains such a b in W(ℚ). Torsion cosets ζH_W are as in the g = 1 package.

**Theorem 3.** Let V, W′ ⊆ G_m^{mN} be closed subvarieties defined over ℚ̄.
(a) Unconditionally: if some torsion coset ζH_W ⊆ V with W positive satisfies ζH_W ⊄ W′, then (V ∖ W′) ∩ Q_g^m ≠ ∅.
(b) Assuming Schanuel's conjecture, the converse holds.
(c) Assuming Schanuel's conjecture, ∃⁺Th(ℂ, Q_g) is decidable. Unconditionally the procedure never answers "true" wrongly.

*Proof.* (a) Write ζ = q(a) with a ∈ ℚ^{mN} (blockwise symmetric). For b ∈ W(ℚ) with positive definite blocks, Z_b = a + ib has entries in ℚ(i) and blocks in 𝔥_g, so each block is a CM point by Lemma 1. Then q(Z_b) = ζ·e^{−2πb} ∈ ζH_W ∩ Q_g^m. The admissible b form a nonempty open subset of W(ℚ); in coordinates of H_W ≅ G_m^d the points e^{−2πb} fill a Euclidean-dense subset of an open box in ℝ_{>0}^d, hence a Zariski-dense subset of H_W. So some q(Z_b) avoids W′ ∩ ζH_W.

(b) Let y = q(Z) ∈ (V ∖ W′) ∩ Q_g^m, with entries τ_k of Z algebraic (Lemma 2). Let Rel = {c ∈ ℚ^{mN} : Σ c_kτ_k ∈ ℚ}, W = Rel^⊥, and choose ζ with y ∈ ζH_W (for integral c ∈ Rel, y^c is a root of unity). Choose τ_{k_1}, …, τ_{k_d} with 1, τ_{k_1}, …, τ_{k_d} ℚ-linearly independent, d = dim W. Schanuel applied to 2πi, 2πiτ_{k_1}, …, 2πiτ_{k_d} gives trdeg ℚ(π, y_{k_1}, …, y_{k_d}) ≥ d + 1, so y is a generic point of ζH_W over ℚ̄. Hence ζH_W ⊆ V and ζH_W ⊄ W′. For c ∈ Rel, Σ c_k Im τ_k = 0, so Im Z ∈ W ⊗ ℝ, and its blocks are positive definite: W is positive.

(c) As in the g = 1 case: disjunctive normal form, quantifier elimination over ℚ̄, the finitely many maximal torsion cosets of each V (Laurent; computable by Aliev–Smyth), and two checks: positivity of a rational subspace (a first-order statement over ℝ, decidable by Tarski) and non-containment (radical membership). Witness cosets lie in maximal ones, and both properties pass to larger cosets. "True" answers are correct by (a), "false" answers by (b) under Schanuel. ∎

**Corollary 4 (Siegel tower).**
- Upstairs, ∃⁺Th(ℂ, 𝔥_g^CM) is Σ⁰₁-complete (trap field ℚ, through the modular slice; round-1 and round-2 packages).
- In the q-chart, ∃⁺Th(ℂ, Q_g) is decidable under Schanuel, and neither ℚ nor ℤ is ∃⁺-definable there.
- Downstairs, ∃⁺Th(ℂ, CM points of A_g) is decidable, CONDITIONAL on effective André–Oort for A_g as claimed in Hexagon 2612.01220.

This answers round-2 open question 1 of QCoordinatesAlreadyFlipAndTheGraphOfJDefinesZ. The pattern set asked for there ("which ℚ-linear relation patterns among entries of CM period matrices are realizable") is exactly the set of positive rational subspaces: Lemma 1 shows CM points are as plentiful as points with entries in a single ℚ(i).

**Remark 5 (only the full U(ℤ) flips).** For a partial quotient by a sublattice U′ ⊊ Sym_g(ℤ) that leaves a diagonal entry linear, the trap survives. For g = 2 and U′ spanned by E₂₂ and E₁₂ + E₂₁, the chart is (Z₁₁, e^{2πiZ₁₂}, e^{2πiZ₂₂}). The set {x : ∃y (x, 1, y) ∈ chart image of 𝔥_2^CM} is IQ⁺: the condition e^{2πiZ₁₂} = 1 makes Z₁₂ an integer, which a translation in U′ removes, and diag(x, Z₂₂) is CM iff both entries are. So ℚ is ∃⁺-definable (round-1 Theorem 1) and the theory is Σ⁰₁-complete.

**Remark 6 (orthogonal tube domains).** The same proof works for the tube-domain chart V ⊗ ℝ + iC of an orthogonal datum of signature (2, n) over ℚ with U(ℤ) a lattice in V. The analogue of Lemma 1 holds: if Z ∈ V ⊗ K, the period ω = (−q(Z), Z, 1) is isotropic with coordinates in K, so ω and ω̄ span a rational positive plane P = ⟨Re ω, Im ω⟩, and the Mumford–Tate group is the torus SO(P), so the point is special.

## 2. The graph of j: Σ⁰₁-hard, in Σ⁰₂, hardness lives on atypical witnesses

Let Γ_j = {(τ, j(τ)) : τ ∈ 𝔥} and Γ_exp = {(x, e^x) : x ∈ ℂ}.

**Theorem 7.**
(a) ∃⁺Th(ℂ, Γ_j) and ∃⁺Th(ℂ, Γ_exp) are Σ⁰₁-hard and lie in Σ⁰₂. Neither is in Π⁰₁.
(b) Call a witness of a disjunct *typical* if, after substituting w = j(u) (resp. w = e^u) for every graph atom, the remaining analytic system Φ = 0 in N variables has c ≤ N equations and dΦ has rank c at the witness. The set of sentences having a disjunct with a typical witness is computably enumerable, and every such sentence is true.

*Proof.* (a) Hardness for j: ℤ = {x : j(i + x) = 1728 ∧ j(ρ + x) = 0} (QCoordinatesAlreadyFlipAndTheGraphOfJDefinesZ, Theorem 1). Hardness for exp: ℚ = {x : ∃y∃z (yz = 1 ∧ e^y = 1 ∧ e^{xy} = 1)}, since y ∈ 2πiℤ ∖ {0} and xy ∈ 2πiℤ force x ∈ ℚ, and x = a/b is witnessed by y = 2πib; then Bhargava–Burungale (ℤ Diophantine in ℚ) gives Σ⁰₁-hardness.

Upper bound. Put a sentence in disjunctive normal form and eliminate inequations. A disjunct says: ∃x ∈ U with P_k(x, j(x_{a_1}), …) = 0, where U = {Im x_{a_r} > 0} is open (for exp, U = ℂ^N). Let F = Σ_k |P_k|², a continuous function on U, computable with a computable modulus of continuity on every compact subset (j by its q-expansion with the explicit bound |c(n)| ≤ e^{4π√n}; algebraic constants are computable). The disjunct is true iff there is a compact box B ⊆ U with Gaussian-rational corners such that min_B F = 0. For each B, min_B F is a computable real uniformly in B, and "a computable real equals 0" is Π⁰₁. So truth is ∃B (Π⁰₁), which is Σ⁰₂.

Not Π⁰₁: a Σ⁰₁-hard set in Π⁰₁ would put a Σ⁰₁-complete set in Δ⁰₁.

(b) Let p be a typical witness. Choose c coordinates on which a c × c minor of dΦ(p) is invertible, and fix the other N − c coordinates at Gaussian rationals close to p. By the implicit function theorem the resulting square system has a nondegenerate zero near p. A Gaussian-rational box on which the Krawczyk (interval Newton) test succeeds certifies a zero; such a box exists, and the test is a finite computation with interval enclosures of j and its derivative. Enumerating boxes and coordinate choices gives a c.e. set of certified sentences. A certified zero is a genuine zero, so the sentence is true. ∎

So all the Σ⁰₁-hardness of the graph is carried by atypical (overdetermined or degenerate) witnesses. The ℤ-definition above is of this kind (one variable, two equations), as are the Hecke and CM relations that Ax–Schanuel for j (Pila–Tsimerman) confines to weakly special subvarieties. Whether ∃⁺Th(ℂ, Γ_j) lies in Σ⁰₁ is the question whether atypical witnesses can also be certified. That needs an identity test for j-constants, which is not known unconditionally (compare Richardson's zero test for exp-log constants, which needs Schanuel). It remains OPEN.

## 3. CM-power exponentials: the trap is exactly Diophantine definability of ℚ in K

Let E have CM by an order in the imaginary quadratic field K, G ~ Eⁿ, and P_G = ℚΛ ⊆ Lie G the upstairs torsion set. By Theorem 11(b) of the round-2 package, ∃⁺Th(ℂ, P_G) ≡_m H10(K).

**Theorem 8.**
(a) Let φ(x) be an ∃⁺-formula of (ℂ, P_G) with algebraic constants. Then φ(ℂ) ∩ K is Diophantine over K.
(b) ℚ is ∃⁺-definable in (ℂ, P_G) iff ℚ is Diophantine over K, iff ℤ is Diophantine over K.
(c) ∃⁺Th(ℂ, P_G) ≤_m H10(ℚ), so it is in Σ⁰₁. It is Σ⁰₁-complete iff H10(K) is.

*Proof.* (a) As in Theorem 11(b) there: write P_G = ωM(Kⁿ) with ω transcendental (Schneider) and M ℚ̄-linear. A disjunct of φ(x) reads ∃ȳ ∈ P_G^m, (x, ȳ) ∈ Z with Z constructible over ℚ̄. For algebraic x and u ∈ ℚ̄^{N}, the set {t : (x, tu) ∈ Z} is ℚ̄-constructible, hence finite or cofinite, and contains the transcendental ω iff it is cofinite. Let Z′ = {(x, u) : {t : (x, tu) ∈ Z} is cofinite}, ℚ̄-constructible and computable (ACF eliminates ∃^∞). Then for x ∈ K, φ(x) holds iff ∃k ∈ K^{nm} with (x, M(k)) ∈ Z′. Expanding the coefficients of Z′ in a K-basis of a number field containing them turns this into a finite system of equations and inequations over K in the variables x, k, which is Diophantine over K.
(b) If ℚ is Diophantine over K, relativize to the ∃⁺-definable copy K = R(P_G ∩ Lie E) (Theorem 10 there). Conversely, if φ defines ℚ, then ℚ = φ(ℂ) ∩ K is Diophantine over K by (a). If ℚ is Diophantine over K, so is ℤ, by Bhargava–Burungale (ℤ Diophantine in ℚ). Conversely ℚ = {a/b : a, b ∈ ℤ, b ≠ 0}.
(c) Weil restriction: a system over K becomes a system over ℚ in twice as many variables. ∎

Denef (1975) proved that ℤ is Diophantine in O_K for imaginary quadratic K, so H10(O_K) is undecidable. That does not reach the field: one would need O_K Diophantine in K, the field analogue for K of what Bhargava–Burungale prove for ℚ and for totally real fields. The method there does not cover CM fields, and we do not know a proof. So the answer is: no trap gives ℚ inside K unless ℚ is Diophantine over K (Theorem 8(b)), and that is OPEN. The mixed chart gives nothing new: the fibre over a CM point τ₀ of the universal elliptic curve is ℚ + ℚτ₀ = K again (round-2 Remark 13).

## 4. The universal abelian scheme

Let 𝔄_g → A_g be the universal principally polarized abelian scheme (with level structure), uniformized by 𝔥_g × ℂ^g with coordinates (Z, z). Special points upstairs are {(Z, a + Zb) : Z ∈ 𝔥_g^CM, a, b ∈ ℚ^g}; downstairs they are the torsion points of the CM fibres.

**Theorem 9.**
(a) Upstairs, ∃⁺Th(ℂ, special points of 𝔥_g × ℂ^g) is Σ⁰₁-complete, with trap field ℚ.
(b) Downstairs, ∃⁺Th(ℂ, special points of 𝔄_g) is decidable iff mixed André–Oort for 𝔄_g is effective, that is, iff the special closure of a ℚ̄-subvariety's special points is computable.

*Proof.* (a) The slice z = 0 is 𝔥_g^CM, whose theory is Σ⁰₁-complete (modular slice, trap field ℚ). Membership: special points are algebraic and computably enumerable.
(b) Mixed André–Oort for 𝔄_g is a theorem (Z. Gao, building on André–Oort for A_g by Pila–Shankar–Tsimerman), so special closures are finite unions of special subvarieties. The transfer theorem (EffectiveAndreOortIsExistentialDecidability, Theorem A) applies verbatim to any family of special subvarieties closed under the operations used there, which holds here. ∎

Status of the effective input: the announced pure-Shimura results (Hexagon 2612.01192, 2612.01220) give computable bounds in A_g, and torsion in a single abelian variety over ℚ̄ is effectively computable (Hrushovski, Rémond). What is missing is uniformity in the fibre: an effective lower bound for Galois orbits of torsion points in CM fibres, combined with an effective counting theorem for the mixed uniformization. We do not prove it, and downstairs (b) is OPEN as a decidability statement.

## 5. The final law

**Trap-Field Law (final form).** For the uniformization π: D → Γ∖D of a torus, a semiabelian variety, a Shimura variety or the universal abelian scheme, the special set has three degrees along the tower D → U(ℤ)∖D → Γ∖D:
- **upstairs**, ∃⁺Th ≡_m H10(k) for a trap field k, which is totally real (so Σ⁰₁-complete) in every case except (i) CM powers Eⁿ, where k = K is imaginary quadratic and the degree is exactly H10(K), and (ii) unitary groups of non-split division algebras, which have no proper sub-datum;
- **after the full unipotent quotient** (q-chart at a cusp), ∃⁺Th is decidable under Schanuel, with "true" answers unconditionally correct;
- **downstairs**, ∃⁺Th is decidable iff the André–Oort (resp. Manin–Mumford) statement for Γ∖D is effective;
- the **graph of π itself**, for j and for exp, is Σ⁰₁-hard and in Σ⁰₂, and only atypical witnesses carry the hardness.

| Uniformization | Upstairs | q-chart | Downstairs | Graph |
|---|---|---|---|---|
| exp: ℂ → G_m | H10(ℚ), Σ⁰₁-complete | (no cusp) | decidable (Laurent) | Σ⁰₁-hard, Σ⁰₂ (Thm 7) |
| exp of semiabelian G not ~ CM power | Σ⁰₁-hard; Σ⁰₁-complete under the period conjecture | (none) | decidable (Hrushovski, Rémond) | — |
| exp of Eⁿ, E CM by K | exactly H10(K); Σ⁰₁-complete iff ℚ Diophantine in K (Thm 8) | (none) | decidable | — |
| 𝔥 → Y(1) | Σ⁰₁-complete | decidable under Schanuel | decidable (Scanlon; effective in 2612.01194) | Σ⁰₁-hard, Σ⁰₂ (Thm 7) |
| 𝔥_g → A_g | Σ⁰₁-complete | decidable under Schanuel (Thm 3) | CONDITIONAL on 2612.01220 | — |
| any Shimura datum outside unitary-division type, incl. E₆, E₇ | Σ⁰₁-complete, trap field F (companion package) | — | CONDITIONAL on 2612.01192 | — |
| SU(D, τ), D division of odd prime degree | OPEN (no proper sub-datum) | — | CONDITIONAL on 2612.01192 | — |
| 𝔄_g (mixed) | Σ⁰₁-complete (Thm 9a) | — | ⇔ effective mixed André–Oort, OPEN | — |

*Not-a-renaming check.* None of the instances implies Theorem 3 (it needs Lemma 1, which turns the realizability question into a positivity test), Theorem 7(b) (a structural split of the graph's hardness), or Theorem 8 (an exact identification of the CM-power trap with a classical definability problem). Earlier laws in our programme (Manin laws, operation laws, compactness = certificate length) concern certificate shapes of Diophantine problems over fixed rings and say nothing about uniformizations, cusps or trap fields.

## 6. Open problems

1. Is ∃⁺Th(ℂ, Γ_j) in Σ⁰₁? Equivalently, can atypical witnesses be certified? A modular analogue of Richardson's zero test, under a modular Schanuel conjecture, would suffice for the identity tests involved.
2. Is ℚ Diophantine over an imaginary quadratic field? This decides the CM-power row.
3. Upstairs degree for second-type unitary data.
4. Effective mixed André–Oort for 𝔄_g, even for g = 1.
5. An unconditional Theorem 3(c), which would need algebraic independence of e^{−2π√d₁}, e^{−2π√d₂} for distinct d₁, d₂.
