# Instance profiles of undecidable problems

Status: internally audited by adversarial re-derivation on 2026-12-07; not human-reviewed. See "Audit (2026-12-07)" in README.md.

For a sound theory T and an undecidable problem P with a fixed defining formula σ, which no-instances can T prove
to be no-instances? This folder studies the map T ↦ N_T(P) = { x : T ⊢ ¬σ(x) } for the Σ1-complete problems of
this repository: Hilbert's tenth problem over Z, O_K, Q (assuming Bhargava–Burungale, arXiv 2611.16130), over
Q̄[z] and C[z], the product-count fragments H_n, function rings on semialgebraic sets of dimension ≥ 2, and mapping
degree sets of 8-manifolds. The question was whether this profile is a "tier" that separates such problems. The
answer: it collapses for problems whose completeness is provable in the base theory, and the only invariant left is
the Π1 content of T. Inside one problem there is a real hierarchy of instances (a rank up to ε0), and it is the
same for every such problem.

## Results

| # | Statement | Status |
|---|---|---|
| Thm 1 | Y_T(P) = P; N_T(P) is c.e.; the T-hard core (true no-instances T cannot refute) is productive and contains an infinite computable set, uniformly in T | KNOWN (standard), restated |
| Thm 2 | For every Σ1 problem with a **true** reduction from the halting problem, a T-independent no-instance f(q_T) exists, computable from T, of size ≤ L_f(\|T\| + c). The reduction does not have to be provable in T | PROVED |
| Thm 3 | The consistency instance f(γ_T): T cannot refute it as soon as T proves the **forward (witness-building) half** of the reduction; with both halves provable it is equivalent to Con(T) | PROVED |
| §2.1 | Explicit independent instances for H10(Z), H10(Q̄[z]) / H10(C[z]) (Pell-torus systems), H_n, H10(Q), H10(O_K), all rings between Nash and continuous functions on dim ≥ 2, and degree-one maps between 8-manifolds | PROVED / CONDITIONAL exactly as the undecidability (Sun; Bhargava–Burungale); degree sets need a uniformity check (U) |
| Lemma 4 | Both halves of Denef's Pell-torus reduction Z → Q̄[z] are provable in EA | PROVED (the backward half argued, not formalised in detail) |
| Thm 7 | Smallest independent instance: max over theories of description length ℓ is ℓ ± O(log ℓ), for every problem with a linear-size reduction | PROVED (Diophantine form of Chaitin's observation) |
| Thm 8 | **Collapse.** For B-provably complete problems: N_T(P) ⊆ N_{T'}(P) iff Th_Π1(T) ⊆ Th_Π1(T'); (P, N_T(P)) is effectively inseparable; hence any two such pairs, for any two problems and any two theories, are computably isomorphic | PROVED (from Smullyan / Muchnik) |
| Thm 10 | The provability preorder induced on instances is the whole Π1-Lindenbaum preorder of B (dense), invariant under B-provable reductions, not under merely true ones | PROVED (density quoted from Shavrukov–Visser) |
| Thm 13 | Consistency rank ρ(x) along EA_α (α < ε0): finite rank iff PA refutes x; realised values are exactly 0 and the successors below ε0; preserved by EA-provable reductions | PROVED, using the Schmerl–Beklemishev formula (quoted) |
| Rem 14 | Without fixed notations the rank collapses to ≤ ω + 1 (Turing 1939, Feferman 1962) | KNOWN |

## The strongest new statement

For every problem in the stock with a Σ1 definition, independence of a concrete instance from T costs nothing
beyond the truth of the undecidability proof (Thm 2). For problems that are provably complete in a base theory B,
the pair (yes-instances, T-refuted instances) is the same up to computable isomorphism for all problems and all
theories T ⊇ B (Thm 8). Logical strength gives no tier among them; it only ranks the instances of each one, and the
ranking is the same for all of them (Thm 10, Thm 13).

## Known vs new

Known: productivity of the hard core; effective inseparability of theorems and refutables (Smullyan); the
isomorphism of effectively inseparable pairs (Muchnik, Smullyan); Pour-El–Kripke for theories; Chaitin's
description-length bound; Turing's and Feferman's completeness of progressions; Schmerl–Beklemishev Π1-ordinals;
Shavrukov–Visser density. New here, as far as our search went: the formulation as instance profiles of these
specific problems, the observation that only a true reduction (Thm 2), or only the forward half (Thm 3), is needed,
the explicit instances of §2.1, and the collapse statements Thm 8 and Thm 10 in this form. We found no source that
states them for these problems; they are short consequences of the classical results.

## Audit (2026-12-07)

Internally audited by adversarial re-derivation on 2026-12-07; not human-reviewed.

| Statement | Verdict | Literature |
|---|---|---|
| Thm 1 | VERIFIED | CLASSICAL (Post; Rogers §7) |
| Thm 2 | VERIFIED (uses only consistency of T) | CLASSICAL in substance (productive-function / recursion-theorem argument) |
| Thm 3 | VERIFIED-MODULO [Gödel's second theorem] | KNOWN in spirit |
| §2.1 table | VERIFIED given the cited reductions; Nash–continuous row corrected (Remark 5 holds for the word-problem systems Σ_w only); degree-set row conditional on (U) | — |
| Lemma 4 | VERIFIED as informal mathematics; the EA-formalisation of the backward half is argued, not written out | Denef 1978 (the mathematics) |
| Thm 7 | VERIFIED | KNOWN (Chaitin's description-length bound, Diophantine form) |
| Thm 8(a) | VERIFIED | KNOWN in substance (formalised MRDP, Gaifman–Dimitracopoulos) |
| Thm 8(b), (c) | VERIFIED-MODULO-UNREAD [Smullyan 1961; Muchnik 1958: effectively inseparable pairs of c.e. sets are computably isomorphic] | FOLKLORE-LIKELY corollary; closest prior statement Pour-El–Kripke 1967 (theories); instance-pair form NOT-FOUND-IN-LITERATURE |
| Thm 10 | VERIFIED; density VERIFIED-MODULO-UNREAD [Shavrukov–Visser 2014] | — |
| Thm 13 | VERIFIED-MODULO-UNREAD [Schmerl 1979; Beklemishev 2003: PA ≡_Π1 union of EA_α, α < ε0]; (b), (c) re-derived | FOLKLORE-LIKELY |
| Rem 14 | VERIFIED-MODULO-UNREAD [Turing 1939] | CLASSICAL |

## Open questions

1. (U) for degree sets: is the 8-manifold pair of the sign-selection construction computable from an index of the
   c.e. set? (Expected yes.)
2. Is there a *natural* Σ1 definition of one of our problems that is not EA-provably complete? (See the companion
   package ProvableReductionsBetweenUndecidableProblems; we conjecture no.)
3. Rank for function-ring problems whose natural definition is Σ¹₁: the instance preorder there is taken in a
   second-order base; does it coincide with the arithmetic one (it does when the base proves that Nash witnesses
   suffice)?

## Credits

K. Gödel; A. M. Turing; S. Feferman; E. Post; H. Rogers; R. Smullyan; A. A. Muchnik; M. B. Pour-El and S. Kripke;
G. Chaitin; U. Schmerl; L. Beklemishev; V. Shavrukov and A. Visser; H. Gaifman and C. Dimitracopoulos; J. Denef;
Z.-W. Sun; M. Bhargava and A. Burungale; P. Koymans and C. Pagano; L. Alpöge, M. Bhargava, W. Ho, A. Shnidman;
P. S. Novikov and W. W. Boone; Y. Matiyasevich, J. Robinson, M. Davis, H. Putnam; J. P. Jones.
