# Solvability probabilities are not random, and information tiers of Diophantine problems

**Status: internally audited by adversarial re-derivation on 2026-12-07; not human-reviewed.** See "Audit (2026-12-07)" below. Informal proofs, self-checked once. Quoted inputs: the Kučera–Slaman theorem (random left-c.e. reals are Solovay complete), Barzdin's bound, Kummer's theorem and gap theorem on the complexity of c.e. sets, Chaitin's theorem that bounded initial-segment complexity implies computability, and the Davis–Putnam–Robinson–Matiyasevich theorem. Statements over Q assume Bhargava–Burungale (arXiv 2611.16130: Z is Diophantine in Q).

## Question

(1) Define the "halting probability of a ring": the probability Ω_R that a randomly chosen polynomial system is solvable over R. Is it left-c.e.? Martin-Löf random? For which rings? (2) Which undecidable problems carry Chaitin-type information (n bits per n instances) and which only Barzdin-type information (O(log n))?

## Results

| # | statement | status |
|---|---|---|
| Thm 1 | For any instance encoding by a c.e. prefix-free code of computable measure, and any c.e. problem A, Ω(A) = Σ_{x ∈ A} 2^{−|code(x)|} is left-c.e. and Ω(A) ≡_T A, with A ≤_wtt Ω(A) (corrected: was ≡_wtt) | PROVED (standard argument) |
| **Thm 2** | **For every c.e. subset X of a c.e. prefix-free set P of computable measure, μ(X) = Σ_{p∈X} 2^{−\|p\|} is not Martin-Löf random** | PROVED (direct proof from Kučera–Slaman) |
| **Cor 3** | For every computable ring or field R (Z, O_K, Q, F_q(t), C[z] with algebraic coefficients, computable fields of any c.e. degree) and every such encoding of polynomial systems, Ω_R is left-c.e., Turing-equivalent to H10(R) (corrected: was wtt), and **never random**. "Which rings give random Ω": none. Relativised: the probability that a system has a finite value set is never ∅′-random | PROVED |
| Remark 4 | Chaitin's Ω escapes Thm 2 only because its weights are adapted to the halting set (the code is dom U itself, a c.e. prefix-free set of non-computable measure). Randomness enters Diophantine problems through answers along families, not through solvability probabilities | — |
| **Thm 5** | **Information tiers.** Profile of a problem P := growth of C(B↾n) over all B ≤_m P (answers along computable instance sequences). Four tiers: (T0) ≤ log n + O(1) iff P decidable; (T1) ≤ log n + g(n) for every computable unbounded g: c.e. P of array computable degree; (T2) sup exactly 2 log n ± O(1): every m-complete c.e. P; (T3) n − O(log n): every Π₂-hard (or Δ₂-hard) P | PROVED (from Barzdin, Kummer, Chaitin) |
| Thm 6 | Placement: H10(Z), H10(O_K), H10(Q) under BB, H_n (n ≥ 99, cond. Sun), C[z]-systems at fibre dimension 11, degree-set membership — tier T2. Finiteness of value sets / projections over Z, over O_K with Z Diophantine, over Q under BB — tier T3 (Π₂-complete) | PROVED (given the cited completeness results) |
| — | Infinitude of the full solution set of a polynomial over Z | T3 if Π₂-hard; known Σ₁-hard; T3 under Matiyasevich's finite-fold conjecture; T3 for exponential equations (Chaitin) |
| Conj 7 | An m-complete problem at level m of the Ershov hierarchy has profile sup (m+1) log n ± O(log log n); the upper bound is proved | CONJECTURE (upper bound PROVED) |

## What is known and what is new

KNOWN: Chaitin's Ω and its exponential Diophantine form (finitely vs infinitely many solutions); Ord–Kieu's parity form; Barzdin's 2 log n bound; Kummer's complex c.e. sets and gap theorem; Kučera–Slaman; Bienvenu–Downey's characterisation of Solovay functions (Σ 2^{−f(n)} random iff f is a Solovay function), of which Theorem 2 is a relative.

