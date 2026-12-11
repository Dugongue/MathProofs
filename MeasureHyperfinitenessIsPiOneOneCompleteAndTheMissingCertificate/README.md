# Measure-hyperfiniteness is Π¹₁-complete, and the missing Π¹₁ certificate for hyperfiniteness

**Status: informal, not independently audited.** Full proofs are in [Proof.md](Proof.md). The union problem, Weiss's question and FSV Question 0.1 (is hyperfiniteness Π¹₁?) all remain **OPEN**.

## Summary

A countable Borel equivalence relation (CBER) E is *measure-hyperfinite* if, for every Borel probability measure μ, it is hyperfinite on a μ-conull set. Write HYP for the set of codes of hyperfinite CBERs and MHYP for the set of codes of measure-hyperfinite ones, so HYP ⊆ MHYP.

1. MHYP is a **Π¹₁-complete** set of codes. The key step is a countable criterion for μ-hyperfiniteness, which turns an existential quantifier over Borel witnesses into one over finite data.
2. Read in the fidelity hierarchy of bridges, measure theory is a bridge from the Borel problem to a family of measured problems. Its image is exactly MHYP, and it supplies a Π¹₁ certificate whose obstructions are measures. Faithfulness of this bridge at tier −1 is the statement HYP = MHYP. That statement would give:
   - a positive answer to FSV Question 0.1;
   - a positive answer to the union problem;
   - a positive answer to Weiss's question.
3. Conditionally on a positive answer to FSV Problem 5.1(1), **HYP is Π¹₁ iff HYP = MHYP**. A Π¹₁ certificate for hyperfiniteness would then exist exactly when the measure certificate is that certificate.
4. Blindness, structured by tier:
   - Forgetful groupoid invariants (any truncation level) are the same for E₀ and E_∞.
   - Measured invariants (cost, ℓ²-Betti numbers in every degree, Krieger type, the von Neumann algebra) are constant on MHYP. They can only refute *measure*-hyperfiniteness.
   - Baire-category invariants are constant on all CBERs.
   - Cohomological degree is not a tier.

## Results

| # | Statement | Status |
|---|---|---|
| L1 | For an E-quasi-invariant ν: E is ν-hyperfinite ⇔ for all n, k there is a finite datum d (finitely many words w, clopen sets C_w, a size cap L) such that the explicit finite relation F_d captures the steps x ↦ a_i x (i ≤ n) on a set of ν-measure > 1 − 2^{−k} | PROVED |
| A | MHYP is Π¹₁ (via L1, saturation of μ, and the measure quantifier). It is Π¹₁-hard (from well-founded trees, using a free F₂-shift), hence Π¹₁-complete. Every S with HYP ⊆ S ⊆ MHYP is Π¹₁-hard | PROVED (measure quantifier: Kechris 1973 / Tanaka, cited) |
| B | MHYP is downward closed under ≤_B, closed under increasing unions, contains all Borel orbit relations of countable amenable groups, and excludes E_∞ | PROVED (amenable case via Connes–Feldman–Weiss, cited) |
| C1 | HYP = MHYP ⇒ HYP is Π¹₁ (FSV Q0.1) ⇒ union problem positive (FSV Thm 0.3, opened). Also HYP = MHYP ⇒ union and Weiss directly | PROVED |
| C2 | If FSV Problem 5.1(1) has a positive answer, then HYP is Π¹₁ ⇔ HYP = MHYP | PROVED (conditional on that open problem) |
| C3 | Hierarchy reading: restriction ρ : S(c) → ∏_μ S_μ(c) from Borel exhaustions to a.e.-exhaustions. "ρ faithful at tier −1" ⇔ HYP = MHYP. The union problem and Weiss's question are this faithfulness on two subclasses of MHYP | PROVED (reformulation) |
| D1 | Forgetful orbit groupoids are 0-types with π₀ = X/E. All non-smooth CBERs have the same n-type for every n ≤ ∞ | PROVED |
| D2 | Every measured invariant unchanged by discarding invariant null sets takes hyperfinite values on MHYP. Cost > 1 or β₁^{(2)} > 0 refutes only MHYP-membership | PROVED |
| D3 | Category invariants are constant on all CBERs (generic hyperfiniteness) | cited (Kechris–Miller Thm 12.1 via FSV §2, opened) |
| D4 | Cost and β_n^{(2)} are structured tier-0 invariants (orbit-equivalence invariants of a 0-truncated measured groupoid). The degree n is resolution depth, not tier. "Cost tier 1, ℓ²-Betti tier ∞" is wrong as a truncation statement | CORRECTION |

## What the hierarchy does here

The forgetful ladder is completely blind (D1): all the content of hyperfiniteness is in the Borel structure. The structured ladder splits into three structures:

| Structure | What it sees |
|---|---|
| Borel | HYP, which is Σ¹₂ |
| Measure, over all measures | MHYP, which is Π¹₁-complete |
| Category | nothing |

The missing Π¹₁ certificate is then explained as follows. The only uniformly available Π¹₁ certificate is the one coming from the measure structure. Whether it certifies HYP is the faithfulness of the measure bridge, which is the common core of the union problem and Weiss's question. FSV Theorem 2.1 is the complementary statement for a different localising family (co-K_σ sets): unfaithfulness there forces HYP to be Σ¹₂-complete, so no Π¹₁ certificate exists at all.

## Prior art and credits

- Connes–Feldman–Weiss 1981 (amenable ⇔ hyperfinite, measured); Dougherty–Jackson–Kechris 1994; Feldman–Moore 1977; Zimmer.
- Gaboriau (cost; ℓ²-Betti numbers of equivalence relations); Hjorth–Kechris, Sullivan–Weiss–Wright, Kechris–Miller (generic hyperfiniteness); Kechris 1973 and Tanaka (measure quantifier).
- Frisch–Shinko–Vidnyánszky, arXiv 2409.16445: Questions 0.1, 0.2, Theorems 0.3 and 2.1, Problems 5.1–5.3 (opened).
- The companion package `HyperfinitenessProblemsInTheProjectiveHierarchy` (HYP is Σ¹₂ and Π¹₁-hard; certificate ⇔ Q0.1).
- The countable criterion L1 and the Π¹₁ bound for MHYP are standard measure-theoretic arguments assembled here. We did not find them stated in the sources we opened, but they may well be folklore. The hierarchy reading follows the fidelity hierarchy of reductions (solution-space truncation levels, structured versus forgetful truncation).

## Open questions

1. Is HYP = MHYP? This is open: FSV Problem 5.1(1) treats a non-hyperfinite measure-hyperfinite CBER as a possibility.
2. FSV Problem 5.1(1) itself. By C2 it would make the measure certificate the only possible Π¹₁ certificate.
3. Is there a Borel-structured invariant that is not null-set-invariant, is computable at tier 0, and separates some member of MHYP from HYP? Asymptotic dimension and Borel boundedness are candidates, but they sit at Σ¹₂ or above.
4. Is the set of codes of countable groups satisfying Weiss's conclusion Π¹₁? It would be, with value "all amenable groups", if HYP = MHYP.
