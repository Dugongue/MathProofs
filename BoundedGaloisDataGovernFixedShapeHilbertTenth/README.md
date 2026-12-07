# Bounded Galois data govern fixed-shape Hilbert's tenth problem over PAC and PSC fields

**Status: written proof; internally audited by adversarial re-derivation on 2026-12-07; not human-reviewed (see the Audit section of README.md).** Informal mathematics.

Over a field K, H10(K) is the set of integer polynomial systems solvable in K. The fragment H10_{v,d}(K) is its restriction to v unknowns and degree d. Earlier packages produced isolated fields whose H10 is undecidable while every fragment is decidable (non-uniform undecidability), or whose fragments sit at one intermediate degree. This package turns those examples into a classification over PAC fields, with a realisation theorem for computable fields. Full proofs are in [Proof.md](Proof.md).

## Results

| # | Statement | Status |
|---|---|---|
| 1.1 | For **every** commutative ring S, H10_{v,d}(S) is many-one equivalent to the parameter set of one generic template. So undecidability (resp. Σ1-hardness) thresholds equal template thresholds, and a Σ1-complete fragment forces a universally uniform problem. | PROVED |
| 2.2 | PAC fields of characteristic 0: Root_{≤dv}(K) ≤_m H10_{v,d}(K) ≤_tt Gal_T(K), with T = T(v, d) computable. Gal_T is the conjugacy class of the image of the absolute Galois group of K in every Galois group with a faithful permutation action of degree ≤ T. H10_{v,d}(K) depends only on Gal_T(K). H10_{1,d} ≡_m Root_{≤d}. | PROVED |
| 2.4 | Pseudo-S-closed fields: the same, with the local datum restricted to those bounded Galois extensions | PROVED (reading of the cited proof) |
| 3.1 | PAC: all fragments decidable but H10 undecidable **iff** every bounded root datum Root_{≤B}(K) is decidable, but not uniformly in B. Some fragment Σ1-hard iff some Root_{≤B} is. | PROVED |
| 3.x | A Σ1-hard fragment does not imply an interpretation of Z (pseudo-finite example), and having no linked model of Z does not imply decidable fragments. So "every fixed shape decidable" is strictly stronger than "no linked model of Z". | PROVED (assembled) |
| 4.3 | **Realisation.** For every uniformly c.e. sequence (A_j) and odd primes q_1 < q_2 < … there is a computable algebraic PAC field K with Root_{≤B}(K) ≡_tt ⊕_{q_j ≤ B} A_j, fragments sandwiched as ⊕_{q_j≤dv} A_j ≤ H10_{v,d}(K) ≤ ⊕_{q_j≤T(v,d)} A_j, and H10(K) ≡_tt ⊕_j A_j. | PROVED |
| 4.4 | Fragment-degree sequences of computable fields: ascending is necessary. Every uniformly c.e. ascending sequence of c.e. degrees occurs along a cofinal chain of fragments. The whole problem is an upper bound but never a least upper bound when the sequence is strictly ascending infinitely often (Spector). Intermediate-degree fragments with a 1-complete whole problem occur in computable fields. | PROVED |

The key new lemma (4.2): for a fixed number field M, whether c^{1/q} lies in M·Q^tr(√−1) is the same for all positive integers c with a prime factor ℓ ∤ q·disc(M(√−1)) to an exponent prime to q. So only finitely many radicands, computable from M, can matter for a given fragment instance.

## What is known and what is new

Known: H10 ≡_tt Root over PAC fields (Fried–Jarden; uniform form in the cited packages); Pop's theorem that Q^tr(√−1) is PAC; Kummer theory; Spector's exact pair theorem; Friedberg–Muchnik.

New as far as our search shows: the extension of the fragment–template equivalence to all rings; the bounded-Galois-quotient invariant for fixed shapes; the iff for non-uniformity over PAC fields; and the realisation theorem for computable fields (previously intermediate fragments were only available in non-computable pseudo-finite fields). Not compared in detail: Jarden–Shlapentokh, *Decidable algebraic fields* (J. Symb. Log. 2017).

## Open questions

1. The exact permutation degree a shape-(v, d) system can see: it lies between dv and T(v, d).
2. Does the computable PAC field with a Σ1-complete fragment (Corollary 4.4(e)) have a Diophantine model of Z?
3. A characterisation of non-uniform undecidability beyond PAC/PSC fields (one direction is proved: a linked model of Z excludes it).

## Audit (2026-12-07)

Internally audited by adversarial re-derivation on 2026-12-07; not human-reviewed. Compared with Jarden–Shlapentokh (arXiv 1502.03885, read).

| # | Verdict | Literature |
|---|---|---|
| 1.1 | VERIFIED | NOT-FOUND-IN-LITERATURE (routine) |
| 2.2 | VERIFIED; strengthened: H10_{v,d}(K) ≤_m Root_{≤B′(v,d)}(K) (monotone disjunction) | KNOWN in substance (Fried–Jarden) for the whole problem |
| 2.4, PRC paragraph | VERIFIED (TameFieldsHilbertTenthTransfer Thm 4, 5 re-derived; modulo Macintyre model completeness, Prestel–Roquette, Tarski) | — |
| 3.1 (a)–(c) | VERIFIED | — |
| 3.1 (d) | GAP-REPAIRED: the proof used a tt-reduction, which does not transfer Σ1-hardness; repaired by the many-one reduction above | — |
| 3.x | VERIFIED | — |
| 4.1 | VERIFIED | Kummer theory |
| 4.2 | VERIFIED (the flagged "same for all admissible c": correct; it is an isomorphism of abstract Galois data, wording clarified) | NOT-FOUND-IN-LITERATURE |
| 4.3 | **FALSE as stated** for an arbitrary computable injection (j, x) ↦ ℓ_{j,x}; counterexample with the range a noncomputable c.e. set of primes. **Correct with computable range** (repair written; the fields of 4.4 are built that way) | NOT-FOUND-IN-LITERATURE |
| 4.4 (a), (b), (d), (e) | VERIFIED after the 4.3 repair | Spector (exact pairs), Friedberg–Muchnik |
| 4.4 (c) | GAP-REPAIRED: "never the supremum" holds only for sequences that are not eventually constant | — |

Galois data of K (Theorem 4.3): characteristic 0, perfect, algebraic, PAC, Gal(K) normal in Gal(Q^tr(√−1)) with abelian quotient; **not bounded**, hence not simple. The extension (strictly ascending fragment chains with 1-complete or intermediate whole problem; exact realisation theorem and its limits) is in the package FragmentDegreeSequencesOfComputablePACFields.

## Credits

M. Fried and M. Jarden (field arithmetic, PAC fields); F. Pop (Q^tr(√−1) is PAC); J. Heintz (effective Bezout bounds); C. Spector (exact pairs); R. Friedberg and A. Muchnik (intermediate c.e. degrees); E. Hrushovski, Z. Chatzidakis, L. van den Dries, A. Macintyre and S. Shelah (simplicity of pseudo-finite fields, used through the cited package).
