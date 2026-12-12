# Unknown counts for the integers across number fields reduce to one integrality predicate

**Status: written proof, not independently audited. Partial and negative: no absolute count is obtained.**

## Summary

Is there one N such that HTP_N(K) is undecidable for every number field K? We count the unknowns of the (effective) Bhargava–Burungale construction in the abc case. Alpöge et al. (Dec 2026, confirmed) supply abc over every number field, and Bhargava–Burungale (2612.08971) supply the construction.

- **Theorem 1.** For every K the definition uses at most c₀ + c₁(n + binom(2n, n))(u_ψ + 1) + c₂ω(K) unknowns, with absolute c_i. Here n = [M_K:ℚ] ≤ 4d, u_ψ is the size of the Pheidas predicate, and ω(K) is the number of places carrying a valuation-ring condition.
- **Corollary 2.** With a uniform Pheidas predicate, the count is O(binom(8d, 4d) + log|D_K|). The marks, the elliptic module, the multiplier and the class-group data are all bounded. The only K-dependence is the norm polynomial of Lemma A.3 (exponential in d) and the per-place conditions.
- **Corollary 3.** An absolute N follows from a Diophantine superset of O_F with no negative odd valuations and boundedly many unknowns, together with bounded semilocal predicates.

## What changed versus earlier packages

- **HilbertTenthIsUndecidableOverEverySubringOfEveryNumberField** (open: one N for all K): the obstruction is located inside the general construction, at Lemma A.3.
- **TheBhargavaBurungaleConstructionIsUniformlyComputableInTheNumberField**: companion. The same single predicate controls both computability and counts.

## Kills

An absolute N through 2612.08971 as written; merging the predicate memberships; Weierstrass x-coordinates as an integrality predicate; beating Brox's 15d + 39 (this route is exponential).

## Open questions

1. A Diophantine D_F ⊇ O_F with no negative odd valuations and an absolute number of unknowns.
2. Absolute unknown counts for semilocal rings in number fields (Poonen–Park style).
3. Any lower bound on unknown counts for definitions of ℤ across number fields.

## Credits

L. Alpöge et al. (Dec 2026, confirmed); M. Bhargava and A. Burungale (arXiv 2612.08971); J. Denef; R. Rumely; B. Poonen; J. Park; Z.-W. Sun.

Full statements and proofs: [Proof.md](Proof.md).
