# Exact counting for a binary quadratic Diophantine equation

Let all unknowns range over `ℕ = {0,1,2,…}`. Given nonnegative integer weights `a₁,…,aₙ` and target `T` in binary, there is a deterministic polynomial-time construction of positive integers `α,β,γ` and a polynomial-time bijection between subsets of the indexed weights of sum `T` and the solutions of

```text
α x² + β y = γ.
```

Both directions of the bijection are computable in polynomial bit time. In particular, exact counting for this form is #P-complete under parsimonious reductions. The decision problem for this very form is the classical theorem of Manders and Adleman. Their proof also uses signed Chinese-remainder coordinates and a bound on the square root. The proof below uses a dominant coordinate to fix the sign and a zero residue at a power of two to preserve each subset exactly. [Manders and Adleman, *NP-Complete Decision Problems for Binary Quadratics*](https://doi.org/10.1016/0022-0000(78)90044-2) · [Technical report with proof](https://www2.eecs.berkeley.edu/Pubs/TechRpts/1976/28865.html)

## Construction

Assume `n ≥ 1`. An empty weight list can be replaced by a singleton of weight `T+1`, which never belongs to a subset of sum `T`. Put `A = Σᵢ aᵢ` and let `Q` be the least power of two greater than `2(max(A,T)+1)`. Choose distinct odd primes `p₀,…,pₙ`, and powers `Pᵢ` of these primes with `P₀ > 32Q` and `Pᵢ > 16nQ` for `i ≥ 1`. Use the least power satisfying each bound and put `K = ∏ᵢ Pᵢ`.

For `i ≥ 1`, choose an integer `tᵢ ∈ [1,2Q]` such that

```text
(K/Pᵢ)tᵢ ≡ aᵢ (mod Q),     pᵢ ∤ tᵢ.
```

The interval contains two representatives of the required class modulo `Q`, and their difference `Q` is a unit modulo `pᵢ`. Take the first suitable representative. Similarly take the first suitable integer `t₀ ∈ [P₀/4,3P₀/8]` such that

```text
(K/P₀)t₀ ≡ A−2T (mod Q),     p₀ ∤ t₀.
```

This interval has length greater than `4Q` and contains two consecutive representatives of the required class. Let `θᵢ = (K/Pᵢ)tᵢ` and `H = Σᵢ θᵢ`. The bounds give

```text
Σ_{i≥1} θᵢ < K/8,    K/4 ≤ θ₀ ≤ 3K/8,    H < K/2.
```

Each `θᵢ` is a unit at `pᵢ` and is zero modulo `Pⱼ` for all `j ≠ i`. Consequently `H` is a unit at every `pᵢ`. The solutions of `x² ≡ H² (mod Pᵢ)` are precisely `x ≡ ±θᵢ (mod Pᵢ)`. Since `pᵢ` is odd and does not divide `H`, at least one of `x-H` and `x+H` is a unit modulo `Pᵢ`, forcing the other factor to vanish modulo `Pᵢ`. The Chinese remainder theorem now identifies all solutions modulo `K` with the independent sign choices. Each has a representative `Σᵢ εᵢθᵢ ∈ [-H,H]` with `εᵢ ∈ {−1,1}`. The interval has length less than `K`, so it has at most one representative of each class. Domination of `θ₀` forces the representative to be positive exactly when `ε₀=1`. Thus the solutions in `[0,H]` correspond to all subsets of the indexed weights, by setting `εᵢ=1` on the subset and `εᵢ=−1` off it for `i≥1`.

For the subset `S`, the corresponding `x` satisfies

```text
x ≡ (A−2T) + Σ_{i≥1} εᵢ aᵢ = 2(Σ_{i∈S} aᵢ−T) (mod Q).
```

The rightmost value has absolute value less than `Q`. Thus `Q | x` holds exactly for the desired subsets. By prime valuation, `Q | x` is equivalent to `x² ≡ 0 (mod Q²)`, including at `x=0`. Since `K` is odd, use the Chinese remainder theorem to form `β=KQ²` and the least nonnegative residue `r` with `r ≡ H² (mod K)` and `r ≡ 0 (mod Q²)`. The subset fibre is bijective with the solutions of `x² ≡ r (mod β)` in `[0,H]`.

Finally set `α = β+1`, and choose `γ` as the least integer at least `αH²` congruent to `r` modulo `β`. We have `γ < α H² + β < α(H+1)²`. Thus any natural solution of the binary quadratic has `0 ≤ x ≤ H` and `x² ≡ r (mod β)`. Conversely each such `x` gives the unique nonnegative quotient `y=(γ−αx²)/β`. The subset is recovered from the residues of `x` modulo `Pᵢ`, which distinguish the two signs because `pᵢ` is odd and `θᵢ` is a unit there.

## Complexity and application to transporter counts

The first `n+1` odd primes lie below a polynomial in `n`, so they can be found by a sieve in polynomial time. Each `Pᵢ` is at most its defining threshold times `pᵢ`. Hence the bit lengths of the prime powers, `K,Q,H`, the CRT operations, and all final coefficients are polynomial in the input length. Given positive `α,β,γ`, every natural solution of the binary quadratic has `x,y ≤ γ`, and its equality can be checked in polynomial time. Using one fixed binary width for each of `x,y` makes the count a #P function.

For the hardness direction, encode a deterministic Boolean verifier by a circuit with one wire per Boolean gate output. The clauses for each gate force exactly one output given its arguments, and imposing acceptance leaves exactly one full satisfying assignment per accepted input witness. Gates with at most two inputs give clauses of size at most three. Reduce this formula to subset sum in base eight. For each Boolean variable choose between two indexed items for its two values, each with digit one at its variable position. At a clause position their digits record the number of literal occurrences that the corresponding value satisfies. Set the target digit to one at each variable position and to four at each clause position. Add two clause-only items of weights one and two in the clause position. At any clause position at most three literal occurrences contribute, even if one takes both items of some variable, and the two extra items contribute at most three. There are no carries. The variable positions force an assignment. If the assignment satisfies a clause in one, two, or three occurrences, the extra items fill the deficit uniquely. If none is satisfied, their sum cannot reach four. This proves that the accepting-witness fibre, the subset fibre, and the binary-quadratic fibre are in explicit bijection.

For example, given two labelled linear diagrams over an explicitly presented finite field, with the same vertex dimensions and one prescribed invertible vertex, encode each candidate matrix entry by its unique binary representative with a range check. The verifier checks the arrow equations and the marked determinant. Its running time and the number of witness bits are polynomial in the explicit instance length. Hence the resulting binary quadratic counts exactly the strict maps that pass these tests. The same argument allows any prescribed subset of invertible vertices or determinants specified at arbitrary vertices. The statement gives a reduction from the finite transporter verifier, with the diagram data used to compute the coefficients.
