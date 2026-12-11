# Subrings of ℚ as a model of the enumeration degrees

Status: informal, not independently audited. Full proofs in `Proof.md`.

External inputs, all opened: Bhargava–Burungale, arXiv 2611.16130 (ℤ is Diophantine in ℚ); Eisenträger–Miller–Park–Shlapentokh (EMPS), *As easy as ℚ*, arXiv 1601.07158, Theorems 3.17, 3.18, 4.1, Corollaries 3.19, 5.2, Remarks 3.20, 4.8, Proposition 6.9 and Theorems 6.13–6.16; T. Em, *Controlling the skips of arithmetic sets*, arXiv 2610.14399, Definitions 1.1, 1.2, 1.4, 1.5, Theorem 2.1, Corollary 2.17, Theorem 2.18; Kihara–Ng–Pauly, arXiv 1904.04107, §3 (definitions of total and cototal, Examples 3.29 and 3.31). Our input: the package DiophantineSetsOverSubringsOfQ (Theorem 1 and Corollaries 2 and 6), whose proof was rechecked for this package. Cited by name only, not opened: Andrews–Ganchev–Kuyper–Lempp–Miller–Soskova–Soskova, *On cototality and the skip operator in the enumeration degrees* (Trans. AMS 2019); Miller, *Degrees of unsolvability of continuous functions* (JSL 2004).

## The classical side and its status

Enumeration reducibility (Friedberg–Rogers) compares sets by positive information: X ≤_e A if X can be listed from any listing of A. The enumeration degrees are an active area. The cototal degrees were isolated by Andrews et al. (2019), Jeandel (2017) and McCarthy (2018), who found them as the degrees of word problems of simple groups, of languages of minimal subshifts and of complements of maximal antichains. Miller's continuous degrees sit strictly between the total and the cototal degrees. The *skip* A^♢ = ℕ ∖ K_A was introduced by Andrews et al.; they conjectured that weakly cototal and skip-cototal degrees coincide. Em (arXiv 2610.14399, October 2026) refuted that conjecture. Several questions about iterated skips of arithmetic sets remain open (Em, final section).

On the number-theoretic side, Eisenträger, Miller, Park and Shlapentokh (EMPS, Trans. AMS 2017) built subrings R_S = ℤ[S⁻¹] of ℚ with prescribed HTP behaviour. They left open (Remark 3.20) whether a *computable* coinfinite S gives HTP(R_S) ≡_T HTP(ℚ), and (Remark 4.8) whether a low S can satisfy their Theorem 4.1.

## The fit tested

The earlier package DiophantineSetsOverSubringsOfQ proved: X ⊆ ℕ is Diophantine over R_S iff X ≤_e S°, where S° = {n : p_n ∈ S}. The question was whether S ↦ R_S turns the enumeration degrees into a natural algebraic family, and whether totality, cototality, the jump and the skip have ring-theoretic meaning.

## Results

