# The partition principle fails in every permutation model with free swaps, including the countable partition models where DC and AC_WO hold

**Status: NO-GO (partial).** This is a written proof that has not been independently audited. It does **not** settle whether PP implies AC.

## Summary

The partition principle (PP) says that if X maps onto Y, then Y injects into X. Whether PP implies the axiom of choice over ZF is open; it is the oldest open problem in this area and goes back to Russell. Two implications are known, both due to Pelc and Pincus: PP ⇒ AC_WO and PP ⇒ DC. Because of these, a model of PP + ¬AC has to satisfy DC and AC_WO.

Permutation models of that kind exist: the countable-support Fraenkel model, and the Bruce–Banerjee countable partition models V_p+ for κ < ℵ_{ω₁} (arXiv 2610.29752). They were natural candidates for a model of PP + ¬AC, and none of the published consequences of PP rules them out.

We give a short symmetry argument, the *free swap* condition, which shows that in all of these models the unordered pairs of atoms do not inject into the ordered pairs. That refutes PP. The argument works for n-sets in general and yields a necessary condition that any permutation model of PP + ¬AC must satisfy. We also give a self-contained Hartogs-number proof of Pelc's theorem PP ⇒ AC_WO; it uses PP only for ordinal targets.

## Main theorems

- **Theorem 1 (Pelc; new short proof).** ZF + "X ↠ λ ⇒ λ ↪ X for ordinals λ" ⊢ AC_WO. Consequences in ZF + PP:
  - AC_ω
  - ℵ(X) = ℵ\*(X)
  - κ⁺ ↪ P(κ), in particular ω₁ ↪ ℝ
  - ¬AD
- **Theorem 5 (free-swap no-go).** Suppose Z is a set in a permutation model, and every group H in the filter contains a fixed-point-free permutation σ of some n-set s ⊆ Z. Suppose also that for each c ⊆ Z ∖ s with |c| ≤ n, some element of H fixes c pointwise and moves s. Then the model has no injection [Z]^n → Z^n, so PP fails there.
- **Corollary 7.** PP fails in all of the following models. In the second and fourth, choice for well-orderable families and DC both hold.
  - the basic Fraenkel model
  - the countable-support Fraenkel model
  - Bruce's finite partition model
  - the countable partition model V_p+ for every uncountable κ
  More generally, PP fails in every model with full symmetric group and ideal or partition supports.
- **Corollary 8.** In a permutation model of PP + ¬AC, the free swap condition fails for every set Z and every n ≥ 2.
- **Remark 3.** PP ⇒ AC holds iff PP ⇒ DC_κ for all κ. The first unknown rung is DC_{ω₁}. This is a restatement, not a new result.

## Comparison with the literature

| case | known | ours | status |
|---|---|---|---|
| PP ⇒ AC (ZF) | open (Russell 1905; Karagila's problem list) | not settled | open |
| PP ⇒ AC_WO | Pelc 1978 | short Hartogs proof, using only PP for ordinal targets | known, reproved |
| PP ⇒ DC | Pincus (in Pelc 1978) | cited only | known |
| PP ⇒ ω₁ ↪ ℝ, ¬AD, κ⁺ ↪ P(κ) | folklore / Sierpiński-style | proved | known or folklore |
| PP in V_F, V_p | fails (A is Dedekind-finite) | fails, also via pairs | known |
| PP in V_F+ (DC + AC_WO hold) | not recorded in the sources we read | **fails** | new as far as we found |
| PP in V_p+, κ < ℵ_{ω₁} (DC + AC_WO hold, ℵ(A) = ℵ\*(A) = ω₁) | not recorded; arXiv 2610.29752 does not discuss PP | **fails** | new as far as we found |
| Which permutation models can carry PP + ¬AC | no general criterion | free swap condition must fail for every set (Corollary 8) | necessary condition only |

## Open questions

1. Does PP fail in *every* permutation model of ¬AC? Theorem 5 does not reach models whose groups act rigidly on finite sets. An example is Mostowski's ordered model, where PP fails for a different reason.
2. Does PP imply DC_{ω₁}? V_p+ fails DC_{ω₁} but satisfies DC and AC_WO, so it would have been a test case. Theorem 5 refutes PP there without answering this.
3. Is there a ZF symmetric-extension analogue of the free swap condition? It would need to handle names, and value-fixing conditions in place of value-fixing permutations.
4. A model of PP + ¬AC needs G and the filter to be "pair-rigid" on every set. Is there such a filter that still violates AC?

## Credits

- A. Pelc, *On some weak forms of the axiom of choice in set theory*, Bull. Acad. Polon. Sci. 26 (1978): PP ⇒ AC_WO; Pincus' PP ⇒ DC.
- B. Banaschewski and G. H. Moore, *The dual Cantor–Bernstein theorem and the partition principle*, NDJFL 31 (1990).
- M. Higasikawa, NDJFL 36 (1995).
- A. Blass and D. Kulshreshtha, *Cardinal well-foundedness and choice*, arXiv 2310.09643.
- B. Venkataramani, *Choice principles in countable partition models*, arXiv 2610.29752, for the properties of V_F+ and V_p+.
- A. Banerjee, arXiv 2109.05914.
- B. B. Bruce, Rose-Hulman Undergrad. Math. J. 17 (2016).
- T. Jech, *The Axiom of Choice* (1973).
- Not used: the conditional claim of arXiv 2103.16541, a model of ZFU with PP + ¬AC "if Flow is consistent". Its framework is not a Fraenkel–Mostowski model over ZFA + AC.