KNOWN IN SUBSTANCE (found in audit): Theorem 2 is a direct corollary of Bienvenu–Downey 2009, Theorem 2.5. NEW (as far as our searches found): the explicit statement of Theorem 2 for c.e. subsets of computable-measure codes and its consequence that no ring has a random solvability probability under any computable-measure encoding; the four-tier information classification stated for Diophantine problems and the placement table.

## Open questions

1. Is the infinitude problem for polynomial equations over Z Π₂-complete (equivalently tier T3)? It follows from finite-fold Diophantine representations.
2. For rings whose H10 is not c.e. (function rings where solvability may be only Σ¹₁), is Ω_R random relative to some oracle, and what is its arithmetical level?
3. Conjecture 7 (lower bound for d.c.e.-complete problems such as "exactly k solutions", if that problem is d.c.e.-complete).

## Audit (2026-12-07)

Internally audited by adversarial re-derivation on 2026-12-07; not human-reviewed.

Encoding. All randomness statements are about encodings by a c.e. prefix-free code P of COMPUTABLE measure (this includes every complete self-delimiting coding of coefficient lists, μ(P) = 1). They hold for every such encoding, not only for a constructed one. The hypothesis is essential and is exactly what separates the theorem from Chaitin's Ω: there are DECIDABLE prefix codes of measure Ω (pad each p ∈ dom U enumerated at stage s to its extensions of length max(|p|, s)), and under such a code even a decidable problem has random probability. The information tiers (Thm 5) are defined through ≤_m and are encoding-invariant.

| Statement | Verdict | Literature |
|---|---|---|
| Thm 1, left-c.e.; A ≤_wtt Ω(A) | VERIFIED | standard |
| Thm 1, Ω(A) ≤_wtt A (binary digits) | GAP-OPEN: the proof gives approximations with bounded use, not digits. Repaired statement Ω(A) ≡_T A (with A ≤_wtt Ω(A)) VERIFIED | — |
| Thm 2 (non-randomness) | VERIFIED (re-derived; also derived from the source) | KNOWN in substance: corollary of Bienvenu–Downey 2009, Thm 2.5 + Lemma 2.1 (source read) |
| Chaitin's Ω test | Thm 2 TRUE as stated; separating hypothesis = computable μ(P); corollary: dom U lies in no c.e. prefix-free set of computable measure | — |
| Cor 3 | VERIFIED with "≡_wtt" replaced by "≡_T" | NOT-FOUND-IN-LITERATURE as a statement about rings; trivial given Thm 2 |
| Remark 4 | VERIFIED | — |
| Thm 5 (T0) | VERIFIED-MODULO [Chaitin: C(B↾n) ≤ log n + O(1) for all n implies B computable] | CLASSICAL |
| Thm 5 (T1), (T2) | VERIFIED-MODULO-UNREAD [Barzdin's bound; Kummer's gap theorem, Downey–Hirschfeldt §16.1, quoted second-hand]; scope note added: c.e. problems of array noncomputable degree that are not m-complete are not classified | CLASSICAL inputs; tier packaging FOLKLORE-LIKELY |
| Thm 5 (T3) | VERIFIED | standard |
| Thm 6(a), (b) | VERIFIED given the cited completeness results | — |
| Thm 6(c) finite value sets Σ₂-complete | VERIFIED | CLASSICAL in substance (Fin is Σ₂-complete, Rogers; DPRM is uniform) |
| Thm 6(d), (e) | conditional as labelled | — |
| Conj 7 upper bound | VERIFIED | — |

## Credits

G. Chaitin; T. Ord, T. Kieu; Yu. Matiyasevich; J. P. Jones; Ya. Barzdin; M. Kummer; A. Kučera, T. Slaman; R. Solovay; L. Bienvenu, R. Downey; M. Davis, H. Putnam, J. Robinson; M. Bhargava, A. Burungale; Z.-W. Sun.

Full proofs: [Proof.md](Proof.md).
