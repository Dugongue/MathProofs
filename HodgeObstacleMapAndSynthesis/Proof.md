# HodgeObstacleMapAndSynthesis — definitions, statements, proofs

Status line: written proof, not independently audited; the Hodge conjecture remains open.

Conventions. Varieties are over ℂ unless stated; cohomology has ℚ-coefficients unless ℤ is written. HC(X) means: every class in Hdg^p(X) = H^{2p}(X,ℚ) ∩ H^{p,p} is a ℚ-combination of classes of algebraic subvarieties. "Generic" for a family means "on the geometric generic fibre", equivalently (Theorem B) on a very general fibre.

## 0. Literature status (verified from the arXiv sources)

0.1 (Markman, arXiv 2502.03415, Thm "algebraicity"). For every d > 0 and K = ℚ(√−d), the Hodge–Weil classes of every polarized abelian sixfold of Weil type with multiplication by K and discriminant −1 are algebraic. Method: Orlov's equivalence D^b(X×X) → D^b(X×X̂) applied to F₁^∨ ⊠ F₂ for K-secant sheaves F_i on an abelian threefold X; descent to a semiregular reflexive twisted sheaf on a quotient Y of X×X̂; the Buchweitz–Flenner semiregularity theorem for twisted sheaves; globalisation by countability of the algebraicity locus. The semiregularity proof "is special to genus 3".

0.2 (Markman, same paper, Corollary). HC holds for all abelian fourfolds. Ingredients: 0.1; Schoen's degeneration of discriminant −1 Weil sixfolds to products (Weil fourfold of arbitrary discriminant) × (Weil abelian surface) [Schoen, Compositio Math. 114 (1998), Prop. 10]; Moonen–Zarhin; Ramón Marí.

0.3 (Markman, arXiv 2509.23403, Corollary). HC holds for all abelian varieties of dimension ≤ 5 (adds Tankeev for simple abelian varieties of prime dimension and Moonen–Zarhin, Thm 0.2, for non-simple fivefolds).

0.4 (André, Prog. Math. 102 (1992)). HC for abelian varieties of CM type reduces to algebraicity of Weil classes on abelian varieties of split Weil type.

