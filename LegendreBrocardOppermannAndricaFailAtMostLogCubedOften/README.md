# Legendre, Brocard, Oppermann and Andrica fail at most O(log³ N) times up to N

Status: written proof, not independently audited; uses the 41 statements of Alpöge et al. (Dec 2026) as theorems.

## Summary

With the Riemann hypothesis available as a theorem (Alpöge et al. (Dec 2026), ExtendedRiemannHypothesis, applied to F = ℚ), the four "primes near squares" conjectures on the Wikipedia list of unsolved problems become true for all but a polylogarithmically sparse set of indices. None of them becomes true outright: each needs primes in every interval of length about 2√x, and the Riemann hypothesis only reaches length √x log x.

## Main theorems

Write p_n for the n-th prime and d_n = p_{n+1} − p_n.

**Theorem A (exceptional sets).** There is an absolute constant C such that for all N ≥ 3:

| conjecture | exceptional set counted | bound |
|---|---|---|
| Legendre: a prime in (n², (n+1)²) | n ≤ N failing | ≤ C log³ N |
| Oppermann: primes in both (n² − n, n²) and (n², n² + n) | n ≤ N failing | ≤ C log³ N |
| Brocard: at least 4 primes in (p_n², p_{n+1}²), n ≥ 2 | n with p_n ≤ N failing | ≤ C log³ N |
| Andrica: √p_{n+1} − √p_n < 1 | n with p_n ≤ N failing | ≤ C log³ N |

So each of the four holds for all n outside a set of counting function O(log³ N); in particular each holds for asymptotically 100% of n, with an exceptional set far thinner than any power of N.

**Theorem B (Brocard: explicit large-gap regime).** For every n with p_n ≥ 11 and

  d_n > 0.2123 · log² p_{n+1} + 1.75,

the interval (p_n², p_{n+1}²) contains at least 4 primes. So any failure of Brocard's conjecture beyond p_n = 7 sits at a gap shorter than 0.2123 log² p_{n+1} + 1.75, and there are O(log³ N) of them up to N.

## Table

| entry | status before | ours | basis |
|---|---|---|---|
| Legendre's conjecture (Landau's problems) | open, even under RH | PARTIAL: true outside O(log³ N) exceptions | RH (ExtendedRiemannHypothesis) + Selberg / Saffari–Vaughan mean square |
| Brocard's conjecture | open | PARTIAL: true at every gap d_n > 0.2123 log² p_{n+1} + 1.75 (explicit), and outside O(log³ N) exceptions | RH + Schoenfeld's explicit RH bound + mean square |
| Oppermann's conjecture (not on the list; same method) | open | PARTIAL: O(log³ N) exceptions | same |
| Andrica's conjecture (not on the list; same method) | open | PARTIAL: O(log³ N) exceptions | same |

## What is still missing

Each full conjecture needs, for all large x, primes in every interval of length c√x with c ≤ 2 (equivalently, for Legendre and Andrica, no prime gap d_m ≥ 2√p_m beyond a computed range). The Riemann hypothesis gives only d_m ≤ (22/25)√p_m log p_m (Carneiro–Milinovich–Soundararajan). Removing the factor log p_m is beyond every statement among the 41: they concern zeros of Dedekind and Artin L-functions, and for primes in short intervals of ℚ only the zeros of ζ matter, which RH already places on the line. A stronger input on the vertical distribution of zeros (pair correlation, or a Cramér-type gap bound) would be needed. The "expected number of primes" version (Bazzanella) is not treated here.

## Open questions

1. Can the exceptional-set bound O(log³ N) be lowered to O(log² N), or to O(1), from RH alone?
2. Is there an explicit N₀ with all exceptions below N₀? This is equivalent to a short-gap statement not known to follow from RH.

## Credits

Alpöge et al. (Dec 2026), ExtendedRiemannHypothesis. A. Selberg (1943, mean square of primes in short intervals); B. Saffari and R. C. Vaughan (1977, Ann. Inst. Fourier 27); H. Cramér (1920/1936); L. Schoenfeld (1976, Math. Comp. 30, explicit RH bound for ψ); J. B. Rosser and L. Schoenfeld (1962, Illinois J. Math. 6); E. Carneiro, M. B. Milinovich and K. Soundararajan (2019, Comment. Math. Helv. 94); D. Bazzanella (2000, Arch. Math. 75; 2011, Funct. Approx. 45), for the related "expected number" problem.
