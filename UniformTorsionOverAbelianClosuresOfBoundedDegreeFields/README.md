# Uniform torsion over the maximal abelian extension of a field of bounded degree

**Status: informal, not independently audited.**

**Label.** Given the announced Alpöge statements (Dec 2026; proofs not public), used jointly: 33 (Serre uniformity, `LargeImageAbove`) and 20 (effective Faltings, `OffCosetsWith`), through the package UniformAdelicGaloisIndexOverFieldsOfBoundedDegree. With 33 alone, all bounds exist but are ineffective. The derivations are proved. Lemma 1 and Proposition 4 are unconditional.

## Question

The announced uniform torsion statement 32 bounds #A(K)_tors over number fields of degree d. Over infinite algebraic extensions it says nothing. Earlier packages found no finiteness over ℚ^{ab}, ℚ^{(d)} or K^{ab} from the 41 statements. For an elliptic curve E without CM over a number field K, E(K^{ab})_tors is finite (Ribet's finiteness over cyclotomic towers and its abelian refinements; cited by name). Is it bounded **uniformly** over all K of degree ≤ d? And how fast must the degree of a torsion point grow with its order, uniformly?

## Results

E non-CM over K, [K:ℚ] ≤ d. I(d) and the commutator bound J(d) := (∏_{ℓ ≤ P(d)} ℓ)^{12}·I_S(d)^{6π(P(d))} come from UniformAdelicGaloisIndexOverFieldsOfBoundedDegree.

| # | Statement | Status |
|---|---|---|
| Thm 1 | **Uniform torsion over K^{ab}.** #E(K^{ab})_tors ≤ (π²/6)·J(d). In particular #E(K·ℚ^{ab})_tors and #E(K(μ_∞))_tors are bounded by the same constant | PROVED given 33 (ineffective), 33 + 20 (computable) |
| Thm 2 | **Quadratic growth of torsion degrees.** For every point x ∈ E(K̄) of exact order N: [K(x):K] ≥ (6/π²)N²/I(d). Also [K(E[N]):K] ≥ |GL₂(ℤ/N)|/I(d) | PROVED given 33 (+20 for the constant) |
| Cor 3 | For non-CM E over degree-≤d fields, the number of K-rational points of order N on E over all extensions of K of degree ≤ D is 0 whenever N² > (π²/6)·D·I(d). Thm 1 also bounds the exponent of E(K^{ab})_tors by √((π²/6)J(d)) | PROVED given 33 (+20) |
| Prop 4 | **Sharpness of the hypotheses (unconditional).** (a) CM curves violate Thm 1: E(K^{ab})_tors is infinite when K contains the CM field. (b) The exponent 2 in Thm 2 is optimal (Serre curves over ℚ), and CM curves have exponent 1. (c) No bound depending only on #E(L)_tors over number fields L, as given by 32, implies Thm 1: K^{ab} is not of bounded degree, and 32's bound grows with the degree | PROVED |
| Lemma 1 | (unconditional) If Γ ⊆ SL₂(Ẑ) is closed of index J, the Γ-fixed subgroup of (ℚ/ℤ)² has order ≤ (π²/6)J | PROVED |

## Why the statements are needed jointly

- Thm 1 needs the index of the image of G_{K^{ab}}, i.e. of the closed commutator subgroup G', in SL₂(Ẑ). Its tail ∏_{ℓ > P(d)} SL₂(ℤ_ℓ) comes from **33** via Goursat. Without 33, infinitely many primes stay uncontrolled. The fixed-prime statement (E(K^{ab})[ℓ^∞] uniformly bounded for each fixed ℓ) is unconditional by the gonality argument, but it does not bound the total.
- The small-prime part needs the uniform S-adic index; **20** makes it computable.
- **32** (uniform torsion over number fields) cannot substitute: a torsion point over K^{ab} lies in an abelian extension of unbounded degree. In fact 32 is a consequence of Thm 2 for non-CM curves, up to constants: N² ≤ (π²/6)·I(d)·[K(x):K].

## Corollaries and comparison

- Over ℚ, Chou classified E(ℚ^{ab})_tors for E/ℚ unconditionally (cited by name). Thm 1 is the uniform version over every field of bounded degree, with K^{ab} in place of ℚ^{ab}.
- Thm 2 is the uniform form of Lombardo's Corollary 1.3 (arXiv 1403.3813, opened), where the constant depends on E. Merel's theorem gives only that torsion orders of degree-D points are bounded; Thm 2 gives the sharp exponent 2 uniformly for non-CM curves.
- This answers, for elliptic curves, part of the cell "infinite algebraic fields" left open by earlier packages of this collection: K^{ab} is an infinite extension over which the conjunction now yields a uniform finiteness statement.

## Open questions

1. CM curves over K(μ_∞): is E(K(μ_∞))_tors uniformly bounded? For CM curves the image of G_{K(μ_∞)} is not of bounded index in SL₂(Ẑ), so a different argument is needed.
2. Abelian varieties of dimension ≥ 2: no large-image statement among the 41, so no analogue.
3. Uniform torsion over ℚ^{(d)}, the compositum of all fields of degree ≤ d: for non-CM E/K the image of G_{ℚ^{(d)}K} is not a commutator subgroup, and we found no bounded-index statement for it.

## Credits

L. Alpöge and coauthor, announced statements (December 2026, statement files only). J.-P. Serre; K. Ribet; Yu. Zarhin; M. Chou; D. Lombardo; L. Merel. Packages of this collection: UniformAdelicGaloisIndexOverFieldsOfBoundedDegree.

Proofs: [Proof.md](Proof.md).
