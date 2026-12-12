# Infinitely many non-Wieferich primes in every base, with an explicit threshold; Mersenne and Fermat numbers are squarefree up to a factor N^o(1)

**Status: written proof, not independently audited; uses the 41 statements of Alpöge et al. (Dec 2026) as theorems.**

## Summary

A prime p is Wieferich to base a if a^(p−1) ≡ 1 (mod p²). Wikipedia's list of unsolved problems asks whether there are infinitely many Wieferich primes. In the same family of questions it lists two more: are there Wieferich primes to base 47, and is there a composite c with 2^(c−1) ≡ 1 (mod c²)? It also asks whether all Mersenne numbers of prime index, all Fermat numbers and all Euclid numbers are squarefree. The source states that infinitely many non-Wieferich primes, even to base 2, are known only under abc (Silverman 1988).

This package proves Silverman's theorem in explicit form from the abc inequality of Alpöge et al. (Dec 2026). The proof is carried out at the level of individual multiplicative orders, so it locates the non-Wieferich primes as well as counting them. It also proves that the powerful part of 2^n − 1 and of 2^(2^m) + 1 is at most N^(2/(k+1)) up to a constant K_k², for every k, and shows why the same argument gives nothing for Euclid numbers.

Notation: K_k = tower(3, 12k + 90), M = log₂ K_15 = 2^(2^270), and log is the natural logarithm.

## Main theorems

**Theorem 1 (primitive non-Wieferich primes).** Let a ≥ 2 be an integer and N(a) = max(400, ⌈48 M / log a⌉). For every n ≥ N(a) with φ(n) ≥ n/4 there is a prime p with ord_p(a) = n (so p ≡ 1 mod n) and a^(p−1) ≢ 1 (mod p²). In particular this holds for every prime n ≥ N(a).

**Theorem 2 (explicit count).** For every integer a ≥ 2 and every x ≥ a^(4N(a)),

  #{p ≤ x : a^(p−1) ≢ 1 (mod p²)} ≥ ⌊log x / log a⌋ / 4.

**Theorem 3 (almost squarefree).** Write V(N) for the powerful part of N, that is, the product of p^e over p^e ∥ N with e ≥ 2. For every k ≥ 0:

- for every n ≥ 1, V(2^n − 1) ≤ 4 K_k² · 2^(2n/(k+1));
- for every m ≥ 0, V(F_m) ≤ 4 K_k² · F_m^(2/(k+1)), where F_m = 2^(2^m) + 1.

Hence log(squarefree part)/log N → 1 along both sequences. A prime q with q² dividing 2^n − 1 for prime n, or dividing F_m, is a base-2 Wieferich prime with ord_q(2) = n (respectively 2^(m+1)).

**Proposition 4 (composite c, unconditional).** Suppose c > 1 is composite and 2^(c−1) ≡ 1 (mod c²). Then every prime factor of c is a base-2 Wieferich prime. Using only 1093 and 3511, no such c exists. Any such c therefore has a prime factor above the range of the published Wieferich searches.

## Table

| Entry | Status before | Ours | Basis |
|---|---|---|---|
| infinitely many non-Wieferich primes, every base | known only under abc (Silverman 1988; ≫ log x) | **PROVED**, explicit: ≥ ⌊log_a x⌋/4 for x ≥ a^(4N(a)) | Thm 2; AbcInequalityRationals |
| non-Wieferich p ≡ 1 mod n | under abc (Graves–Murty; Chen–Ding; Ding) | **PROVED** for every n ≥ N(a) with φ(n) ≥ n/4, with ord_p(a) = n exactly | Thm 1 |
| infinitely many Wieferich primes | open | not moved: abc bounds powerful parts from above and cannot force a square factor | §5 |
| Wieferich primes in base 47 | open | not moved (same reason) | §5 |
| composite c, 2^(c−1) ≡ 1 mod c² | open | REDUCTION: c is a product of base-2 Wieferich primes; none can be built from 1093, 3511 | Prop 4 |
| Mersenne numbers (prime index) squarefree | open | PARTIAL: squarefree part ≥ M_ℓ^(1 − 2/(k+1)) / (8K_k²) | Thm 3 |
| Fermat numbers squarefree | open | PARTIAL: squarefree part ≥ F_m^(1 − 2/(k+1)) / (4K_k²) | Thm 3 |
| Euclid numbers squarefree | open | NO-GO for this method: the radical of p# is about the size of the number | §4 |

## Open questions

- An explicit ≫ log x count over all n, rather than over a set of n of density at least 0.51, with a threshold as small as Ding's method allows.
- A squarefreeness statement for infinitely many M_ℓ or F_m. Theorem 3 bounds the square part by N^ε; it does not exclude a single large Wieferich factor.
- Any input that produces Wieferich primes. None of the 41 statements is a lower bound for powerful parts.

## Credits

L. Alpöge et al., 41 statements (Dec 2026): AbcInequalityRationals. J. H. Silverman, J. Number Theory 30 (1988); H. Graves and M. R. Murty, J. Number Theory 133 (2013); Y.-G. Chen and Y. Ding, Proc. AMS 145 (2017); Y. Ding, C. R. Math. Acad. Sci. Paris 357 (2019); H. Graves and B. Weiss, arXiv 2503.19144 (number fields). A. Wieferich; W. Meissner (1093); N. G. W. H. Beeger (3511); F. G. Dorais and D. Klyve (search to 6.7·10^15); G. D. Birkhoff and H. S. Vandiver, and K. Zsigmondy (primitive divisors of cyclotomic values).

Proofs: [Proof.md](Proof.md).
