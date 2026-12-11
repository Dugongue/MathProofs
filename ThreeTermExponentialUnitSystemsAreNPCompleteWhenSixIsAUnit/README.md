# Three-term exponential unit systems are NP-complete when 6 is a unit or ζ₃ ∈ O, and in P when O^× = {±1}

**Status: informal, not independently audited.** Full proofs in [Proof.md](Proof.md).

**Label.** Given the announced Alpöge statements (Dec 2026; proofs not public), used: 13 (EffectiveSubspace), and only for NP membership when O^× is infinite. Every hardness and every polynomial-time result here is unconditional.

## Question

ExponentialUnitSystemsAreNPCompleteOverEveryRingOfSIntegers set up the following. ELE(O) is the class of systems of multiplicative constraints ε_iε_j = ε_k, ε_i = κ, and linear equations Σc_kε_{i_k} = c_0, in unknowns ranging over the unit group O^×. Length counts nonzero terms, and the constant counts only if c_0 ≠ 0. That package proved:

- given 13, ELE_{≤m}(O) ∈ NP for every ring of S-integers O;
- ELE_{≤4}(O) is NP-hard over every characteristic-0 domain.

Its open question 1 asked: **is ELE_{≤3}(O) in P?** Its hardness gadget needs four terms.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | **Graph criterion.** Let O be a finitely generated domain of characteristic 0. Let H_O be the finite graph whose vertices are the exceptional units U_O = {u ∈ O^× : 1 − u ∈ O^×} and whose edges join u, v when u − v ∈ O^×. If H_O is not bipartite, then ELE_{≤3}(O) is NP-hard | proved, unconditional (Hell–Nešetřil) |
| 2 | **6 ∈ O^× ⇒ NP-hard.** {2, 3, 4} is a triangle in H_O. This covers ℤ[1/6], every ring of S-integers with 2, 3 ∈ S, and every O ⊇ ℤ[1/6] | proved, unconditional |
| 3 | **ζ₃ ∈ O ⇒ NP-hard.** Three cube roots of unity sum to zero iff they are pairwise distinct, which encodes graph 3-colouring with three-term equations ε_u + ε_v + ε_e = 0. This covers ℤ[ζ₃], whose unit group is finite, so there the problem is NP-complete unconditionally | proved, unconditional |
| 4 | **O^× = {±1} ⇒ P.** Every relation definable by one equation of length ≤ 3 is an affine subspace of 𝔽₂^k. So ELE_{≤3}(O) reduces to Gaussian elimination over 𝔽₂. This covers ℤ, ℤ[√−2], and every order with unit group ±1. In particular ELE_{≤3}(ℤ) ∈ P while ELE_{≤4}(ℤ) is NP-complete | proved, unconditional |
| 5 | **Length ≤ 2 ⇒ P** for every fixed ring of S-integers: all constraints are group-linear in O^× ≅ ℤ/w × ℤ^ρ | proved, unconditional |
| 6 | **Hence, given 13:** for every ring of S-integers O with 6 ∈ O^× or ζ₃ ∈ O, ELE_{≤m}(O) is NP-complete for every m ≥ 3 | proved from 13 + 2, 3 |

## The length threshold after this package

| length | O^× = {±1} (e.g. ℤ) | 6 ∈ O^× or ζ₃ ∈ O | other rings (ℤ[1/2], ℤ[1/p], ℤ[(1+√5)/2], …) |
|---|---|---|---|
| ≤ 2 | P | P | P |
| 3 | **P** | **NP-complete** (13 for membership if O^× infinite) | open |
| ≥ 4 | NP-complete | NP-complete (13) | NP-complete (13) |

So the round-1 open question has a ring-dependent answer, not a uniform one.

## Remarks on the open column

- For ℤ[1/2], U = {2, −1, ½} and H has no edges.
- For ℤ[1/p] with p odd, U = ∅.
- For ℤ[(1+√5)/2], U has the six exceptional units φ, φ², φ^{−1}, φ^{−2}, −φ, −φ^{−1}, and H is a hexagon, which is bipartite.

So Result 1 says nothing for these rings. Other three-term gadgets exist: "c − u ∈ O^×", edges "u − v ∈ c′O^×". They give further finite graphs and relations. Whether any pp-definable combination is NP-hard there is a finite-template CSP question for each ring, decidable in principle by the Bulatov–Zhuk dichotomy once the finite relations are listed. Listing them needs effective unit equations (Baker suffices for two unknowns).

## Prior art

ELE, its embedding in rank-two completion, and the four-term NP-hardness come from ExponentialUnitSystemsAreNPCompleteOverEveryRingOfSIntegers and the 12-10 packages ExponentialUnitEquationsInsideRankTwoCompletion and UnitEquationsAndTheSkolemProblem. The H-colouring dichotomy is Hell–Nešetřil (1990). Graph 3-colouring is NP-complete (Karp). Exceptional units are Nagell's. New here: Results 1–6 and the threshold table.

## Open questions

1. ELE_{≤3}(ℤ[1/2]) and ELE_{≤3}(ℤ[(1+√5)/2]): in P or NP-complete?
2. Is there a clean ring-theoretic criterion, for example "O^× contains a unit triangle or a primitive cube root of unity", that is equivalent to NP-hardness at length 3, assuming P ≠ NP?
3. Rank-two completion COMPL₂(O) contains ELE. Does the length-3 hardness transfer to a smaller completion gadget?

## Credits

L. Alpöge and coauthor, announced statements (EffectiveSubspace.lean), December 2026. P. Hell and J. Nešetřil (H-colouring dichotomy). R. M. Karp (3-colouring). A. Bulatov and D. Zhuk (CSP dichotomy). S. Lang, K. Mahler and C. L. Siegel (finiteness of unit equations). T. Nagell (exceptional units). R. Kannan and A. Bachem (Hermite normal form). All cited by name. Earlier packages: ExponentialUnitSystemsAreNPCompleteOverEveryRingOfSIntegers, ExponentialUnitEquationsInsideRankTwoCompletion, UnitEquationsAndTheSkolemProblem.
