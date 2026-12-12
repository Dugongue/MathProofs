# Weak approximation and density of soluble fibres are complete at levels two and three over every number field: proofs

Status: written proof, not independently audited.

## 0. Conventions and inputs

K is a number field. Its finite places are enumerated computably as v_1, v_2, …. For a nice K-variety X and a morphism ρ: X → ℙ^1, the set of soluble fibres is Sol(X, ρ) := ρ(X(K)) ∩ 𝔸^1(K) ⊆ K. It is c.e., uniformly in (X, ρ).

Input (R): the package EveryEnumerableSetIsTheSetOfSolubleFibresOfAnEverywhereLocallySolubleFibrationOverEveryNumberField, Theorem 1.1 with k = 1. For every c.e. S ⊆ K, uniformly in an index, there is a nice X_S with ρ_S: X_S → ℙ^1 such that:
- Sol(X_S, ρ_S) = S;
- every fibre over 𝔸^1(K) is everywhere locally soluble.

So in all statements below, "soluble fibres" can be read as "fibres satisfying the Hasse principle". (R) depends on (★): ℤ is Diophantine in K (Alpöge et al., Dec 2026, confirmed; Bhargava–Burungale, arXiv 2612.08971).

Thin sets are as in Serre, *Topics in Galois theory*, §3. The standard index sets are:
- Inf = {e : W_e infinite} and Tot = {e : W_e = ℕ}, both Π⁰₂-complete;
- Cof = {e : W_e cofinite}, Σ⁰₃-complete.

## 1. The problems

For S = Sol(X, ρ) define:
- ZD: S is Zariski dense in ℙ^1, i.e. infinite;
- NT: S is not thin in ℙ^1(K) (S is a Hilbert-type set);
- WA_v, for one place v: S is dense in K_v;
- WA: S is dense in ∏_{v ∈ T} K_v for every finite set T of places (weak approximation for the set of soluble fibres);
- WWA: there is a finite set T_0 such that S is dense in ∏_{v ∈ T} K_v for every finite T disjoint from T_0;
- UD⁺: the counting function N_S(B) := #(S ∩ [1, B]) has positive upper density, limsup N_S(B)/B > 0;
- DEN_d, for a computable real d: N_S(B)/B → d;
- AS_{c,Δ}, for a computable real c > 0 and a rational Δ ≥ 0: N_S(B) ~ c B (log B)^{−Δ}. This is the shape of the Loughran–Smeets asymptotic for locally soluble fibres.

## 2. Upper bounds

**Lemma 2.1.** For c.e. S ⊆ K, uniformly:
- ZD, NT, WA_v and WA are Π⁰₂;
- WWA is Σ⁰₃;
- UD⁺ is Σ⁰₃;
- DEN_d and AS_{c,Δ} are Π⁰₃.

*Proof.*
- ZD: ∀N ∃ N distinct elements of S.
- NT. A thin set is contained in a finite union F ∪ ⋃_i π_i(C_i(K)), where F is finite and π_i: C_i → ℙ^1 are covers of degree ≥ 2 by irreducible curves. Whether s ∈ π_i(C_i(K)) is decidable: it asks for a K-point on a finite K-scheme. So "S is thin" is ∃(F, π_1, …, π_r) ∀s ∈ S [s ∈ F ∨ ∃i, s ∈ π_i(C_i(K))]. Here "∀s ∈ S" over a c.e. set is a ∀ over stages followed by a decidable matrix. So thinness is Σ⁰₂, and NT is Π⁰₂.
- WA_v and WA: ∀ (finite T and rational boxes) ∃ s ∈ S in the box. Box membership is decidable for s ∈ K.
- WWA: ∃T_0 ∀ (T disjoint from T_0, boxes) ∃s.
- UD⁺: ∃ε ∀B_0 ∃B ≥ B_0, N_S(B) > εB, where the last clause is Σ⁰₁.
- DEN_d: ∀ε ∃B_0 ∀B ≥ B_0, |N_S(B)/B − d| < ε. The matrix is Δ⁰₂, since N_S(B) is the limit of a nondecreasing computable sequence that is bounded by B. So the statement is ∀∃∀[Δ⁰₂], which is Π⁰₃. AS_{c,Δ} is the same. ∎

## 3. Completeness

**Theorem 3.1.** Over every number field K, on pairs (X nice, ρ: X → ℙ^1), each of the following is many-one complete at the stated level. The hard instances have every fibre over 𝔸^1(K) everywhere locally soluble.

