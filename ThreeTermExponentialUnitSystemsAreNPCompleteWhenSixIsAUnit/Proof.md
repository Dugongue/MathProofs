# Proofs

Status: informal, not independently audited. Label: given the announced Alpöge statements (Dec 2026; proofs not public), used: 13 (NP membership for infinite unit groups only). Everything else is unconditional.

## 0. Conventions

These follow ExponentialUnitSystemsAreNPCompleteOverEveryRingOfSIntegers.

- An ELE(O) instance has unknowns ε_1, …, ε_N ranging over O^×, and three kinds of constraint:
  - (M1) ε_iε_j = ε_k;
  - (M2) ε_i = κ, with κ ∈ O^× given;
  - (L) Σ_k c_kε_{i_k} = c_0, with c_k, c_0 ∈ O.
- In (L), repeated unknowns are merged and zero coefficients deleted. The length is the number of nonzero terms, with c_0 counted iff c_0 ≠ 0.
- ELE_{≤m}(O) allows (L) equations of length ≤ m.

## 1. Result 1: the graph criterion

**Lemma 1.1.** Let O be a finitely generated domain of characteristic 0. Then U_O = {u ∈ O^× : 1 − u ∈ O^×} is finite.

*Proof.* O^× is finitely generated (Roquette; or Dirichlet–Chevalley–Hasse when O is a ring of S-integers). The equation x + y = 1 has finitely many solutions in a finitely generated subgroup of the multiplicative group of a field of characteristic 0 (Siegel, Mahler, Lang). ∎

So H_O is a finite graph. It is loopless, since u − u = 0 ∉ O^×, and undirected, since u − v ∈ O^× ⟺ v − u ∈ O^×.

**Theorem 1.2.** If H_O is not bipartite, ELE_{≤3}(O) is NP-hard.

*Proof.* Hell and Nešetřil proved that for every fixed finite loopless non-bipartite graph H, the problem H-COL (given a graph G, is there a homomorphism G → H?) is NP-complete. We reduce H_O-COL to ELE_{≤3}(O). Given G = (V, E), the instance has:

- an unknown ε_v for each v ∈ V, and an auxiliary unknown ε′_v with the equation ε_v + ε′_v = 1 (length 3: two unknowns and the constant 1);
- for each edge uv ∈ E, an auxiliary unknown ε_{uv} with the equation ε_u − ε_v − ε_{uv} = 0 (length 3).

A solution gives ε_v ∈ O^× with 1 − ε_v = ε′_v ∈ O^×, so ε_v ∈ U_O. For each edge, ε_u − ε_v = ε_{uv} ∈ O^×, so ε_uε_v is an edge of H_O. Thus v ↦ ε_v is a homomorphism G → H_O.

Conversely, a homomorphism φ: G → H_O gives the solution ε_v = φ(v), ε′_v = 1 − φ(v), ε_{uv} = φ(u) − φ(v). All of these are units, by the definition of U_O and of the edges.

The instance has size O(|V| + |E|), and only the coefficients ±1 and the constant 1 appear. The reduction does not need to know H_O: it is the same map for every O. Hardness comes from Hell–Nešetřil applied to the fixed graph H_O. ∎

## 2. Result 2: 6 ∈ O^×

If 2, 3 ∈ O^×, then 2, 3, 4 ∈ O^×.

- They lie in U_O: 1 − 2 = −1, 1 − 3 = −2, 1 − 4 = −3 are units.
- They are pairwise adjacent: 3 − 2 = 1, 4 − 3 = 1, 4 − 2 = 2 are units.

So H_O contains a triangle and is not bipartite. Since O is a domain of characteristic 0, 2, 3, 4 are distinct. Apply Theorem 1.2. ∎

## 3. Result 3: ζ₃ ∈ O

**Lemma 3.1.** For a, b, c ∈ μ_3 = {1, ζ, ζ²}: a + b + c = 0 iff {a, b, c} = μ_3.

*Proof.* If {a, b, c} = μ_3 the sum is 1 + ζ + ζ² = 0. If two coincide, say a = b, then c = −2a, which has absolute value 2 in any complex embedding and is not a root of unity. ∎

**Reduction from graph 3-colouring (Karp).** Given G = (V, E):

- Introduce a named unit ε_one = 1 via (M2).
- For each v ∈ V, introduce ε_v and ε_v^{(2)} with ε_vε_v = ε_v^{(2)} and ε_v^{(2)}ε_v = ε_one, via (M1). This forces ε_v³ = 1, i.e. ε_v ∈ μ_3.
- For each edge uv, introduce ε_{uv} with ε_{uv}³ = 1 (same gadget), and the equation ε_u + ε_v + ε_{uv} = 0 (length 3).

By Lemma 3.1, solutions correspond to proper 3-colourings: the colour of v is ε_v, and ε_{uv} is the third colour. Proper colourings extend to solutions. ∎

When O^× is finite, as for ℤ[ζ₃], whose unit group is μ_6, ELE(O) is in NP trivially: guess each unknown among |O^×| values. So it is NP-complete unconditionally.

## 4. Result 4: O^× = {±1}

Write units as (−1)^{x}, x ∈ 𝔽₂.

