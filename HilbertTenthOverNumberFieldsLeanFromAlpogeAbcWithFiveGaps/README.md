# Hilbert's tenth problem over every number field, in Lean: from Alpöge's announced abc plus five named gaps

**Status: partial formalization. Not fully formalized.** The main theorem compiles (Lean 4 v4.36, Mathlib + TauCeti + PaperLib), with no `sorry` and no new axioms, but it still takes five named gap hypotheses from Theorem B of Bhargava–Burungale (arXiv 2612.08971). It is fully formalized only when those five are proved. Written proof, not independently audited.

## Main theorem

```lean
theorem H10NumberFields.undecidable_of_gaps
    (g313 : Gap_Prop313) (gM : L4.Gap_MultipleCoordsDioph) (gB : L4.Gap_HeightBasis)
    (gN : L4.Gap_NeronTateLower) (g42 : L4.Gap_Prop42)
    (hA : AbcInequalityFields.Statement)
    (K : Type) [Field K] [NumberField K] : ¬ H10Decidable K
```

`#print axioms`: `[propext, Classical.choice, Quot.sound]`.

`AbcInequalityFields.Statement` is copied verbatim from Alpöge's announced Lean statement file (only `theorem statement : Statement := sorry` dropped). Only its first conjunct is used, at degree d = [K:ℚ] and ε = 1/10.

## Route (Corollary 1.4 of arXiv 2612.08971)

| Step | Lean | Status |
|---|---|---|
| abc over K ⇒ height hypothesis (1.1) with κ = 1/(4[K:ℚ]), marks {0,…,5} (Lemma 5.1, explicit degree-3 Belyi map f(T) = (T−1)(T−4)²/(2(T−2)³), f⁻¹{0,1,∞} = {0,…,4}) | `L2.heightHypothesis_of_abc` | PROVED, no gaps |
| (1.1) ⇒ Proposition 3.1 handoff (small κ, even number of marks; Lemma 3.2 not needed) | `prop31_small_kappa` | PROVED from `Gap_Prop313` |
| Proposition 4.1 (squaring on the rank-one module is Diophantine) | `L4.prop41` | PROVED from three §4.1 gaps |
| Proposition 4.2 ⇒ ℤ Diophantine in K | `L4.integersDiophantine_of_prop42` | PROVED from `Gap_Prop42` |
| ℤ Diophantine in K ⇒ H10(K) undecidable (DPRM, via a port of Freer's hilbert10 DPRM) | `L4.dprmTransfer` | PROVED, no gaps |

No step uses a real place or total positivity: the §2 Shimura-curve argument is replaced by Lemma 5.1.

## The five open gaps

1. `Gap_Prop313`: Lemma 3.3 + Proposition 3.13 (rank-one module on y² = x³ + a², relation C(P₁,P₂;T)). The paper's proof uses formal groups with CM by ℤ[ζ₃], Chebotarev with the prime-constellation theorem of Kai–Matsuda–Matsumoto et al. (2020), prime triples (Prop. 3.1 of a 2026 preprint cited as ABHS26), Rumely's Diophantine valuation rings, Siegel's four squares, and Lemma A.3, which rests on Thm. A of a November 2026 Bhargava–Burungale manuscript. **So this gap depends on an input outside Alpöge's list.**
2. `Gap_MultipleCoordsDioph`: multiplication by a fixed integer is Diophantine on point coordinates (routine).
3. `Gap_HeightBasis`: h(∑ bᵢβᵢ) ≤ ∑ h(bᵢ) + O(1) for a fixed basis of M/K (Bombieri–Gubler 1.5.15–1.5.18; no Mathlib API yet).
4. `Gap_NeronTateLower`: h(x(P)) = 2ĥ(P) + O(1) and ĥ([c]P) = c²ĥ(P).
5. `Gap_Prop42`: Proposition 4.2 (Denef 1975, formal groups, Rumely, Lagrange's four squares, product formula).

Gap hypotheses are `def … : Prop`, never axioms. They are checked against the paper by hand; they are not inhabited in Lean (inhabiting one is proving it).

## Fidelity notes on arXiv 2612.08971

- Proposition 3.1(2) is stated as h(b) ≪ |δ|, but its proof gives |δ|^{1/2}, and §4.2 needs the square root; this requires κ ≤ 1/(4d), which Lemma 5.1 supplies.
- In §4.2 the auxiliary prime p must be chosen after the implied constant and large, or the bound yields no contradiction.

## Non-vacuity checks

`H10Decidable K` is non-trivial (a primitive integral α exists in every number field; the solvability predicate is not constant). The mark data Θ = {0,…,5} with S₀ = primes dividing 60 is valid; T = 6 is admissible; the height hypothesis fails for C = −1. Consistency of Alpöge's announced statement is not checked.

## Files

`Lean/`: Interfaces, L2BelyiLocal, L2Lemma51, L3EllipticData, L3Prop31Core, L3DiophClosure, L3Section3, L3Sanity, L4IndexCalculus, L4Prop41, L4Section4, L4LemmaA3, L4DPRMTransfer, Main, L1Final (3,097 lines). Built against Mathlib, TauCeti and PaperLib at the pins of the Manin72FullFormalization package; the DPRM step reuses that package's port.

## Credits

M. Bhargava, A. Burungale (arXiv 2612.08971, arXiv 2611.16130); L. Alpöge (announced statement AbcInequalityFields); N. Elkies (abc ⇒ Mordell via Belyi, 1991), A. Granville (1998), H. Pasten and X. Vidaux; J. Denef, R. Rumely; the DPRM formalization by D. Freer; Mathlib, TauCeti and PaperLib contributors.