| Property of the soluble (equivalently, Hasse-principle) fibres | Level |
|---|---|
| infinitely many; Zariski dense | Π⁰₂-complete |
| not thin (a Hilbert set) | Π⁰₂-complete |
| dense in K_v, for any one fixed place v | Π⁰₂-complete |
| weak approximation (dense in every finite product of completions) | Π⁰₂-complete |
| weak weak approximation (the same off some finite set of places) | Σ⁰₃-complete |
| positive upper density among the integers 1, …, B | Σ⁰₃-complete |
| natural density equal to d (computable d ∈ [0, 1)) | Π⁰₃-complete |
| N(B) ~ c B (log B)^{−Δ} (computable c > 0, rational Δ ≥ 0) | Π⁰₃-complete |

*Proof.* The upper bounds are Lemma 2.1. For each lower bound we give a uniformly c.e. family S_e ⊆ K and apply (R).

(i) **ZD, NT, WA_v.** Let a_e := |W_e| ∈ ℕ ∪ {∞}, approximated from below by the stage counts a_{e,s}. Fix v.
- If v is finite, let S_e := {s ∈ K : v(s) ≥ −a_e}.
- If v is archimedean, let S_e := {s ∈ K : |s|_v ≤ a_e}.

Both are c.e. uniformly in e: s ∈ S_e iff the inequality holds with a_{e,σ} for some stage σ. If W_e is infinite, then S_e = K, which is dense in K_v. If W_e is finite, then S_e is contained in a bounded v-adic ball, so it is not dense in K_v.

That handles WA_v. For ZD and NT, use instead S′_e := ℕ_{<a_e}, where ℕ_{<a} = {0, 1, …, a − 1}. It is finite (hence thin, and not Zariski dense) when W_e is finite, and it is ℕ when W_e is infinite. ℕ is Zariski dense, and it is not thin in ℙ^1(K): a set thin in ℙ^1(K) meets ℚ in a set thin in ℙ^1(ℚ) (Serre, Prop. 3.2.1), and a thin subset of ℙ^1(ℚ) contains O(B^{1/2} log B) integers of absolute value ≤ B (Serre, Thm 3.4.4).

So Inf ≤_m each of ZD, NT, WA_v.

(ii) **WA, WWA.** For s ∈ K let bad(s) := {j : v_j(s) < 0}, a finite set computable from s. Put
  S_e := {s ∈ K : bad(s) ⊆ W_e}.
It is c.e. uniformly (wait for a stage at which bad(s) ⊆ W_{e,σ}). Let F_e := {v_j : j ∉ W_e}.

- If v_j ∈ F_e, then every s ∈ S_e is v_j-integral, so S_e ⊆ O_{v_j} is not dense in K_{v_j}.
- Let T be a finite set of places with T ∩ F_e = ∅, and assume ℕ ∖ W_e is finite or empty, so that F_e is finite. Choose a finite place v_0 ∉ T ∪ F_e. By strong approximation for 𝔸^1 away from v_0, K is dense in the restricted product of the K_v over v ≠ v_0. So for any targets α_v ∈ K_v (v ∈ T) there is s ∈ K close to α_v at every v ∈ T, with v(s) ≥ 0 at every finite v ∉ T ∪ {v_0}. Then bad(s) ⊆ {j : v_j ∈ T ∪ {v_0}} ⊆ W_e, so s ∈ S_e.

Hence:
- S_e satisfies WA (T_0 = ∅) iff F_e = ∅ iff W_e = ℕ. So Tot ≤_m WA.
- S_e satisfies WWA iff F_e is finite. If F_e is finite, take T_0 := F_e. If F_e is infinite, every finite T_0 misses some v_j ∈ F_e, and density fails at v_j. So S_e satisfies WWA iff e ∈ Cof, and Cof ≤_m WWA.

(iii) **UD⁺.** Every Σ⁰₃ set A has the form e ∈ A ⇔ ∃k, W_{h(e,k)} infinite, with h computable. For k ≥ 0 let R_k := {n ≥ 1 : the 2-adic valuation of n is k}, a set of density 2^{−k−1}; the R_k partition ℕ_{≥1}.

Enumerate S_e ⊆ ℕ_{≥1} in stages. Whenever a new element enters W_{h(e,k)} at stage σ, choose N larger than σ and than every number enumerated so far, and enumerate R_k ∩ [N, 2N] into S_e.
- If W_{h(e,k)} is infinite, this happens for infinitely many N. Each time, N_{S_e}(2N) ≥ #(R_k ∩ [N, 2N]) ≥ N·2^{−k−1} − 1, so the upper density is ≥ 2^{−k−2} > 0.
- If every W_{h(e,k)} is finite, then for each k_0 the set S_e differs by a finite set from a subset of ⋃_{k ≥ k_0} R_k, which has density 2^{−k_0}. So the upper density is 0.

Thus A ≤_m UD⁺.

