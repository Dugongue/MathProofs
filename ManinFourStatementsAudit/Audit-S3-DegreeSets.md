# Audit S3: mapping degree sets

S3 (verbatim): "Mapping degree sets. Every symmetric c.e. set containing 0 is the degree set D(M, N) of a pair of closed 8-manifolds; so is every one-signed c.e. set containing 0. Mixed-sign sets such as Z_{≤1} remain open."

## 1. Verdict table

| # | Sentence | Verdict |
|---|---|---|
| 1 | Every symmetric c.e. set A ∋ 0 is D(M,N) for a pair of closed 8-manifolds. | **VERIFIED-MODULO** Sullivan, Topology 14 (1975) fact (i) and its torsion-free-H_1 remark (read); Belolipetsky–Lubotzky, Invent. Math. 162 (2005), Thm 3.1 proof (case G = {e}), Prop 4.1, Rem 5.3 (read); DPRM; and standard facts not re-opened (Mostow rigidity, Gromov's inequality with ‖P‖ = vol/v_3, Mal'cev/Hopfian, the Serre spectral sequence for principal torus bundles). The algebraic core (cross-talk removal, Prop 2.3 of the package) is Lean-verified. Wording needs: "closed, connected, oriented"; the pair depends on A (M and N both: the hyperbolic factor P is chosen with vol(P) > v_3‖Y‖, so N is not a universal target). |
| 2 | So is every one-signed c.e. set containing 0. | **VERIFIED-MODULO** CMV arXiv 2301.13719 Lemmas 3.1, 3.2 (read), Sun–Wang–Wu–Zheng arXiv 0810.1801 Lemma 3.8 (read; the package had read it only through the survey 2607.26926 Lemma 3.11; hypotheses match: closed n-manifolds, n ≥ 3, π₁-surjective, same degree d), Waring g(4) = 19 (Balasubramanian–Deshouillers–Dress, not opened), and sentence 1. The set algebra (intersection principle and D = {0} ∪ T) is Lean-verified from these as named hypotheses. |
| 3 | Mixed-sign sets such as Z_{≤1} remain open. | **OVERSTATED.** Z_{≤1} is open: Costoya–Muñoz–Valverde-Morales–Viruel, arXiv 2607.27993v2 (2 Dec 2026), end of §1: arithmetic progressions with only finitely many positive (or negative) terms "remains open". But "mixed-sign sets" as a class are not open: infinite asymmetric mixed-sign sets were already realised in the literature (2607.27993 Thm A, e.g. Z_{≥0}·{0,1,−2}), and the repository's own packages realise many more (geometric progressions with negative ratio, OneSigned Cor 4; {0} ∪ (1+3Z) and undecidable mixed-sign sets, SignSelecting Thm A; Z_{≤0} ∪ Nm, DegreeSetUnions Thm 4; these three are themselves unaudited). What is open is the general mixed-sign c.e. set, in particular the half-cofinite sets {0} ∪ T ∪ Z_{<0} such as Z_{≤1}. |

Scope words. "every": correct for both classes (c.e., containing 0, symmetric resp. contained in Z_{≥0} or Z_{≤0}). "a pair of closed 8-manifolds": dimension exactly 8 for both M and N in both theorems; the pair varies with the set. "remain open": true for Z_{≤1} (checked against the 2026 literature and an arXiv/web search), false as a blanket statement about mixed-sign sets.

## 2. Corrected wording (for an outside mathematician)

> Every computably enumerable set A ⊆ Z with 0 ∈ A that is symmetric (A = −A), or contained in Z_{≥0}, or contained in Z_{≤0}, is the mapping degree set D(M,N) = {deg f : f: M → N} of some pair (depending on A) of closed, connected, oriented 8-manifolds. With the theorem of Löh–Uschold that every D(M,N) is c.e., these classes of sets are realisable exactly when they are c.e. The proofs are informal and not yet independently refereed; they rest on Sullivan's realisation of trilinear forms by 3-manifolds with torsion-free H_1, on hyperbolic 3-manifolds with trivial isometry group and large b_1 obtained from the proof of Belolipetsky–Lubotzky, on the gluing lemma of Rong–Wang and Sun–Wang–Wu–Zheng, and on DPRM. General mixed-sign c.e. sets remain open; in particular Z_{≤1} = {…, −2, −1, 0, 1}, an arithmetic progression with finitely many positive terms listed as open by Costoya–Muñoz–Valverde-Morales–Viruel, is not known to be a mapping degree set.

