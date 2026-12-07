# GaloisSourcesOfUndecidability

**Status: written proof; internally audited by adversarial re-derivation on 2026-12-07; not human-reviewed (see the Audit section of README.md).** Statements marked BB assume Bhargava–Burungale (arXiv 2611.16130): Z is Diophantine in Q.

Undecidable Hilbert's tenth problems can be undecidable for different reasons. An *arithmetic source* means a Diophantine model of Z. A *Galois source* means the problem is equivalent to knowing which one-variable polynomials have roots, as for PAC fields. *Residue inheritance* passes undecidability through a henselian residue field. This package proves that the first two are separated at the same Turing degree, even when a one-one reduction from H10(Z) exists. It also shows that undecidability can be *non-uniform*: every bounded fragment is decidable while the whole problem is undecidable, even Σ1-complete.

## Results

| # | Statement | Status |
|---|---|---|
| 0.1–0.3 | Definitions: algebra-respecting (= induced by a Diophantine model) and linked reductions; arithmetic, residue, Galois and topological sources; templates, fragments H10_{v,d}, uniform / universal / non-uniform undecidability | definitions |
| 0.4 | For fields: uniformly undecidable ⟺ some fragment H10_{v,d} is undecidable | PROVED |
| 1.1 | A field of characteristic 0 with a linked Diophantine model of Z (algebraic parameters) has a Σ1-hard fragment H10_{v,d}. Hence Z, O_K, Q (BB) and Q((t)) (BB) are universally uniform | PROVED |
| 2.2–2.5 | For every X ⊆ N there is a countable pseudo-finite field F_X of characteristic 0 with H10(F_X) ≡_T X and X ≤_1 H10(F_X). Every fragment H10_{v,d}(F_X) is decidable. Th(F_X) is supersimple, so F_X interprets no structure with the strict order property (Z, Q, ordered fields, Q_p, Q((t))), even first-order with parameters | PROVED |
| 2.6 | Mechanism separation: H10(Z) ≤_1 H10(F_K) ≤_T H10(Z) (K the halting set), but there is no algebra-respecting reduction, and indeed no interpretation of Z at all | PROVED |
| 3.1 | K_X = Q^tr(√−1)(2^{1/q_n} : n ∈ X): computable PAC fields; for X the halting set, H10(K_X) is 1-complete (computably isomorphic to H10(Z) by Myhill), yet every fragment is decidable; no linked model of Z | PROVED |
| 4.1 | Residue inheritance is not an independent mechanism: it passes on the residue field's source. Q((t)) inherits an arithmetic source (BB); F_X((t)) inherits a Galois source and interprets no Z | PROVED; the second part cites Chernikov–Hils |
| 5 | Placement table for the undecidable problems under study | PROVED / KNOWN / OPEN per row |
| 6.1–6.2 | Conjectures: finitely generated rings with undecidable H10 always have an arithmetic source; for finitely generated fields of characteristic 0, undecidable ⟺ universally uniform | CONJECTURE |

Strongest new statement (Cor. 2.6 with Thm 2.5): there is a countable field F with H10(Z) ≤_1 H10(F) ≡_T H10(Z) in which Z is not first-order interpretable even with parameters, and in which every bounded-shape fragment of H10 is decidable. Turing degree, and even one-one reducibility from H10(Z), do not determine where the undecidability comes from.

The question "can a Σ1-complete problem be undecidable only non-uniformly?" is answered **yes** (Thm 3.1). Uniformity is a property of the syntax: H10(K_X) and H10(Z) are computably isomorphic as sets.

## Known versus new

- KNOWN: H10 ≡_tt Root for PAC fields (Fried–Jarden; uniform form in the packages TameFieldsHilbertTenthTransfer and AlgebraicFieldsHilbertTenthSpectrum). Also Ax (ultraproducts of finite fields are pseudo-finite), Chebotarev, Pop (Q^tr(√−1) is PAC), simplicity of pseudo-finite fields (Hrushovski; Chatzidakis–van den Dries–Macintyre), Shelah (simple ⇒ no strict order property), Chernikov–Hils (NTP2 transfer), Heintz (effective Bezout), and Myhill.
- Computable PAC fields of every c.e. degree are also constructed in the package HilbertTenthDegreesOfComputableFields, by a related coding with fields of distinct prime degrees.
- Not found in the literature (searches on fragments of H10 over PAC / pseudo-finite fields, and on interpretability of arithmetic versus H10 degree): the non-uniformity results (Lemma 2.4 used for Thms 2.5(2) and 3.1(2)), the coding τ_X, and the separation Cor. 2.6. The ingredients are classical, so parts may be folklore.

