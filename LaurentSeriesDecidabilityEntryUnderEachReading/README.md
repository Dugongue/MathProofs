# "Laurent series over ℤ_p": the decidability entry under each reading

**Status: REDUCTION + typecheck. Written proof, not independently audited.** The intended problem, decidability of F_p((t)), remains **open**. Nothing here decides it.

The list of unsolved problems asks: "Is the theory of the field of Laurent series over ℤ_p decidable?" Read literally, ℤ_p((t)) over the p-adic integers is not a field. This package sorts out every reading and shows that each one is either classical or at least as hard as F_p((t)).

## Main results

1. **Typecheck (Lemma 1).** R = ℤ_p((t)) is a PID that is not a field. Its residue fields are F_p((t)) at the prime p, and ℚ_p(π) at each irreducible distinguished polynomial, where 0 < |π| < 1. So the field reading forces ℤ_p = F_p, which is the classical open problem.
2. **The ring is at least as hard (Theorem 2).** Th(F_p((t)), t) ≤_m Th(ℤ_p((t)), t), by the quotient by p. The reduction sends existential sentences to existential sentences, so H10(F_p((t)), t) ≤_m H10(ℤ_p((t)), t). The same ring also interprets ℚ_p and every ℚ_p(p^{1/n}).
3. **p-adic reading (Theorem 3, classical).** Th(ℚ_p((t))) and Th(ℚ_p((t)), t) are decidable. More generally Th(k((t)), t) is decidable whenever k has characteristic 0 and decidable theory, via Pas's quantifier elimination and Ax–Kochen–Ershov.
4. **Cohen field (Theorem 4).** The unramified field E with residue field F_p((t)) satisfies Th(E) ≡_T Th(F_p((t))). The ≥ direction is proved here, through a ∅-definable valuation ring. The ≤ direction is cited from the Anscombe–Jahnke AKE theorem for Cohen rings.

## Comparison with the literature

| Reading / fragment | Known | Ours | Status |
|---|---|---|---|
| ℤ_p((t)) as a field | — | it is not a field (PID, p a non-unit) | PROVED |
| F_p((t)), existential, no t | decidable (Anscombe–Fehm, arXiv 1501.04522) | — | known |
| F_p((t)), existential, with t | decidable under resolution of singularities (Denef–Schoutens 2003) | — | known, conditional |
| F_p((t)), full theory | open | — | OPEN |
| Ring ℤ_p((t)) | not found | ≥_m F_p((t)), at every level including ∃ | PROVED (reduction) |
| ℚ_p((t)), with and without t | Ax–Kochen, Ershov 1965; Pas 1989 | written out | classical |
| Cohen field E of F_p((t)) | AKE: Anscombe–Jahnke, arXiv 1904.08297 | ≡_T F_p((t)) | ≥ PROVED, ≤ cited |
| Tame relatives | Kuhlmann; Lisinski, arXiv 2108.04132; Kartas, arXiv 2001.04424 (relative to the perfect hull) | — | known |

## Open questions

- Is Th(F_p((t))) decidable? Is its existential theory with t decidable unconditionally?
- Is the ring ℤ_p((t)) undecidable outright, for example by interpreting arithmetic as Delon did for k[[x, y]]? Lemma 1 makes R look like a ring of functions on the punctured p-adic disc. The obstruction is that its unit group contains t, so the usual pinning of powers fails.
- What is the theory of the field Frac ℤ_p[[t]]?

## Credits

J. Ax and S. Kochen; Yu. Ershov; J. Pas; J. Denef and H. Schoutens; S. Anscombe and A. Fehm (arXiv 1501.04522); S. Anscombe and F. Jahnke (arXiv 1904.08297); F.-V. Kuhlmann; V. Lisinski (arXiv 2108.04132); K. Kartas (arXiv 2001.04424); F. Delon.

See Proof.md.