## 3. Findings

1. **Sentence 3 overstated** (see table). Location: the summary sentence; the packages themselves (OneSigned §7, SignSelecting §9) correctly say "mixed-sign asymmetric c.e. sets, e.g. ... Z_{≤1}" and realise other mixed-sign sets.
2. **Gluing lemma source now read.** OneSigned (F3) and §9 item 1 say the gluing lemma was read only in the survey 2607.26926, Lemma 3.11. The original is Sun–Wang–Wu–Zheng, *Self-mapping degrees of 3-manifolds*, Osaka J. Math. 49 (2012), arXiv 0810.1801, Lemma 3.8: "f_i: M_i → M_i' a map of degree d between closed n-manifolds, n ≥ 3, f_i surjective on π₁, i = 1, 2. Then there is a map f: M_1#M_2 → M_1'#M_2' of degree d and f is surjective on π₁" (proof: by Rong–Wang a π₁-surjective map can be homotoped so that the preimage of a ball is a ball; degree-d maps of S^{n−1} are homotopic). Iterating gives the k-fold version. The hypotheses match the use in Prop 1. Weakest step 1 of OneSigned is discharged.
3. **Sullivan's torsion-free H_1 now read.** PolynomialMappingDegreeSets §4, Symmetric §8 and others cite it "from memory". Sullivan, Topology 14 (1975) 275–277, fact (i): for any free abelian H of finite rank and skew 3-form μ there is a 3-manifold M with H¹(M) = H and μ_M = μ; in the proof: "Each one however has no torsion in H_1". Verified.
4. **Belolipetsky–Lubotzky reading confirmed.** BL Theorem 1.1 (every n ≥ 2, every finite G, infinitely many compact hyperbolic n-manifolds with Isom(M) = G; Isom is the full isometry group, BL p. 1 with H = Isom(H^n)). BL's Thm 1.1 says nothing about b_1. In the proof of Thm 3.1, case G = {e} (BL "Case 2"), A ⊇ M has index q in K ⊆ Δ, B = AC, and D/M = Δ/M × C/M (BL §3, displayed). Hence B/M = A/M × C/M surjects onto A/M, free of rank 1 + kq(r − 1) by Schreier (BL Prop 2.2). So b_1(B\H³) ≥ 1 + kq(r − 1) ≥ 2, unbounded as x grows. This confirms both UnconditionalAndChiral Lemma 1.4 and SignSelecting Lemma 3.3. Orientability is BL Rem 5.3 (D ⊆ Γ(l) ⊆ SO(n,1); Isom = Isom⁺). With Mostow, Out(π₁P) ≅ Isom(P) = 1, which gives (P2\*).
5. **Self-maps of P.** "deg of a self-map of the hyperbolic piece is ±1 or 0": correct by Gromov (‖P‖ > 0 gives |deg| ≤ 1). In fact degree −1 does not occur: a degree ±1 map is π₁-surjective, hence an automorphism (Hopfian), inner by Mostow plus Isom = 1, so homotopic to id_P and of degree +1.
6. **Cross-talk removal re-derived** (Symmetric Lemma 1.1, 2.1, 2.2, Prop 2.3) and Lean-verified. The S_3 signs in Lemma 1.1 are correct. One simplification found: the shift x ↦ x − sy is not needed. Once x_C = s y_C and z_C = t y_C, the vectors x_B − s y_B and z_A − t y_A solve the pure systems, and the output is unchanged because α(y) = μ(x,y,y) = 0.
7. **Theorem G** (monomial chain) re-derived by hand and not formalised. It needs n ≥ 1 and deg P ≥ 1 so that e_1 ∈ Mon, which is harmless.
8. **Citation slips.** PolynomialMappingDegreeSets §1 calls arXiv 2303.11922 "Neofytidis–Wang–Wang, BLMS 2023". It is Neofytidis–Sun–Tian–Wang–Wang (PAMS 2024); NWW BLMS is arXiv 2109.13790. PolynomialMappingDegreeSets (C7) and UnconditionalAndChiral Cor D2 cite "2303.11922, Lemma 3.5" for the connected-sum lemma. In 2303.11922 Lemma 3.5 is about hyperbolic manifolds; the sum lemma is 2109.13790 Lemma 3.5 (= CMV 2301.13719 Lemma 3.1). The statements used are correct.
9. **Cross terms in Thm 3** (OneSigned §3) re-derived. D(M_1, CP⁴) = 0 holds because the transgression on E_2^{1,1} is injective: b_1, b_2 are independent in H²(P), and η_1, η_2 are independent since α and γ are supported on the different summands A and B. D(#CP⁴, N_1) = 0 by asphericity. π₁-surjectivity (Lemma 2) follows from the ±1 minor at (f', c_0, h). Correct.
10. **Prior art.** Searches of the arXiv API (all "mapping degree sets"; "degree set" in math.GT) and the web found only NWW 2109.13790, CMV 2301.13719, NSTWW 2303.11922 and 2505.16285, the survey 2607.26926 and CMVV 2607.27993, plus Löh–Uschold 2202.03159 (Prop A.1: D(M,N) is r.e.). None realises a class of infinite c.e. sets containing undecidable ones, primes, or {2^k}. The realisation problem is NWW Problem 1.1, and geometric progressions are NWW Problem 1.8 (= 2303.11922 Problem 1.4). No prior-art conflict found for sentences 1 and 2.
11. **Status labels.** All S3 packages say "informal written proof, checked by hand once, not independently audited". The user's sentence states the results as theorems; the outside-facing wording should carry the label.

## 4. Lean

File: `Mathproof/LibraryBridges/Claude/DegreeSetsS3_20261210.lean`, namespace `Audit20261210.S3`. No `sorry`, `native_decide` or new `axiom`. Imports are Mathlib only.


### Headline declarations

1. `frame_forces_unit (y0 x0 z0 a b c d e : ℤ) (h1 : y0*a - x0*b = 1) (h2 : y0*c - z0*d = 1) (h3 : z0*b = y0*e) : y0 = 1 ∨ y0 = -1`. This is Symmetric Lemma 2.1. The Lean proof uses a gcd argument instead of the package's mod-ℓ argument.
2. `Sset_eq_Pure (c0) (a g) (fA hA fB hB) (hcol : ∀ k i, Ak k i fA = if k = c0 ∧ i = fB then 1 else 0) (hrow : ∀ k j, Ak k hB j = if k = c0 ∧ j = hA then 1 else 0) (ha : a fA = 1) (hg : g hB = 1) : Sset Ak c0 a g = Pure Ak c0 a g`. This is the cross-talk removal, Symmetric Lemmas 1.1, 2.1, 2.2 and Prop 2.3. Notation: `mu` is defined literally as the S₃-alternation of `T(a,b,c) = Σ c_k b_i (A_k)_{ij} a_j` plus `Σ_d e_d^* ∧ (c_0^* ∧ c_d^*)`. `mu_alt12` and `mu_alt23` show it is alternating. `Sset` is {μ(x,y,z) : μ(x,y,·) = α, μ(y,z,·) = γ} over all of U = A ⊕ B ⊕ C ⊕ D. `Pure` is {aᵀz_A : (y_C)_0 = ±1, M(y_C)z_A = g, M(y_C)ᵀx_B = a}, where each linear system is written as its pairing against every test vector. The frame hypotheses are entry prescriptions on the A_k and are satisfiable (Theorem F's frame block satisfies them).
3. `symmetric_normal_form (hD : DPRM) (A : Set ℤ) (hsym) (h0 : 0 ∈ A) (hre : REPred (positive part as a subset of Fin 1 → ℕ)) : ∃ k (P : MvPolynomial (Fin 1 ⊕ Fin k) ℤ), A = {v | v = 0 ∨ ∃ t, (v = t ∨ v = -t) ∧ ∃ W u, eval (Sum.elim (fun _ => t) (fun j => Σ_i W j i^2)) P = 0 ∧ t = 1 + Σ_i u i^2}`. This is the [II] §6 normal form. Lagrange (Mathlib `Nat.sum_four_squares`) converts the natural-number unknowns to integer ones.
4. `intersection_principle` is OneSigned Prop 1 with k = 2: `D (cs M1 M2) (cs N1 N2) = D M1 N1 ∩ D M2 N2` from π₇ = 0 on both targets, cross terms {0}, and π₁-surjective realisation of nonzero common degrees.
5. `one_signed_degree_set` is OneSigned Thm 3 as set algebra: given D(M1,N1) = {0} ∪ T ∪ −T (nonzero degrees π₁-surjective), D(#_s CP⁴, CP⁴) = {Σ k_i⁴} (all maps π₁-surjective), cross terms {0}, T ⊆ Z_{>0} and Waring, it proves `D (cs M1 M2) (cs N1 N2) = {d | d = 0 ∨ d ∈ T}`. The auxiliary `quartic_values` proves {Σ_{i<s} k_i⁴} = Z_{≥0} from Waring.
6. `sign_selector_minus (m r) (1 ≤ m) (0 < r)`: {ε r x² − m Σ_{i<4} y_i² : ε ∈ {0,1}, x ≡ 1 (mod m)} = {n ≡ r (mod m)} ∪ {−mj : j ≥ 0}. This is SignSelecting Cor 2(a), the number-theoretic part, proved with Lagrange.
7. `sign_selection_identity`: (A ∪ −A) ∩ E = A when A ⊆ E and E ∩ (−A) ⊆ A (SignSelecting Thm 5). `symmetric_intersection_obstruction` and `Zle1_cover`: if A = S ∩ E with S symmetric and A ∪ −A = Z (e.g. Z_{≤1}), then E = A (SignSelecting Prop 8). This certifies that the intersection mechanism cannot give Z_{≤1}.

### Named classical inputs (Props with CLASSICAL docstrings)

- `DPRM`: literally the statement of PaperLib `MvPolynomial.isNatDiophantine_of_rePred`. `IsNatDiophantine` is copied verbatim from PaperLib `ExistentialSet.lean`.
- `WaringFourth s`: for some s, this is the conclusion of PaperLib `hilbert_waring (k := 4)`. BDD gives s = 19.
- `CMVSumLaw` (CMV 2301.13719 Lemma 3.1 / NWW 2109.13790 Lemma 3.5), `CMVInterLaw` (CMV Lemma 3.2), `SWWZGlue` (SWWZ 0810.1801 Lemma 3.8). These are stated over an abstract `DegreeModel` (manifolds, D, D_surj, #, π_{n−1} = 0 predicate). `ZeroAndSurj` is elementary (constant maps; a π₁-surjective map is a map). `trivialModel_laws` shows the four laws are jointly satisfiable, so they are not contradictory.

### Axioms (`build-module.sh --axioms`, via build-locked.sh)

```
'Audit20261210.S3.frame_forces_unit' depends on axioms: [propext, Classical.choice, Quot.sound]
'Audit20261210.S3.Sset_eq_Pure' depends on axioms: [propext, Classical.choice, Quot.sound]
'Audit20261210.S3.symmetric_normal_form' depends on axioms: [propext, Classical.choice, Quot.sound]
'Audit20261210.S3.intersection_principle' depends on axioms: [propext, Quot.sound]
'Audit20261210.S3.one_signed_degree_set' depends on axioms: [propext, Classical.choice, Quot.sound]
'Audit20261210.S3.quartic_values' depends on axioms: [propext, Classical.choice, Quot.sound]
'Audit20261210.S3.sign_selector_minus' depends on axioms: [propext, Classical.choice, Quot.sound]
'Audit20261210.S3.sign_selection_identity' depends on axioms: [propext, Quot.sound]
'Audit20261210.S3.symmetric_intersection_obstruction' depends on axioms: [propext, Quot.sound]
'Audit20261210.S3.trivialModel_laws' depends on axioms: [propext, Quot.sound]
'Audit20261210.S3.mu_alt12' depends on axioms: [propext, Classical.choice, Quot.sound]
'Audit20261210.S3.mu_alt23' depends on axioms: [propext, Classical.choice, Quot.sound]
```


- Upstream proves DPRM (`PaperLib/NumberTheory/Diophantine/DPRM.lean`: `isNatDiophantine_of_rePred`, `rePred_iff_isIntDiophantine`) and Hilbert–Waring (`PaperLib/NumberTheory/Analytic/WeylSum/HilbertWaring.lean`: `hilbert_waring`).
- Neither is compiled locally: the import closure (GodelCoding, BoundedQuantifier, WeylSum, Schnirelmann, TauCeti, …) is absent from the v4.36 tree. Porting it would mean building a large closure under the shared lock, so I made the two named hypotheses verbatim PaperLib statements instead. Each can be discharged by one `exact` once that closure is available in v4.36.
- PaperLib has sphere and circle degree and simplicial volume of spheres and tori. Nothing there covers maps between closed manifolds, Gromov's inequality for hyperbolic manifolds, Mostow rigidity for lattices in SO(3,1), or Belolipetsky–Lubotzky.
- The Manin 7.2 stack (`Manin72Computability`, `KPDPRM`) has DPRM-style reductions specialised to gate systems, which do not fit this statement. No Manin 7.2 module is imported.
- Mathlib reused: `Nat.sum_four_squares`, `REPred`, `MvPolynomial.eval`, `Int.ModEq`, pointwise `Set` addition.

### Not formalised

- Theorem F's normalisation M(y_0,y) = y_0 M(1,y_0y) and Theorem G's monomial-chain design (checked by hand).
- All topology: Theorem A* (fibre-preserving maps, centralisers, Künneth, Case A/B/C), Lemma 2 (π₁-surjectivity), the cross terms (Serre spectral sequence), Sullivan, BL, Mostow, Gromov. These enter only as hypotheses of `one_signed_degree_set` (D(M1,N1), D(M2,N2) and cross-term identities), or are not represented at all for sentence 1 beyond its algebraic core.

## 5. Sources actually opened

- Packages (GitHub main): SymmetricComputablyEnumerableDegreeSets, UnconditionalAndChiralDegreeSets, OneSignedComputablyEnumerableDegreeSets, PolynomialMappingDegreeSets (with its correction note), SignSelectingDegreeSets, DegreeSetUnionsOverAsphericalTargets (README), MappingDegreeSetObstructions (README), CircleBundleTargetsOverSurfaceTimesTorus (README), MixedEulerClassCircleBundlesDegreeDichotomy (README).
- M. Belolipetsky, A. Lubotzky, arXiv math/0406607 (Thm 1.1, §3, Thm 3.1 proof, Prop 4.1, Rem 5.3).
- D. Sullivan, On the intersection ring of compact three manifolds, Topology 14 (1975) 275–277.
- H. Sun, S. Wang, J. Wu, H. Zheng, arXiv 0810.1801 (Lemma 3.8).
- C. Costoya, V. Muñoz, A. Viruel, arXiv 2301.13719 (Lemmas 3.1, 3.2, intro).
- C. Neofytidis, S. Wang, Z. Wang, arXiv 2109.13790 (Problem 1.1, Lemma 3.5).
- C. Neofytidis, H. Sun, Y. Tian, S. Wang, Z. Wang, arXiv 2303.11922 (Problems 1.1–1.5, Example 1.6) and arXiv 2505.16285 (abstract).
- C. Neofytidis, arXiv 2607.26926 (Lemma 3.11, Prop 3.12, references).
- C. Costoya, V. Muñoz, B. Valverde-Morales, A. Viruel, arXiv 2607.27993v2 (intro, Thm 5.2).
- C. Löh, M. Uschold, arXiv 2202.03159 (Prop A.1).
