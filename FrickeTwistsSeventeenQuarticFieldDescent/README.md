# Fricke twists of X_0(17): descent over the quartic field, and an elementary proof for D = 53

**Status: written proof, not independently audited.** Informal proofs. Classical inputs quoted: Hilbert reciprocity,
the Minkowski bound, Hensel's lemma, Dirichlet's unit theorem. A C++ program (descent_check.cpp) evaluates the
proved criterion on finitely many twists; those results are labelled as machine evaluations.

Continues the package FrickeTwistsSeventeenHasseFailures, which proved by a descent over Q(√17) that 33 of the
57 locally soluble, pointless twists C_D : D y^2 = F(t), F = t^4 + 2t^3 − 39t^2 − 176t − 212, found by Hexagon
2612.00656 have no rational points, and left 24 (among them every prime discriminant) to that work.

## Results

| # | statement | status |
|---|---|---|
| Lemma 1.1 | The root field L = Q(√17)(γ), γ^2 = 4 − √17, of F has discriminant −1156, class number 1, units mod squares ⟨−1, γ, η⟩ with η ≡ τ̄; explicit primes above 2 | PROVED |
| Thm 3.3 | Full 2-descent criterion over L for d ≡ 5 (mod 8): Legendre conditions at p ∣ d, a sign condition, and a 2-adic invariant I_2(δ) = ∏_{w∣2}(δ, 1+2γ)_w that must equal +1 (Lemma 3.2: every 2-adic point has I_2 = +1); I_2 is computed by reciprocity from Legendre symbols modulo 47 | PROVED |
| Thm 4.1 | C_53 : 53y^2 = F(t) has no rational point (elementary, all symbols listed) | PROVED |
| Prop 6.1 | For prime q ≡ 1 (mod 4) with C_q locally soluble, the descent over Q(√17) never rules out C_q | PROVED |
| Sec. 5 | The criterion proves emptiness for D = 149, 509, 613, 733, 797, 1237, 1381, 1453, 1709, 1733 (D ≡ 5 mod 8) | machine-evaluated instance of Thm 3.3 |
| Sec. 5 | Also D = 281, 593, 1753, 1777 (D ≡ 1 mod 8) | machine evaluation, including the 2-adic local table |
| Sec. 5 | None of the 117 checked soluble twists of 2612.00656 is ruled out; of the 49 locally soluble prime twists q ≡ 5 (mod 8) below 6000, 24 are ruled out | machine check |
| Rem. 7.1 | D = 268, 604, 716, 977, 1016, 1577, 1597, 1852, 1868 survive the full 2-descent; if they are empty (as 2612.00656 states), Sha of the twisted Jacobian contains (Z/4)^2 | CONDITIONAL on 2612.00656 and the machine evaluation |

Together with the earlier package, 48 of the 57 failures of 2612.00656 now have elementary proofs (D = 53 entirely
by hand), including 15 of its 17 prime discriminants.

## Method

F(t) = N_{L/Q}(t − θ) with θ = −ω + 2γ. A rational point gives Λ = x − θz, which is ±δ times a square with δ in an
explicit finite set built from units and generators of primes above d. Local conditions at the primes above d are
Legendre symbols. At 2, the Hilbert symbol against κ = 1 + 2γ is invariant under rational scalars; Hilbert
reciprocity turns it into Legendre symbols at the prime of norm 47 that κ generates, and a direct 2-adic analysis
shows it equals +1 on every 2-adic point when d ≡ 5 (mod 8).

## Open questions

1. Emptiness of the nine surviving twists (needs a 4-descent or the Cassels–Tate pairing on Sha[4]).
2. Infinitely many prime-discriminant Hasse failures. The deciding quantity behaves like a spin of prime ideals
   (Friedlander–Iwaniec–Mazur–Rubin), not a Frobenius condition: q = 149 (empty) and q = 293 (soluble) agree on the
   natural quartic symbols. About half of the locally soluble q ≡ 5 (mod 8) are ruled out in the data.
3. A hand proof of the 2-adic local table for d ≡ 1 (mod 8), and of the identity I_2(Λ) = (−1)^{v_τ(Λ)}(−1, F)_2
   observed on all sampled 2-adic points.

## Credits

- Hexagon 2612.00656, "Exactly 57 Fricke twists of X_0(17) with |D| ≤ 2000 fail the Hasse principle" (AI-produced,
  unrefereed): the equation and the lists used for comparison.
- Cassels, Birch–Swinnerton-Dyer: descent via the étale algebra of a quartic. Friedlander–Iwaniec–Mazur–Rubin,
  "The spin of prime ideals" (2013).
- No priority is claimed beyond the statements given; the literature check was not exhaustive.