0.5 Open Weil cases: sixfolds of discriminant ≠ −1; eightfolds of every discriminant; higher. The mechanism "HC for split Weil 2(n+1)-folds ⇒ HC for all Weil 2n-folds" (the repository's hodge/ programme, report `agent2_weil_cycles.md`, called there discriminant compensation) is the general-n form of Schoen's Prop. 10 degeneration; it should be credited to Schoen.

## 1. Obstacle types

Definition 1.1 (instrument). An instrument is a rule I assigning to each pair (X, α) of a smooth projective variety and a rational Hodge class some datum I(X, α) in a set, such that I extends to a larger class 𝒞 ⊇ {smooth projective} of pairs (Y, β) (for example: compact Kähler manifolds with rational Hodge classes; varieties with integral Hodge classes; families; Hodge structures alone). A method factors through I if its verdict "α is algebraic" depends only on I(X, α).

Definition 1.2 (types). An obstacle O to a method class M is
- GENUINE if there is a theorem exhibiting (Y, β) ∈ 𝒞 with β not algebraic (not of the required form) and I(Y, β) = I(X, α) for some (X, α) the method must handle; then no method factoring through I proves the target (this is the trivial direction of barrier transfer: a function of I cannot separate inputs I does not separate);
- RELATIVIZED (to I, escaped by J) if O is proved only for methods factoring through I, and J is a strictly finer instrument for which no such pair (Y, β) is known;
- ARTEFACT if O's hypothesis never holds in the frontier case, or its proof is wrong;
- REDUCED (to Y) if a full proof shows the blocked step is equivalent to (or implied by) a strictly weaker or more checkable statement Y.

Remark 1.3. Example of GENUINE: Voisin (2002) produces compact Kähler (Y, β), β a rational Hodge class not in the span of Chern classes of coherent sheaves, so every method whose output depends only on Hodge-theoretic and coherent-analytic data available on all compact Kähler manifolds cannot prove HC. Atiyah–Hirzebruch, Kollár and Benoist–Ottem do the same for ℤ-coefficients. In both cases the escape is forced: use projectivity (an ample class, Chow/Hilbert schemes) or ℚ-coefficients. The Σ⁰₁ witness search over relative Hilbert schemes uses both, so neither genuine barrier applies to it.

## 2. The Weil family and its dense algebraic set

Sections 2–3 are a short independent derivation, used in the obstacle table. The full version is in the companion package HodgeSandwichAndUniformWitnessReductions (Theorems B and C). It adds definability of S_B over ℚ̄, the André–Oort refinement and the Σ⁰₁ form.

Setup 2.1. Fix n ≥ 1, an imaginary quadratic field K, and δ ∈ ℚ^×/Nm K^× of sign (−1)^n. Let V = K^{2n} with a K-hermitian form H of signature (n, n) and determinant δ. Let D be the space of complex structures J on V_ℝ commuting with K, such that K acts on (V_ℝ, J)^{1,0} with both embeddings of multiplicity n and E_H(x, y) := Tr_{K/ℚ}(H(x, y)/√−d) (sign normalised) satisfies E_H(Jx, x) > 0 for x ≠ 0. D is the bounded symmetric domain of SU(n, n) (Weil; van Geemen, Thm 5.2 and 6.12), connected, of dimension n². Let Λ ⊂ V be a lattice, Γ ⊂ SU(H)(ℚ) a neat arithmetic subgroup preserving Λ, S = Γ\D (a smooth quasi-projective variety, Baily–Borel), f: 𝒜 → S the universal family of polarized abelian 2n-folds of Weil type, L a relatively ample line bundle. The Weil space W = ∧^{2n}_K H^1(A, ℚ) ⊂ H^{2n}(A, ℚ) is a 2-dimensional ℚ-local system, trivial because Γ ⊂ SU(H) acts on ∧^{2n}_K V by det = 1; its sections are Hodge on every fibre (Weil). Fix a ℚ-basis α₁, α₂ of flat sections.

Lemma 2.2 (an E^{2n} point in every Weil family). Let E = ℂ/O_K. There is x₀ ∈ D with A_{x₀} isogenous to E^{2n}.

Proof. Hermitian forms over K/ℚ are diagonalizable, and are classified up to isometry by rank, determinant in ℚ^×/Nm K^× and signature (Landherr). Hence H ≅ diag(a₁, …, a_{2n}), a_j ∈ ℚ^×, with a₁, …, a_n > 0 > a_{n+1}, …, a_{2n} and ∏ a_j ∈ δ. Write V = ⊕ K e_j orthogonally and V_ℝ = ⊕ (K ⊗ ℝ) e_j, identify K ⊗ ℝ = ℂ by a fixed embedding σ, and let J₀ act as multiplication by i on the summands with a_j > 0 and by −i on those with a_j < 0. J₀ commutes with K; K acts on the (1,0)-part of a positive summand by σ and of a negative summand by σ̄, so both embeddings occur n times. On the j-th summand E_H(J₀x, x) = c · a_j · ε_j · |x_j|² with ε_j = sign(a_j) and a constant c fixed by the sign normalisation, hence it is positive for all j. So J₀ ∈ D. The lattice Λ is commensurable with ⊕ O_K e_j, so A_{x₀} is isogenous to ∏ ℂ/O_K, where ℂ carries the structure i or −i; ℂ/O_K with the conjugate complex structure is the conjugate curve Ē, and Ē ≅ E since O_K is stable under complex conjugation. ∎

Lemma 2.3. Every Hodge class on an abelian variety isogenous to a power of a CM elliptic curve is a polynomial in divisor classes; in particular the Weil classes at such points are algebraic.

Proof. For products of elliptic curves the Hodge ring is generated by divisor classes (Tate; Murasaki; Imai, "On the Hodge groups of some abelian varieties"). An isogeny φ: A → B induces isomorphisms of rational Hodge rings compatible with φ^*, φ_*, and φ^* of a divisor is a divisor, so the property transfers. ∎

Lemma 2.4 (density). Let Σ ⊂ S be the image of SU(H)(ℚ)·x₀. Every point of Σ is isogenous to A_{x₀}, and Σ is dense in S in the analytic topology, hence Zariski-dense.

Proof. For g ∈ SU(H)(ℚ), the polarized Hodge structure (Λ, g J₀ g^{−1}) is isomorphic via g^{−1} to (g^{−1}Λ, J₀); g^{−1}Λ is commensurable with Λ, so A_{g x₀} is isogenous to A_{x₀}. SU(H) is a connected simply connected semisimple ℚ-group, so SU(H)(ℚ) is dense in SU(H)(ℝ) (real approximation; e.g. Platonov–Rapinchuk, Thm 7.7). SU(H)(ℝ) ≅ SU(n, n) acts transitively on D, and the orbit map is open, so SU(H)(ℚ)·x₀ is dense in D and its image is dense in S. An analytically dense subset of an irreducible variety is Zariski-dense. ∎

Corollary 2.5 (PROVED). Every Weil family (n, K, δ) contains an analytically dense countable set Σ of CM points at which all Hodge classes, in particular all Weil classes, are algebraic. No input from absolute Hodge theory, André's motivated cycles or the claimed CM-HC preprints is needed for this.

## 3. Witness degree and the sandwich on the Weil family

Definition 3.1. For t ∈ S and a class γ ∈ H^{2n}(A_t, ℚ), wdeg(γ) is the least B such that m γ = [Z⁺] − [Z⁻] for an integer 1 ≤ m ≤ B and effective codimension-n cycles Z^± with deg_L Z^± ≤ B; wdeg(γ) = ∞ if γ is not algebraic. Put w(t) = max(wdeg(α₁,t), wdeg(α₂,t)) and S_B = {t ∈ S : w(t) ≤ B}.

Lemma 3.2 (closedness). Each S_B is Zariski-closed in S.

Proof. Embed 𝒜 ⊂ ℙ^N_S by a power of L. Reduced pure-dimensional subschemes of fibres of bounded degree form a bounded family, so finitely many Hilbert polynomials occur (Kollár, Rational curves on algebraic varieties, I.3 and I.6). An effective cycle Σ c_i V_i of degree ≤ B has c_i ≤ B and finitely many patterns (c_i, deg V_i). Let P_B be the finite disjoint union, over patterns and over m ≤ B, of fibre products over S of the relevant relative Hilbert schemes (with reduced structure). P_B → S is proper (relative Hilbert schemes of fixed polynomial are projective over S) and P_B has finitely many connected components. On a connected component C, the class [Z⁺(p)] − [Z⁻(p)] − m α_{π(p)} is a flat section of the pulled-back local system (the cycle class of the fibres of a flat family is locally constant; the α_i are flat), so its vanishing is open and closed on C. Hence M_{B,i} = {p : m α_{i,π(p)} = [Z⁺] − [Z⁻]} is a finite union of components, π(M_{B,i}) is closed, and S_B = π(M_{B,1}) ∩ π(M_{B,2}) is closed. ∎

Theorem B (PROVED). For a Weil family (n, K, δ) as in 2.1 the following are equivalent:
(i) the Weil classes are algebraic on every fibre;
(ii) the Weil classes are algebraic on a very general fibre (equivalently on the geometric generic fibre);
(iii) there are B and a Zariski-dense set T ⊂ S with w ≤ B on T;
(iv) there is B with w ≤ B on a Zariski-dense subset of the CM set Σ of Lemma 2.4;
(v) the variational Hodge conjecture holds for the local system W on S (a flat section of W that is algebraic at one point is algebraic at every point).
Moreover, under (i) w is bounded on all of S: there is B with S_B = S.

Proof. (iii) ⇒ (i): T ⊂ S_B with S_B closed (Lemma 3.2) and T Zariski-dense give S_B = S. (iv) ⇒ (iii): take T inside Σ. (i) ⇒ moreover-clause: S = ∪_B S_B is a countable union of closed subsets of an irreducible complex variety, so by Baire some S_B is all of S. The moreover-clause gives (iii) and (iv) (Σ ⊂ S = S_B). (ii) ⇒ (i): if every S_B were a proper closed subset, the very general locus (complement of a countable union of proper closed subsets) together with ∪_B S_B would exhibit S as a countable union of proper closed subsets, contradicting Baire. (i) ⇒ (ii), (i) ⇒ (v): immediate. (v) ⇒ (i): at x₀ the Weil classes are algebraic (Lemmas 2.2, 2.3); flat transport and (v) give algebraicity everywhere. The equivalence of "very general" and "geometric generic fibre" is the standard spreading argument (an algebraic cycle on the generic fibre spreads over a dense open; conversely a cycle on a very general fibre comes from a component of P_B dominating S, which gives one on the geometric generic fibre). ∎

Corollary B.1 (REDUCTION of the CM-point gap; PROVED). On each open Weil family, the function w is finite at every point of the explicit countable dense set Σ, and HC for the generic member is equivalent to the boundedness of w on some Zariski-dense subset of Σ. All of the content of the open case is uniformity of witness degree; none of it is pointwise algebraicity at special points.

Remark B.2 (why uniformity is real content). Transport of a witness along an isogeny φ of degree N multiplies degrees by a power of N, and the points of Σ are reached from x₀ by isogenies of unbounded degree. So the naive bound on Σ diverges, and (iv) requires a construction uniform in the isogeny. This squares the repository's uncomputable-witness-degree family (report `agent4_logic_obstructions.md`: E_i × E'_e, minimal isogeny-cycle degree uncomputable): there the classes are graph classes that exist only at isolated points of a Hodge locus, i.e. they are not flat sections; Theorem B concerns flat sections, for which witness degree is necessarily bounded once the generic case holds. Flatness is the dividing line between "witness degree bounded on the family" and "witness degree unbounded or uncomputable".