(iv) **DEN_d.** Fix a computable d ∈ [0, 1). Choose computable disjoint sets D, E ⊆ ℕ_{≥1} with D ∪ E = ℕ_{≥1}, density d and 1 − d respectively, and regular counting functions (for instance by rounding a Beatty-type sequence). Let φ: ℕ_{≥1} → E be the increasing bijection, and put S′_e := D ∪ φ(S_e) with S_e from (iii). Since N_E(B) ~ (1 − d)B:
- if S_e has density 0, then φ(S_e) has density 0 and S′_e has density d;
- if S_e has positive upper density, then so does φ(S_e), and the upper density of S′_e exceeds d.

So the complement of the Σ⁰₃-complete set of (iii) reduces to DEN_d, and DEN_d is Π⁰₃-complete. For AS_{c,Δ}, choose D, E disjoint and computable with N_D(B) ~ c B (log B)^{−Δ} and N_E(B) ~ B (log B)^{−Δ}, and argue in the same way. ∎

## 4. Consequences and relation to the absolute problems

**4.1. The absolute upper bounds are attained relatively.** For X itself:
- Zariski density, weak approximation and infinitude of X(K) are Π⁰₂ (RationalCurvesHasseFailuresAndOtherDecisionProblemsOnVarietiesOverEveryNumberField);
- weak weak approximation is Σ⁰₃ (WeakApproximationIsDecidableOnCurvesAndDensityHardnessNeedsFibrewiseDenseWitnesses).

Theorem 3.1 shows that each of these levels is attained exactly, by the same property of the set of soluble fibres of a fibration. No unconditional lower bound beyond Σ⁰₁-hardness is known for the absolute problems.

**4.2. Transfer of the negative side.** Let ρ: X → ℙ^1 be proper. Then ρ(cl_v X(K)) = cl_v ρ(X(K)), because X(K_v) is compact. Similarly, the Zariski closure of X(K) maps onto the Zariski closure of Sol. Hence:
- if Sol is not dense in K_v (resp. not Zariski dense, resp. fails WA), then X(K) is not dense in X(K_v) (resp. not Zariski dense, resp. X fails WA);
- every NO-instance of Theorem 3.1 is a NO-instance of the corresponding absolute problem.

The YES-instances do not transfer. X(K) also carries the witness coordinates of the Diophantine representation, and those need not be dense in the fibres. See the companion package for the exact obstruction.

**4.3. The fibration method.** Harari's fibration method, and its descendants due to Colliot-Thélène, Skorobogatov and Harpaz–Wittenberg, deduce the Hasse principle or weak approximation on a total space from:
- the Hasse principle on the fibres over a Hilbert subset, or over a weak-approximation-dense set of base points;
- weak approximation on the base.

Theorem 3.1 shows that the hypothesis "the fibres satisfying the Hasse principle form a non-thin (resp. weak-approximation-dense) set" is, as a decision problem on arbitrary fibrations, Π⁰₂-complete. The method succeeds only by establishing this hypothesis structurally, for example via rational connectedness of the generic fibre.

**4.4. Counting.** Loughran–Smeets show that, for fibrations whose non-split fibres satisfy suitable hypotheses, the number of everywhere locally soluble fibres over the integers 1, …, B is ≍ B/(log B)^Δ. For the families of (R), every fibre is locally soluble, while the number of fibres that actually have a K-point can follow any c.e. profile. Deciding whether it follows a prescribed Loughran–Smeets-type law is Π⁰₃-complete.

## 5. Open questions

1. Lower bounds for the absolute problems: Zariski density, weak approximation and weak weak approximation of X(K) itself.
2. The same table for fibrations with rationally connected generic fibre. Under Colliot-Thélène's conjecture, together with effectivity, these should all be decidable.
3. Counting by height on ℙ^1(K) instead of over the integers. The constructions transfer through a computable enumeration of ℙ^1(K) by height, since the Schanuel count is regular. A careful write-up is left open.

## References

J.-P. Serre, *Topics in Galois theory*, §3 (thin sets, Prop. 3.2.1, Thm 3.4.4). D. Harari, Duke Math. J. 75 (1994); J.-L. Colliot-Thélène, A. Skorobogatov; Y. Harpaz, O. Wittenberg, Ann. of Math. 184 (2016) (fibration method). D. Loughran, A. Smeets, Duke Math. J. 165 (2016). R. I. Soare (Inf, Tot, Cof). Strong approximation for the additive group (e.g. Cassels–Fröhlich, Ch. II). Companion packages: EveryEnumerableSetIsTheSetOfSolubleFibresOfAnEverywhereLocallySolubleFibrationOverEveryNumberField, WeakApproximationIsDecidableOnCurvesAndDensityHardnessNeedsFibrewiseDenseWitnesses, RationalCurvesHasseFailuresAndOtherDecisionProblemsOnVarietiesOverEveryNumberField, MurphysLawForTheTopologyOfRationalPoints.
