# Local–global failures of universal Diophantine families

**Status: written proof, not independently audited; conditional results depend on statements announced without proof.**

NP = D (Yu, hexagon 2612.00279; second proof, Lean-verified, in [ShortProofNPEqualsD](../ShortProofNPEqualsD/)) holds in a *sound* form: there is one integer polynomial F(x, w_1, …, w_k) such that x lies in a given NP-complete set iff F(x, ·) has a zero in ℤ^k at all, and then it has one of polynomially many bits. Call such an F *universal*. Insolubility in ℤ of a fibre F(x, ·) = 0 is the natural coNP side. The classical certificates of insolubility are local: no real zero, or no zero modulo a prime. We show that **local certificates of polynomial length cannot certify the insolubility of the fibres of any universal polynomial** unless the polynomial hierarchy collapses, so universal families violate the local–global principle infinitely often. With the Extended Riemann Hypothesis announced by L. Alpöge and coauthor (December 2026), primes of polynomial length see every mod-p obstruction, and the statement becomes: infinitely many fibres are soluble over ℝ, modulo every prime, and p-adically at all but a few primes, yet have no integer point.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | For fixed F: real solubility of F(x, ·) is decidable in polynomial time; solubility modulo a prime p given in binary is in BPP (Huang–Wong); solubility modulo every m ≤ ℓ(x)^c (m in unary) is in P | KNOWN / elementary |
| 2 | **Barrier.** Let F be universal (integer solubility NP-hard under many-one reductions). For every polynomial r, unless coNP ⊆ MA (which implies PH = Σ₂^p = Π₂^p), there are infinitely many x such that F(x, ·) has a real zero and a zero modulo every prime p < 2^{r(ℓ(x))}, but no zero in ℤ^k | PROVED (from 1 + Boppana–Håstad–Zachos) |
| 3 | Small moduli: for every c, unless P = NP, infinitely many x have F(x, ·) soluble over ℝ and modulo every m ≤ ℓ(x)^c, but not in ℤ | PROVED |
| 4 | **Short primes see every obstruction (ERH).** For every fixed F there are a constant c and an integer polynomial Δ(x), nonzero at all but finitely many integers, such that for all other x: (a) for primes p > c with p ∤ Δ(x), F(x, ·) has a zero mod p iff it has a zero in ℤ_p; (b) if it has no zero mod some such p, then it has no zero mod some such p ≤ (ℓ(x) + 2)^c | PROVED (sketch of the uniform Frobenian lemma) using announced ExtendedRiemannHypothesis.lean + Lagarias–Odlyzko |
| 5 | **Hasse failures of universal families.** Combining 2 and 4: unless coNP ⊆ MA, every universal F has infinitely many fibres that are soluble over ℝ, modulo every prime, and in ℤ_p for every prime p > c not dividing Δ(x), but have no integer zero | PROVED using announced ExtendedRiemannHypothesis.lean (via 4) |
| 6 | Local–global failures are not by themselves a sign of hardness: already one unknown gives fibres soluble modulo every prime with no integer zero, while one-unknown families are decidable in polynomial time | KNOWN (elementary example) |

## Known versus new

KNOWN: real quantifier elimination; Huang and Wong's randomized polynomial-time decision of solubility modulo a large prime in a fixed number of variables; Lang–Weil; Hensel's lemma; Lagarias–Odlyzko effective Chebotarev under GRH for Dedekind zeta functions; Boppana–Håstad–Zachos (coNP ⊆ AM collapses PH); Babai (MA ⊆ AM); Frobenian structure of the primes at which a variety has points (Serre; Ax). Sound NP = D: Yu.

New here: Results 2–5. A search found no earlier statement that NP-complete Diophantine families must violate the local–global principle, nor the polynomial-length reduction of local obstructions under ERH for one-parameter families.

## Weakest step

Result 4: the uniform Frobenian lemma for a one-parameter family (Proof §3). We give the construction (spreading out a stratification of the generic fibre over ℤ[x][1/Δ], with field of definition of the strata of bounded degree and discriminant dividing a power of Δ(x)) but do not write every step of the spreading-out argument. Results 2 and 3 do not depend on it.

## Open questions

1. Can primes dividing Δ(x) be handled p-adically, giving full Hasse failures (ℤ_p-solubility at every p)? This needs ℤ_p-solubility of fixed polynomials, with p given in binary, decidable in randomized polynomial time.
2. Rational points: is there a universal F over ℚ (NP = D over ℚ is equivalent to a short Diophantine definition of ℤ in ℚ, and Bhargava–Burungale's definition forces long witnesses)? If so, the same barrier forces Brauer–Manin-type failures over ℚ.
3. For curves of genus ≥ 2 (where NP-hardness is open and an ambiguity barrier holds under the announced uniform counts) do insoluble fibres always carry a finite descent obstruction of polynomial size?

## Credits

J. Yu (NP = D, hexagon 2612.00279; soundness over ℤ). [ShortProofNPEqualsD](../ShortProofNPEqualsD/) and [BoundedArithmeticNPEqualsD](../BoundedArithmeticNPEqualsD/). L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz (ExtendedRiemannHypothesis.lean; full proof not yet public). M.-D. Huang and Y.-C. Wong; S. Lang and A. Weil; J. C. Lagarias and A. M. Odlyzko; E. Bach and J. Sorenson; R. Boppana, J. Håstad and S. Zachos; L. Babai; J.-P. Serre; J. Ax; A. Tarski.

Proofs: [Proof.md](Proof.md).