## Weakest step

Lemma 2.4 bounds the degree of every root query in the PAC decision procedure by a function of (number of unknowns, degree). It relies on effective Bezout-type bounds (Heintz) for components, singular loci and intersections, which are cited and not re-derived. Theorem 4.1(b) cites the Chernikov–Hils NTP2 transfer without re-derivation.

## Open questions

Does K_X have an unlinked Diophantine model of Z? Is there a computable PAC field with simple theory and 1-complete H10? Is there an algebra-respecting reducibility for the topological stock (degree sets, π₁ realisations)? See Proof.md §6.

## Audit (2026-12-07)

Internally audited by adversarial re-derivation on 2026-12-07; not human-reviewed. Tested against Ax, Fried–Jarden, Chatzidakis–van den Dries–Macintyre, Chatzidakis (PAC: simple iff bounded), Shelah (simple implies no strict order property) and Jarden–Shlapentokh (arXiv 1502.03885, read).

| # | Verdict | Literature |
|---|---|---|
| 0.4 | VERIFIED | elementary |
| 1.1 | VERIFIED-MODULO [DPRM; parameter elimination re-derived for fields] | FOLKLORE-LIKELY |
| 2.1, 2.2 | VERIFIED (correction: the q_n must be odd) | NOT-FOUND-IN-LITERATURE (the coding τ_X) |
| 2.3 | VERIFIED | KNOWN (Ax; Fried–Jarden Ch. 20) |
| 2.4 | VERIFIED-MODULO [effective Bezout bounds, Heintz 1983; not re-read] | NOT-FOUND-IN-LITERATURE |
| 2.5 (1), (2) | VERIFIED | NOT-FOUND-IN-LITERATURE |
| 2.5 (3) | GAP-REPAIRED: the reason given for Q_p ("Q_p interprets Q") is false; the conclusion holds because v(x) < v(y) gives Th(Q_p) the strict order property | KNOWN ingredients |
| 2.6 | GAP-REPAIRED: "11 unknowns, degree 4" is not a known undecidable shape over Z; corrected to "11 unknowns, or degree 4 with 58 unknowns" | — |
| Remark (a) after 2.6 | FALSE as stated (non-algebraic fields with parameters: Q^rc(t)); correct for algebraic fields and for parameter-free models | — |
| 3.1 | VERIFIED-MODULO [Pop: Q^tr(√−1) is PAC; source not re-read] | NOT-FOUND-IN-LITERATURE |
| 4.1 (a) | CONDITIONAL on Bhargava–Burungale | — |
| 4.1 (b) | VERIFIED-MODULO-UNREAD [Chernikov–Hils NTP2 transfer] | KNOWN ingredients |
| 5 | per row; the Z row corrected as in 2.6 | — |

Findings.
- **Which data carries X in the pseudo-finite F_X.** Only the algebraic part Q̄(τ_X) (the conjugacy class of the procyclic group generated by τ_X), in the ring language without parameters. By Ax the complete theory of F_X is decidable relative to Root(F_X) ≡_T X; there is no conflict with Ax, whose decidability concerns the common theory of all pseudo-finite fields. F_X is bounded (Galois group Ẑ), so the simplicity argument is valid, and the non-interpretability statement is for first-order interpretations with parameters.
- **K_X is unbounded** (infinitely many cyclic extensions of each odd prime degree outside {q_n}), hence its theory is not simple. The package said "not known to be bounded".
- **Question Q1 is answered in positive characteristic** by F_p^(N_K) (HilbertTenthDegreesOfComputableFields, Thm 2.2): computable, pseudo-finite, 1-complete H10, all fragments decidable. Characteristic 0 remains open.

## Credits

Ax. Fried and Jarden. Pop. Chebotarev. Dedekind. Hrushovski. Chatzidakis, van den Dries and Macintyre. Shelah. Chernikov and Hils. Heintz. Myhill. Davis, Putnam, Robinson and Matiyasevich. Sun (universal equations in 11 unknowns over Z). Bhargava and Burungale. Anscombe and Fehm. J. Robinson.