| # | Statement | Status |
|---|---|---|
| A | **Definability model.** Call A ⊆ ℚ^k *fraction-Diophantine* over R_W if A = {x/y : (x, y) ∈ D, y ∈ (ℚ^×)^k} for some D ⊆ R_W^{2k} Diophantine over R_W. Then A is fraction-Diophantine over R_W iff the set of its integer representations is ≤_e W°. In particular R_V is fraction-Diophantine over R_W iff V° ≤_e W°. The preorder "R_V is existentially definable in R_W" on the subrings of ℚ has quotient isomorphic to the full enumeration degrees D_e | proved |
| A′ | For V ⊆ W, the subring R_V is an ordinary Diophantine subset of R_W iff V° ≤_e W°. For W = all primes: R_V is Diophantine in ℚ iff V is c.e. | proved |
| A″ | **The ring lattice does not descend.** Compositum R_V·R_W = R_{V∪W} and intersection R_V ∩ R_W = R_{V∩W} are not invariant under definability-equivalence; the degree join is realised only by interleaving the prime indices | proved (explicit examples) |
| B | **Relative decidability = Turing-maximality.** Every enumeration degree a has a Turing-maximal member, namely K_A, and every member B ∈ a satisfies B ≤_T K_A. Hence HTP(R_S) ≤_T S iff S° has the largest Turing degree in its enumeration degree. Every subring of ℚ is definability-equivalent to one whose H10 is decidable relative to its inverted primes: invert the primes indexed by the solvable equations of the first ring | proved; answers open question 1 of DiophantineSetsOverSubringsOfQ |
| B′ | Total sets are Turing-minimal in their enumeration degree. So, inside one definability class, HTP(R_S) runs from (S°)′ (S total) down to S° itself (S Turing-maximal) | proved |
| C1 | S° total iff R_{P∖S} is fraction-Diophantine over R_S; S° cototal iff R_S is fraction-Diophantine over R_{P∖S} | proved (C1 total half is Cor 6 of the earlier package) |
| C2 | The skip of S° is the set of integer polynomials with no zero in R_S, and the enumeration jump of S° is HTP(R_S) ⊕ (its complement), up to computable isomorphism | proved |
| C3 | **Cototality is intrinsic.** The degree of S° is cototal iff the inverted primes S can be enumerated from the list of polynomials that have no zero in R_S | proved (the degree-theoretic fact is due to Andrews et al.; proof included) |
| C4 | Transfer of Em's theorems: there is a Δ⁰₂ set of primes S such that the unsolvable equations of R_S do not have total enumeration degree; weakly cototal ≠ skip-cototal; there is a Δ⁰₂ set S with NOHTP(R_S) ≰_e NOHTP(R_N), where N is the set of primes indexed by NOHTP(R_S) | proved modulo Em 2610.14399 Thm 2.1, Cor 2.17, Thm 2.18 |
| C5 | Continuous degrees: only the definitional translation (R_S is equivalent to the ring that inverts the primes coding the rational balls around a point of the Hilbert cube). No intrinsic ring characterisation found | negative |
| D1 | EMPS Remark 3.20 answered: **every** computable S (coinfinite or not) has HTP(R_S) ≡_T HTP(ℚ) ≡_T ∅′ | proved (from Bhargava–Burungale alone) |
| D2 | EMPS Remark 4.8 answered: every c.e. B with HTP(ℚ) ≤_T B is ≡_T ∅′, and every c.e. S, in particular every low c.e. S of lower density 0, has HTP(R_S) ≡_T B. EMPS Theorems 3.17, 3.18, Cor 3.19 hold with computable (uniformly computable) sets of primes | proved |
| D3 | For totally real K, every c.e. set S of K-primes has HTP(O_{K,S}) ≡_T HTP(K) ≡_T ∅′, so EMPS Theorems 6.13–6.16 collapse in the same way | proved, using arXiv 2612.08971 and EMPS Prop 6.9(3) |

## Verdict on the fit: real, but a dictionary

The fit is exact. Through Theorem A the subrings of ℚ, ordered by existential definability, form a faithful copy of all the enumeration degrees, and every degree-theoretic notion has a ring translation. Three translations are intrinsic to one ring: totality (C1), cototality (C3), and relative decidability of H10 (B). The traffic runs one way. Theorems about enumeration degrees become theorems about Hilbert's tenth problem over subrings of ℚ (C4). The ring structure carries no information beyond S itself, because the lattice operations on rings do not respect definability (A″). So no new theorem about enumeration degrees comes out of the number theory. The EMPS questions collapse once ℤ is Diophantine in ℚ.

## Prior art

| Known | Here |
|---|---|
| HTP(R_W) ≡_e W (Miller, slides 2015; Kramer–Miller) | the starting point; Theorem 1 of DiophantineSetsOverSubringsOfQ upgrades it |
| Cototal ⟺ a ≤ a^♢ (Andrews et al. 2019, as stated in Em §1.1) | C3 is the ring reading; short proof included |
| Jeandel, McCarthy: cototal degrees as degrees of simple groups, minimal subshifts, maximal antichains (Kihara–Ng–Pauly Ex. 3.29, 3.31) | subrings of ℚ realise every degree, so they are not an analogue of these *characterisations*; the analogue is only C1 and C3 |
| EMPS Theorems 3.17–4.1, 6.13–6.16 | D1–D3 |

## Open questions

1. Is there an operation on subrings of ℚ, invariant under definability-equivalence and natural in the ring structure, that realises the join of enumeration degrees?
2. Is there an intrinsic ring characterisation (one not choosing a representative) of the rings whose degree is total, or continuous?
3. Which sets of Turing degrees occur as {deg_T(B) : B ≡_e A}? The maximum is deg_T(K_A) (Theorem B), and for total A the minimum is deg_T(A) (B′). When does a non-total degree have a Turing-least member?
4. Em asks whether every Δ⁰ₙ degree is n-cototal. Ring form for n = 2: for Δ⁰₂ S, let N₁ be the primes indexed by NOHTP(R_S) and N₂ the primes indexed by NOHTP(R_{N₁}). Is NOHTP(R_{N₁}) ≤_e NOHTP(R_{N₂})?

## Credits

Bhargava–Burungale; Eisenträger, Miller, Park, Shlapentokh; Kramer and Miller; Andrews, Ganchev, Kuyper, Lempp, Miller, A. Soskova, M. Soskova; Em; Jeandel; McCarthy; Kihara, Ng, Pauly; Miller (continuous degrees); Friedberg, Rogers, Cooper (enumeration reducibility and the jump); Myhill.
