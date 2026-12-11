# The spectrum of p-Jordan exponents: every value in [1, 2], and exotic irrational values between 2 and 3

Kourovka Problem 21.121 (C. Shramov) defines, for a prime p, the p-Jordan exponent e(Γ) of a group Γ: the infimum of the e for which every finite subgroup G ≤ Γ has a normal abelian p'-subgroup of index at most J·|G|_p^e. Part (a), whether the infimum is attained, was answered negatively in September 2026; part (b), e(Γ) ≤ 3, is proved in the solved-conjectures collection. This package asks which numbers occur as p-Jordan exponents. Apart from the degenerate value (bounded Sylow orders), every exponent lies in [1, 3]. For every prime p, every real number in [1, 2] occurs, attained or not as one wishes (attained at every e ∈ (1, 2], non-attained at every e ∈ [1, 2)), already for 2-generated groups. For p = 2 there are also infinitely many irrational exponents strictly between 2 and 3: log|S|/log|S|_2 for S = SL_2(2^f) and S = Sz(2^f) with f prime, accumulating at 5/2 and 3. Finally, for each real c, whether c is an admissible exponent of a finitely presented group is undecidable.

## Main theorems

Write E_p for the set of p-Jordan exponents of p-Jordan groups (with −∞ for groups with bounded finite p-subgroups; read 0 if exponents are restricted to be nonnegative).

- **Theorem A (range).** E_p ⊆ {−∞} ∪ [1, 3]. The bound 3 is the collection entry; the gap (−∞, 1) is elementary.
- **Theorem B (continuum).** [1, 2] ⊆ E_p for every p. For every e ∈ (1, 2] some countable, even 2-generated, group has exponent e attained; for every e ∈ [1, 2) some such group has exponent e not attained. The groups are free products of Frobenius groups F_{p^c} ⋊ μ_{n_c}, with n_c the part of the cyclotomic value Φ_c(p) prime to c, and e(Γ_S) = 1 + limsup_{c∈S} φ(c)/c.
- **Theorem C (exotic values, p = 2).** For every nonempty set T of groups from {A_5} ∪ {SL_2(2^f), Sz(2^f) : f an odd prime}, the restricted direct product of countably many copies of each S ∈ T has 2-Jordan exponent exactly sup_{S∈T} log|S|/log|S|_2, attained with J = 1. So E_2 ∩ (2, 3) is infinite, contains irrational values such as log 504/log 8 ≈ 2.9925 and log 29120/log 64 ≈ 2.4716, and has accumulation points 5/2 and 3.
- **Theorem D (undecidability).** For every real c, the set of finite presentations of p-Jordan groups admitting exponent c is not recursive (Adian–Rabin, using Thompson's group V).

## Relation to the collection entry

- Entry: **shramov-kourovka-21-121b-p-jordan**, github.com/1337isnot1337/solved-conjectures/tree/main/results/shramov-kourovka-21-121b-p-jordan, credited to Cinna Davis's project (with C. Shramov credited for the problem). Theorem: for every p-Jordan group Γ, e(Γ) ≤ 3, and 3 is attained when e(Γ) = 3 (CFSG). Verification label: ⬜ written proof with internal review and a Python checker; no Lean.
- We use it only for the upper end of Theorem A. Theorems B, C and D do not depend on it.
- Prior work: A. Jayadevan (Zenodo 10.5281/zenodo.22751568) gave non-attainment at e = 1. M. Kinyon and J. Urban (GitHub JUrban/kour1, September 2026) gave non-attainment at e = 1 + log 3/log 8 for p = 2, showed that 2 is admissible for virtually soluble groups, and computed the exact attained exponent log 60/log 4 for the restricted power of A_5. Theorem C is their A_5 argument carried over to infinite families and to unions. They do not treat the continuum [1, 2], the SL_2(2^f) and Suzuki families, or decidability.

## Results

| Statement | Status |
|---|---|
| e(Γ) ≥ 1 unless finite p-subgroups are bounded, when every real is admissible | PROVED |
| E_p ⊆ {−∞} ∪ [1, 3] | PROVED (upper end from the collection entry, written proof) |
| Every e ∈ [1, 2] is the exponent of a countable 2-generated group, for every p | PROVED |
| Attained at every e ∈ (1, 2]; non-attained at every e ∈ [1, 2) | PROVED |
| p = 2: exponent sup_{S∈T} log\|S\|/log\|S\|_2 for unions of SL_2(2^f), Sz(2^f) (f prime) and A_5 powers | PROVED (A_5 alone: Kinyon–Urban) |
| E_2 ∩ (2, 3) infinite, with accumulation points 5/2 and 3 | PROVED |
| "p-Jordan with exponent c admissible" undecidable for finitely presented groups | PROVED |
| E_p ∩ (2, 3) = ∅ for odd p | OPEN |
| E_2 ∩ (2, 3) countable; exactly the closure under suprema of the values above | OPEN |
| Exponent 2 non-attained for some group | OPEN |

Status: written proof, not independently audited.

## Open questions

1. For odd p, is E_p = {−∞} ∪ [1, 2] ∪ {3}? A positive answer would need every family of finite subgroups with ratio above 2 to contain SL_2(q)-type subgroups of unbounded q.
2. For p = 2, is E_2 ∩ (2, 3) countable, and which further simple groups or non-split extensions contribute values?
3. Is there a p-Jordan group whose exponent 2 is not attained?
4. Is the exponent of a finitely presented p-Jordan group always a computable real?

## Score

5.5/10: a complete answer to "which exponents occur" on [1, 2] and an infinite exotic family above 2, in a problem area with active current interest, but the hardest part (the gap question for odd p) stays open. It would rank around 38–40 of the Top-40.

## Credits

Problem: C. Shramov (Kourovka Notebook 21.121). Upper bound 3: the solved-conjectures collection entry above. Non-attainment at e = 1: A. Jayadevan. A_5 exponent, the soluble bound and the decomposition method: M. Kinyon and J. Urban. Classical inputs: Dickson's and Suzuki's subgroup theorems, Schur–Zassenhaus, Burnside, the Higman–Neumann–Neumann embedding, Bass–Serre fixed points, the Adian–Rabin theorem, and finite presentability of Thompson's group V (Cannon–Floyd–Parry).
