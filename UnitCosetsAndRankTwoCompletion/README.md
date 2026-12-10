# Unit cosets and rank-two completion

Status: informal, not independently audited. Proofs in `Proof.md`. External inputs: Bhargava–Burungale (ℤ is Diophantine in ℚ, arXiv 2611.16130); the anchored gadgets of RankTwoCompletionAndTheUnitsOfTheRing (§1, proved over every commutative ring); cited by name only, not opened: Ax–Kochen–Ershov (existential theory of ℤ_p decidable), Roquette (unit groups of finitely generated domains are finitely generated), Lang and Baker–Győry (finiteness and effectivity for two-variable unit equations).

## Why a mathematician outside logic should care

Whether a partially observed table can be completed to rank two depends on the number system. Earlier work showed the dependence comes through the units, but only when units are so plentiful that sums of units are again units. Here the mechanism is pinned down exactly: it is enough that one congruence class 1 + qR consists of units, for an integer q. This settles the 2-adic and other small-prime cases, where a sum of two units is never a unit. It also proves that the method cannot reach any finitely generated ring such as ℤ[1/p], which isolates exactly what the open cases need.

## Main results

COMPL_2(R): does a partial matrix with integer entries have a width-2 completion UWᵀ over R? POLY(R): solvability of integer polynomial systems in R.

**Theorem 2.1 (unit cosets suffice).** Let R be a commutative ring containing an integer q ≥ 2 in its Jacobson radical such that 2q is a nonzerodivisor. Then COMPL_2(R) and POLY(R) are polynomial-time equivalent, with a pinned I_2 and entries in a fixed finite set of integers.

The encoding sends a ∈ R to the unit 1 + 2qa. Addition uses a halving relation x + y = 2z between units. Multiplication uses 1 + (2q)²ab and two halvings. A free non-unit coordinate imposes the congruence x ≡ 1 (mod 2q).

**Corollary 3.2.** For **every** prime p, rank-2 completion over ℤ_(p) is undecidable, while rank 1 is decidable: r*(ℤ_(p)) = 2 for all p, and r*(ℤ_S) = 2 for every semilocal ℤ_S. This closes ℤ_(2), ℤ_(3), ℤ_(5), ℤ_(7), which were open because the earlier argument needed a residue field with at least 8 elements.

**Corollary 3.3.** For every prime p there is one fixed partial matrix over ℤ_(p) whose two varying entries are 1 + 2pe and 1 + 2pn, with a width-2 completion iff n ∈ W_e.

**Corollary 3.4.** COMPL_2(ℤ_p) is decidable, by Ax–Kochen–Ershov. Under the hypothesis of Theorem 2.1 the rank-2 cell is exactly the ring's existential theory.

**Remark 3.5 (structural).** For a finitely generated ℤ-algebra the Jacobson radical equals the nilradical, so the hypothesis never holds. In every proved instance of the unit mechanism the unit group is not finitely generated.

**Proposition 4.1 (barrier).** Over every finitely generated domain R of characteristic 0 contained in a number field (ℤ[1/p], O_K, O_{K,S}), the *label fragment* is decidable. This fragment, LU(R), consists of products of units, integer-coefficient relations αx + βy = γz between units, and congruence guards, and it contains every gadget of every known unit-mechanism proof. So an undecidability proof for ℤ[1/p] or real quadratic O_K must use free coordinates in an essential way.

## Refutes

- **The unit-gate law** (conjecture of the same round: rank-2 decidable iff the unit-gate problem x = 1, xy = z, x + y = z on R^× is decidable). Over ℤ_(2) the unit-gate problem is decidable, because no sum of two units is a unit, yet COMPL_2(ℤ_(2)) is undecidable.
- **"Ample units (sums of units are units) are needed for M3."** False: ℤ_(2) has none.

## Corrected conjecture

**LU law (conjecture).** One-term rank-2 completion over a domain R is decidable iff LU(R) is decidable. It agrees with every settled cell. It predicts ℤ[1/p] and real quadratic O_K **decidable**, which contradicts the Borel criterion and the unit law of the earlier packages.

*Counter-evidence (honest).* A neighbouring fragment behaves the other way. The positive-existential theory of (O_{K,S}, +, |) is undecidable exactly when O_{K,S}^× is infinite (Martínez-Ranero, arXiv 2611.05687, Thm 1.1 and Cor 1.2, as reported in the same round). This covers ℤ[1/p] and real quadratic O_K. The mechanism there is uniform unit-equation bounds together with units ε ≡ 1 (mod a), not gadgets. So Proposition 4.1 bars *gadget* proofs, not unit-based undecidability in general. The divisibility fragment is not rank-2 completion: in completion the readout slot is pinned, and divisibility needs a single-use free factor. Still, the LU law's prediction for ℤ[1/p] has a real counter-analogy and should be treated as weak.

## Phase table update (rank-2 completion)

| ring | units | rank 2 | source |
|---|---|---|---|
| ℤ_(p), p ≥ 11 | not f.g. | undecidable | units package |
| ℤ_(p), p ∈ {2, 3, 5, 7} | not f.g. | **undecidable** | Cor 3.2 |
| semilocal ℤ_S | not f.g. | **undecidable** | Cor 3.2 |
| ℤ_p (p-adic integers) | not f.g. | **decidable** (≡ POLY(ℤ_p)) | Cor 3.4 |
| ℤ[1/p], real quadratic O_K | f.g., infinite | open; label fragment **decidable** | Prop 4.1 |

## Open questions

1. ℤ[1/p]: the remaining tool would be free coordinates, i.e. equations in SL_2(ℤ[1/p]) with centraliser constraints. The Diophantine problem of that group, and even of its Borel subgroup BS(1, p²), is open.
2. Equal characteristic: F_q[t]_(t), F_q[[t]]. Here no nonzero integer lies in the maximal ideal, and t is not available as a constant.
3. The LU law in general.

## Credits

The anchored label gadgets and the field reduction they come from are earlier packages in this collection. Bhargava, Burungale; Ax, Kochen, Ershov; Roquette; Lang; Baker, Győry; Hensel.