Remark B.3 (logic form; sketch, not claimed). Points of Σ are given by finite data g ∈ SU(H)(ℚ) and are defined over ℚ̄. At such a point Hdg^n is spanned by products of divisors and the cup-product pairing on Hdg^n is non-degenerate (Hodge–Riemann relations, Lefschetz standard conjecture known for abelian varieties), so "w(t) ≤ B" is equivalent to an intersection-number condition on finitely many components of a ℚ̄-Hilbert scheme, which is decidable by elimination. Granting this, "w ≤ B on Σ" is Π⁰₁ for each B, and generic Weil HC on (n, K, δ) is Σ⁰₂: ∃B ∀t ∈ Σ, w(t) ≤ B. An a priori degree bound D(B) on the closed set S_B in a fixed compactification would make each fixed-B instance a finite check: w ≤ B at any finite subset of Σ lying on no hypersurface of degree ≤ D(B) implies S_B = S. Making D(B) explicit is left open.

Proposition B.4 (Markman's route is an instance; PROVED). If a coherent (possibly twisted) sheaf on one fibre deforms over a Euclidean-open U ⊂ S with Chern character spanning W in the sense of 0.1, then S_B ⊇ U for some B and S_B = S.

Proof. Each fibre over U carries a deformed sheaf; ch is a polynomial in Chern classes, each algebraic of degree bounded on compact subsets of U (a flat family over a relatively compact neighbourhood has bounded Chern-class degrees). So U' ⊂ S_B for a Euclidean-open U' ⊂ U and some B; U' is Zariski-dense; apply Lemma 3.2. ∎

So both live routes, local deformation (semiregularity) and pointwise construction at CM points, terminate in the same criterion S_B = S, and the obstacles in front of them are respectively "semiregularity beyond genus 3" and "uniformity over the Hecke orbit".

## 4. Synthesis theorem: one criterion behind every live route

Companion packages cited below: N = HodgeNoGoBarrierCalculus, U = HodgeSandwichAndUniformWitnessReductions, F = WeilFrontierObstacleErasure (all in this collection).

Theorem S (PROVED, by assembly). Let S be a Weil family (n, K, δ), with W the Weil local system and S_B as in 3.1. Then:
(a) generic HC_W on S ⟺ S_B = S for some B ⟺ w bounded on a Zariski-dense subset of the CM set Σ (Theorem B here; U, Theorem C) ⟺ a Σ⁰₁ sentence (U, B7 and C), so if true it is provable in PA;
(b) a semiregular (possibly twisted) object at one point of S, whose normalized Chern character has a nonzero Weil component that stays Hodge on S, gives S_B = S (F, Theorem 8; Proposition B.4 here);
(c) a construction on a proper special subvariety Z ⊊ S, or at isolated special points without degree control, proves HC_W at most on the Hecke translates of Z, and gives nothing generic (F, Lemma 5.3; U, B5);
(d) every method whose verdict depends only on the functorial closure of off-middle Hodge classes under cup product, Pontryagin product, polarized Fourier transform and K-isogenies is blind to W on a Weil-generic A (N, Theorem 1.3, Proposition 1.4, Corollary 1.5); pure Künneth tensors at product points are blind too (F, Theorem 7).

Proof. (a), (b) and (c) are the cited statements. For (b): the object deforms over a Euclidean neighbourhood (Buchweitz–Flenner; Markman's twisted version), and Proposition B.4 applies. (d) is N, Corollary 1.5 together with F, Theorem 7. ∎

Reading. (d) explains why about twenty repository no-gos look alike: they all go through one Weil-blind instrument. (c) explains why special-point constructions stall. (a) and (b) show the two surviving routes target the same closed-set condition S_B = S, via different sufficient inputs: uniform degree, or one semiregular object.

## 5. Obstacle table (the ten largest obstacles, final verdicts)

| # | Obstacle | Type | Erased by | Status |
|---|---|---|---|---|
| 1 | No a priori bound on witness degree (the core construction gap) | REDUCED | Per family: generic HC ⟺ uniform bound on a dense set ⟺ Σ⁰₁ (Thm B; U, B, B7, C). Per class: β computable ⟺ HC ∧ Hodge rank upper semicomputable (U, D3) | Bound non-effective where known (Weil fourfolds, disc −1 sixfolds; U, C2). Effective bound OPEN |
| 2 | Semiregularity beyond Markman's genus-3 case (eightfold wall) | REDUCED | One semiregular object at one point suffices (F, Thm 8). Semiregularity of Φ(F₁⊠F₂) ⟺ σ, τ¹ injective on both factors (F, Thm 9). On abelian fourfolds σ injective ⟺ κ^G: HT² → Ext²(F,F)^G surjective, which needs χ_G ≤ 30 − 2ext¹_G (F, Thm 10) | Criterion (M4) on genus-4 Jacobians OPEN. The 8-fold twisted step is CONDITIONAL |
| 3 | Non-split Weil sixfolds | REDUCED | To split eightfolds by Schoen's degeneration (F, Thm 2). Alternatively to (U₆), a uniform bound on Sh(3, d), or (S₆), one semiregular object, which cannot be a box product (F, Thm 7). X×X̂ points are split, so Markman's start never occurs on non-split families | OPEN |
| 4 | Variational Hodge conjecture (flat transport of algebraicity) | REDUCED | On each Weil family, VHC for W ⟺ generic HC_W (Thm B (v)), using the E^{2n} point (Lemma 2.2) | OPEN |
| 5 | CM-point gap (algebraic at a countable dense set does not propagate) | REDUCED to pure uniformity | The dense E^{2n}-isogeny class already has algebraic Weil classes (Cor 2.5; U, C), with no CM-HC input needed. Hecke transport cannot produce the bound (Remark B.2; F, Cor 5.2) | Uniformity OPEN |
| 6 | Absolute Hodge (Deligne) and motivated (André) do not imply algebraic | RELATIVIZED | Instrument: comparison/Galois data, blind by design. No transfer barrier against polarization-using methods on abelian varieties unless HC fails (N, Thm 2.4(a)) | Standing; not a barrier to the witness search |
| 7 | Integral failures (Atiyah–Hirzebruch, Kollár, Benoist–Ottem; parity) | GENUINE for ℤ targets | Kills integral-target methods forever (Thom realization, exact integral Mukai vectors). Escape: ℚ-coefficients. Integral parity no-gos applied to rational HC are ARTEFACTS (N, F1) | Confirmed |
| 8 | Kähler failure (Voisin 2002) | GENUINE for polarization-free methods | Kills every method using only Hodge plus coherent-analytic data valid on compact Kähler manifolds. Extended to Weil-type tori in every dimension 2n ≥ 4 for Chern characters, modulo analytic GRR (N, Thm 2.4). Escape: use the polarization (Hilbert schemes) | Confirmed |
| 9 | Field of definition (ℂ vs ℚ̄) | REDUCED for families with flat Hodge classes | S_B is defined over ℚ̄. One ℚ̄-generic algebraic fibre gives a uniform bound everywhere (U, B, B1). For a single complex variety outside such a family the reduction still needs absolute Hodge of the Hodge locus (Voisin) | Partially erased |
| 10 | Ansatz and logic no-gos of the repository (~330 heading-level statements in about 10 instrument families) | Mostly RELATIVIZED; several ARTEFACT; one GENUINE per family F0/F9 | Charge family: one Weil-blind instrument, escaped at special fibres such as (E×E)ⁿ by non-K-equivariant operations followed by transport (N, §1; Prop 1.7). Box-product: new, relativized (F, Thm 7). ARTEFACTS: smoothing/local-analytic, Schottky wall, EdGFS parity on the Weil locus, Fano-of-lines (reformulation), Polarization-Twisting, uncomputable witness degrees (period-coded presentation; N 4.3, U D6). GENUINE: Shoenfield (kills ZFC-independence routes), Satake weight-1 (kills weight-1 transfers, Deligne's classification; F) | Typed (N §6, F table) |

## 6. Corrections recorded (to the frontier as commonly stated and to the repository's hodge/ programme)

1. Frontier: HC is known for all abelian varieties of dimension ≤ 5 (Markman 2509.23403). The first open abelian dimension is 6.
2. Report `agent2_weil_cycles.md`: "discriminant compensation" is Schoen's 1998 Prop. 10 mechanism, here in general n. Credit Schoen.
3. MASTER_SYNTHESIS, "centered-divisor ansatz rigorously ruled out": overstated. The ext² formula is correct, but semiregularity is sufficient, not necessary, for deformation (N, Prop 3.1: L ⊕ L).
4. Reports `c1r3_markman_n3_to_n4_split_eightfolds.md` §3 and `hodge-literature-crossover__w5_l4_weil_eightfolds_and_markman_n4_wall.md` Wall 2 ("ker σ ≥ 5 for all δ, D"): overclaim. The proved bound is ker σ ≥ χ + 2ext¹ − 30 (F, Thm 10). The Schottky wall (Wall 1) is an artefact (F, Thm 8).
5. Report `hodge-literature-crossover__w_l1_motivated_cycles_delta01_census_zywina.md` §2.2(2), "dim Hdg computable for all abelian varieties": unproved. The algorithm does not terminate in general (U, A3).
6. Report `agent4_logic_obstructions.md` Thm 3.1: the "constant-rank algebraic family" is a Noether–Lefschetz sequence. The uncomputability comes from the period-coded presentation, so it is an ARTEFACT (U, D6; N, 4.3).
7. Report `r22_a4_gpc_kz_revmath_and_explicit_g32_mtc.md` Thm 1.4 (period-indistinguishability) holds only for theorem-level transcendence. Report `r8_a2_schottky_and_linfty_obstruction.md` Thm 3 needs a very general ppav, so it is an artefact on the Weil locus (N, §7).

## 7. Honest scope

The Hodge conjecture is open, and so are its first open abelian cases (non-split Weil sixfolds, Weil eightfolds). Nothing in this collection proves a new case. Of the ten largest obstacles: two are GENUINE and their kill-sets are now stated exactly (integral targets; polarization-free methods). One is RELATIVIZED with no barrier left against polarized methods (absolute Hodge). Six are REDUCED to two explicit statements: a uniform witness-degree bound on a dense CM isogeny class, or criterion (M4) on abelian fourfolds. The repository's ansatz no-gos are typed, and most collapse into one Weil-blind instrument. The computability layer turns each open Weil case into a Σ⁰₁ sentence and rules out an independence outcome for it unless it is false.