- (M1) becomes x_i + x_j = x_k and (M2) becomes x_i = const. Both are affine.
- Each (L) equation of length ≤ 3 defines a relation T ⊆ {±1}^k on its k ≤ 3 unknowns. We show every such T is an affine subspace (a coset of a subgroup) of 𝔽₂^k, or empty.

Case k = 1: c_1ε = c_0, or c_1ε = 0 (impossible since c_1 ≠ 0). T has at most 2 elements, and any subset of 𝔽₂ is affine.

Case k = 2:
- *c_1ε_1 + c_2ε_2 = c_0 with c_0 ≠ 0* (length 3). If |T| ≥ 3, T contains two points differing in one coordinate, say (a, 1) and (a, −1). Then 2c_2 = 0, so c_2 = 0, which was deleted. So |T| ≤ 2. Every subset of 𝔽₂² of size ≤ 2 is a coset: {p, q} = p + {0, q − p}.
- *c_1ε_1 + c_2ε_2 = 0* (length 2). T = {(a, b) : a/b = −c_2/c_1}. If −c_2/c_1 = ±1 this is the coset x_1 + x_2 = const; otherwise T is empty.

Case k = 3: *c_1ε_1 + c_2ε_2 + c_3ε_3 = 0* with all c_i ≠ 0 (length 3). T is closed under global negation. Modulo ±, {±1}³ has four classes, represented by (1,1,1), (1,1,−1), (1,−1,1), (−1,1,1). Any three of these vectors are linearly independent over ℚ:
- the determinant of (1,1,1), (1,1,−1), (1,−1,1) is −4, and by permuting coordinates the same holds for the other two triples containing (1,1,1);
- the determinant of (1,1,−1), (1,−1,1), (−1,1,1) is −4.

So c ≠ 0 can annihilate at most two classes, and |T| ∈ {0, 2, 4}.
- If |T| = 2, then T = {a, −a} = a·{1, −1}, a coset of the subgroup generated by (−1,−1,−1).
- If |T| = 4, then T = {±a, ±b} = a·{1, −1, a^{−1}b, −a^{−1}b}, a coset of a subgroup of order 4.

In additive notation these are affine subspaces of 𝔽₂³.

**Algorithm.** For each (L) equation, compute T by testing the ≤ 8 sign patterns exactly in O, and write T as a system of 𝔽₂-linear equations. Add the (M) constraints and solve by Gaussian elimination. This runs in polynomial time. ∎

Contrast: over ℤ the length-4 equation ε_x + ε_y + ε_z = −1 defines "exactly one of three is −1". That relation is not affine, which is why length 4 is NP-hard (the earlier package).

## 5. Result 5: length ≤ 2

Fix a ring of S-integers O with O^× = μ_w × ⟨η_1, …, η_ρ⟩. Exponent vectors of given units are computable in polynomial time for fixed O (Lemma 0.1 of the earlier package: valuations at the fixed primes of S, plus logarithms against the fixed units).

Equations of length ≤ 2 are:
- c_1ε = c_0, which means ε = c_0/c_1. Reject if c_0/c_1 ∉ O^×; otherwise compute its exponent vector.
- c_1ε_1 + c_2ε_2 = 0, which means ε_1 = (−c_2/c_1)ε_2. Reject if −c_2/c_1 ∉ O^×.

(M1) and (M2) are linear in exponent vectors. The whole system is linear over ℤ^ρ and ℤ/w separately, and is solved by Hermite and Smith normal forms (Kannan–Bachem). ∎

## 6. Result 6

NP membership is Theorem 1 of the earlier package (given 13). It is trivial when O^× is finite. Hardness at length 3 is Results 2 and 3. Hardness at length m ≥ 3 follows, since a length-3 instance is also a length-≤ m instance. ∎

## 7. The open column: computations

- ℤ[1/2]: units ±2^k.
  - 1 − u is a unit only for u ∈ {2, −1, ½}, since 2^k − 1 and 2^k + 1 are powers of 2 only for k ∈ {0, 1}.
  - Edges would need 2 − (−1) = 3, 2 − ½ = 3/2 or −1 − ½ = −3/2 to be units. None is, so H has no edges.
- ℤ[1/p], p odd: 1 ∓ p^k is never ± a power of p, and 1 − (−1) = 2 is not a unit. So U = ∅.
- ℤ[φ], φ = (1+√5)/2:
  - U = {φ, φ², φ^{−1}, φ^{−2}, −φ, −φ^{−1}}. These come from the solutions (φ, −φ^{−1}), (φ², −φ), (φ^{−1}, φ^{−2}) of x + y = 1 and their swaps; completeness of this list is due to Nagell (cited by name).
  - The unit differences are φ² − φ = 1, φ − φ^{−1} = 1, φ^{−1} − φ^{−2} = φ^{−3}, φ^{−2} − (−φ^{−1}) = 1, −φ^{−1} − (−φ) = 1 and φ² − (−φ) = φ³. The other nine differences are 2, √5, 2φ, 2φ^{−1}, 2φ − 1 = √5 and so on, none of them units.
  - So H is the hexagon φ² – φ – φ^{−1} – φ^{−2} – (−φ^{−1}) – (−φ) – φ², which is bipartite.
