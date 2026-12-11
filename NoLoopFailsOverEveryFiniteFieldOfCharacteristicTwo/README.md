# No loop fails over every finite field of characteristic two

**Summary.** Q. Tang (Hexagon 2612.01270) refuted the no loop and strong no loop conjectures with one algebra over F₂. Its bad simple module has endomorphism field F₈. Base change carries the example to fields not containing F₈, but over F₈, F₆₄, … the loop splits into a 3-cycle. So the question "does no loop fail over F₆₄?" was left open (package NoLoopFailsOverEveryCharTwoFieldNotContainingF8).

We show that Tang's construction is not tied to F₈. It depends on four constants, and only two steps of the proof use their values: the well-definedness of a derivation, and a 48 × 48 rank computation. We isolate the conditions the constants must satisfy (*admissibility*), redo the rank computation by hand for arbitrary admissible constants over an arbitrary cyclic cubic extension D/k in characteristic 2, and show that admissible constants always exist (additive Hilbert 90). Combined with restriction of scalars, this gives the following.

## Main theorem

**Theorem.** Let k be a field of characteristic 2 whose absolute Galois group has order divisible by 3. Equivalently, some finite separable extension of k has a cyclic cubic extension. Then there is a finite-dimensional k-algebra A of finite global dimension with a simple module L such that Ext¹_A(L, L) ≠ 0. If k itself has a cyclic cubic extension D, one can take End_A(L) = D and dim_k L = 3.

**Corollary.** No loop and strong no loop fail over:
- every finite field of characteristic 2, in particular F₆₄ (End(L) = F_{2^18}), F₈ and F₄;
- F̄₂(t), even though it contains the algebraic closure of F₂;
- F₂((t)), and every local and global field of characteristic 2.

Ingredients:
- Lemma 1.1: admissible constants (α, u, v) exist. The conditions are u ∉ k, α ∉ k, and v + φ(v) = α(u + φ(u)).
- Lemma 2.1(b): Tang's derivation is well defined iff the third admissibility condition holds.
- Lemma 3.1: Tang's system (3.3) has rank 23 (kernel dimension 25 over D) for every admissible triple. The proof is by hand, with one dependency coming from the third condition.
- Prop 4.1: the stable endomorphism ring is D[t; φ²]/(t²).
- Lemma 6.2: 3 | #G_k iff a finite separable layer has a ℤ/3 quotient.

## Relation to the literature

- Hexagon 2612.01270 (Q. Tang), §§2–5 and Appendix A. These are the construction and its F₈ verification. We use §§4–5 (approximations, Iyama completion, tilting) as written, after checking that they are field-independent. We replace the F₈-specific Lemma 2.1 (relation check) and Lemma 3.1 (Sage-certified rank) by general proofs.
- K. Igusa, S. Liu, C. Paquette, Adv. Math. 228 (2011): strong no loop holds over algebraically closed fields.
- Repository packages:
  - NoLoopsOnlyInGaloisTwistedComponents: every counterexample is Galois-twisted.
  - PeriodicDualNumberObjectsAreGaloisTwisted: Tang's configuration and its twist law; its open question 3 asks which data (D, τ) are realized.
  - NoLoopFailsOverEveryCharTwoFieldNotContainingF8: base change. The present package supersedes it: every field it covers is also covered here, and every field containing F₈ that has a cyclic cubic extension is new.
- O. Iyama, PAMS 131 (2003). J. Rickard, JLMS 39 (1989).

## Results

| Statement | Status |
|---|---|
| Lemma 1.1: admissible constants exist for every cyclic cubic D/k, char 2 | PROVED |
| Lemma 2.1: derivation well defined ⇔ v + φv = α(u + φu); δ² = 0 | PROVED |
| Lemma 3.1: dim_D ker M = 25 for all admissible constants | PROVED |
| Prop 4.1: End‾_E(V) ≅ D[t; φ²]/(t²) | PROVED, using Tang's Lemmas 2.2–2.3 (constant-free, re-checked) |
| Thm 5.1: counterexample over every char-2 field with a cyclic cubic extension | PROVED, using Tang's §§4–5 as a named input (field-free, re-checked) |
| Cor 6.3: counterexample over every char-2 field with 3 \| #G_k, incl. all finite fields, F̄₂(t) | PROVED, same input |
| Characteristic 0 or odd characteristic | OPEN |
| Char-2 fields with 3 ∤ #G_k, e.g. ⋃_{m odd} F_{2^m} (Galois group ℤ₂) | OPEN |
| Quadratic endomorphism field (e.g. over ℝ, or F₂ with End = F₄) | OPEN |

Status: written proof, not independently audited.

**Score: 5/10.** This settles the field question left open by base change: the counterexample is a characteristic-2 phenomenon governed by the 3-part of the Galois group, not an accident of F₂/F₈. The construction itself is Tang's. Proposed Top-40 rank ≈ 39 (borderline).

## Open questions

1. Does strong no loop fail in characteristic 0, for example over ℚ with a cyclic cubic End field? Tang's mechanism needs δ² to be a derivation and b² to be central, which are characteristic-2 facts. A characteristic-p version with δ^p and a cyclic degree-p extension is the natural next test.
2. Over a char-2 field whose Galois group is a pro-2 group (e.g. ⋃_{m odd} F_{2^m}), is there a counterexample with a 2-power twist?
3. What is the minimal k-dimension of a counterexample algebra over F₆₄?

## Credits

Q. Tang (Hexagon 2612.01270); K. Igusa, S. Liu, C. Paquette; O. Iyama; J. Rickard.
