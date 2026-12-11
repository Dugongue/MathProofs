# ManinLeanDisproofIsDimensionZero

**Summary.** Left to Solve lists a Lean-accepted *refutation* of "Manin's conjecture" (problem `wp-manin-conjecture`, lefttosolve2/open-math-agents PR #168860). We check that statement against the source. The refutation uses n = d = 1, where the "Fano hypersurface" is a single point of P^1: the count stays bounded, while c·B·(log B)^{ρ−1} goes to infinity. That is a defect of the encoding, not a counterexample to Manin's conjecture.

We then show the encoding is much weaker than the conjecture even in positive dimension. The "Zariski open subset" is the complement of the zero loci of an arbitrary, possibly infinite, set of polynomials. Lemma 2 lets one delete rational points one at a time, so the statement only asks for *some* subset of X(Q) with the right counting function. As a result the formal statement is provable for the Fermat cubic surface and for the diagonal cubic threefold, where Manin's conjecture itself is open.

## Main theorems (full proofs in Proof.md)

- **Theorem 1.** For n = 1 the formal statement fails for every admissible F (X is one rational point). This is exactly the case used by the accepted refutation. For n ≥ 2 the refutation's argument does not apply.
- **Lemma 2.** g_p = Σ_{i<j} (p_i X_j − p_j X_i)^2 vanishes at a nonzero integer vector v exactly when v is proportional to p.
- **Theorem 3.** For n ≥ 1, the formal conclusion for F is equivalent to the existence of a nonempty S ⊆ X(Q) with #{P ∈ S : H(P)^{n+1−d} ≤ B} ~ c·B·(log B)^{ρ−1}.
- **Theorem 4.** If n ≥ 2, d ∈ {n−1, n}, and X contains a line defined over Q, the formal conclusion holds with ρ = 1.
- **Corollary 5.** For X_0^3 + X_1^3 + X_2^3 + X_3^3 the formal conclusion holds with countFn(B) = 2⌊B⌋ + 1, c = 2, ρ = 1, using the points (1, −1, m, −m) of one rational line. Manin's conjecture for this surface, and for every smooth cubic surface over Q, is not known.
- **Corollary 6.** The same holds for X_0^3 + … + X_4^3, a smooth cubic threefold, using its line (s, −s, t, −t, 0).

## Comparison

| item | Left to Solve claim | fidelity | our result | status |
|---|---|---|---|---|
| wp-manin-conjecture | Manin's conjecture refuted (Lean, PR #168860) | **mistranslated**: allows n = 1 (a point); an infinite Gs makes U non-Zariski-open; ρ is free and ρ − 1 truncates in N | refutation is exactly the dimension-0 case (Thm 1); with n ≥ 2 the statement still holds for cubic surfaces and threefolds containing a rational line (Thm 4, Cor 5–6) | written proof, not independently audited |
| Batyrev–Tschinkel counterexample | (not claimed) | not a hypersurface, so the encoding cannot express it | no known counterexample among smooth Fano hypersurfaces | literature |

**Proposed repair:** require n ≥ 2, make Gs a Finset, and fix ρ = 1 when n ≥ 4 (Lefschetz). The repaired statement is open: it contains smooth cubic surfaces and cubic threefolds.

**Status:** written proof, not independently audited. Score 5/10.

## Open questions

1. With Gs infinite but n ≥ 2: does the formal conclusion hold for *every* smooth Fano hypersurface with dense rational points? For d = n, conics cover X, and each rational conic carries about cB points. If one rational conic always exists, the deletion argument would prove the formal statement for all index-one hypersurfaces.
2. With Gs finite and ρ existential: is the statement for smooth cubic surfaces equivalent to the existence of the asymptotic for N_U(B) with some exponent, which is still open?

## Credits

- Statement: @whiteblueman (statements/wp-manin-conjecture.lean). Refutation: @fisherTURBOSACADO, lefttosolve2/open-math-agents PR #168860.
- Earlier attempts recorded on the problem page: @NicholasWierenga, @GodGMN, @janm67, @olefirenque, @coolab342.
- Mathematics: Yu. I. Manin and collaborators (Franke–Manin–Tschinkel), Batyrev–Tschinkel (cubic bundle counterexample), Peyre, Segre–Manin–Kollár (unirationality of cubic surfaces), Slater–Swinnerton-Dyer, Hooley.
