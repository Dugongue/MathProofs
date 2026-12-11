# Invariants of n×n×n tensors exist in coprime degrees

Status: informal, not independently audited. Written proofs; the GIT steps cite classical theorems (Kempf–Ness, Rosenlicht, separation of closed orbits, Skolem–Noether) without re-proving them. **Open Question 1.9 of Chen–Grochow–Qiao–Tang–Zhang (arXiv 2306.03135), whether special-linear 3-tensor isomorphism TI_SL reduces to ordinary tensor isomorphism TI, remains open.** This package settles one of its algebraic side questions.

## The problem

D_n is the set of d ≥ 1 such that SL_n³ has a nonzero polynomial invariant of degree dn on kⁿ ⊗ kⁿ ⊗ kⁿ. Such an invariant f satisfies f(gT) = (det g₁ det g₂ det g₃)^d f(T) for every g ∈ GL_n³. So the ratio f(T′)/f(T) reads the "geometric charge" π(g) = det g₁ det g₂ det g₃ of a transporter, but only up to d-th roots of unity.

Earlier packages in this repository reduced TI_SL ≤ TI on generic (strongly rigid) tensors with gcd(n, q − 1) = 1 to two ingredients:
- an invariant whose weight d is prime to q − 1 (the algebraic part);
- a way to compute or compare its values (the complexity part).

Remark 8 of ChargePseudorandomnessForSpecialLinearTI asked whether gcd D_n = 1 for all n. This was known only computationally, for 3 ≤ n ≤ 9. In odd characteristic, the only known invariants with a nontrivial character (the Chevalley–Warning family f_{p,s}) have even weight, so they never have weight prime to q − 1.

## Results

| Statement | Status |
|---|---|
| **Lemma 1 (scalar symmetry).** If T ≠ 0 has a closed SL_n³-orbit, then π(Stab_{GL³}(T)) = μ_{e_T}, where e_T is the gcd of the weights of invariants that do not vanish at T (prime-to-p part in characteristic p). In particular gcd D_n divides \|π(Stab T)\| | proved |
| **Lemma 1′.** If the generic GL³-stabiliser is the scalar group Z = {(aI, bI, cI) : abc = 1}, then gcd D_n = 1, and on a dense open set the invariants nonvanishing at T have coprime weights | proved, via Rosenlicht |
| Witnesses: the unit tensor gives π(Stab) = {±1}, so gcd D_n \| 2 for all n. The determinant tensor ε (n = 3) gives π(Stab) = 1. For structure tensors of ⊕M_{k_i}, π(Stab) = 1/det Aut, which equals 1 iff no odd block size repeats | proved |
| **Proposition 3.** For n ≥ 6, in any characteristic, the GL³-stabiliser of a generic tensor is exactly Z. The proof is a dimension count, char-free; n = 6 needs a refined count of near-scalar triples | proved |
| **Theorem 1.** gcd D_n = 1 for every n ≥ 3 over ℂ; D_2 = 2ℤ_{>0} | proved (modulo the classical inputs) |
| **Theorem 2.** Primitive integral invariants reduce mod p, so the same holds over every F̄_p. For every q and n ≥ 3 there is an invariant over F_p whose character π^d has gcd(d, q − 1) = 1 | proved |
| **Theorem 3 (visible charge).** For T with closed geometric orbit, invariants determine π(g) modulo π(Stab_{F̄}(T)) ∩ F_q^× and nothing more. The invariant-invisible geometric charge is (π(Stab_{F̄}T) ∩ F_q^×)/π(Aut_{F_q}T) | proved |
| **Theorem 4.** For n ≥ 6, on all but O_n(q^{−1}) of F_q-tensors (constant ineffective): if gcd(n, q − 1) = 1, then TI_SL(T, T′) ⟺ TI(T, T′) ∧ f(T′) = f(T) for one fixed invariant f | proved; complexity of evaluating or comparing f open |
| Corollary 5 (ℂ). Generic TI_SL over ℂ is TI plus equality of two invariants of coprime weights | proved |

## What this does and does not settle

- **Settled:** the algebraic obstruction to the geometric part. For every n ≥ 3 and every finite field there are invariants with character π^d, d prime to q − 1. Remark 8 (gcd D_n = 1 for all n) is closed, without computation. n = 2 is a genuine exception.
- **Not settled:** OQ 1.9. On the generic core with gcd(n, q − 1) = 1, TI_SL ≤ TI is now equivalent (given TI) to one promise problem: decide f(T′) = f(T) for a fixed invariant f, under the promise T′ ∈ GL·T. Oracle-free polynomial-time evaluation of any such f would break the pseudorandom-action assumption (GeometricChargeInvariantsOfThreeTensors, Theorem 7). Whether a TI oracle helps is open. When gcd(n, q − 1) > 1 the Kummer part is untouched.
- The degree d we obtain is not controlled. The Frobenius number of D_n, and hence the least admissible d for a given q, is not bounded here.

## Prior art and credits

The question is from Chen, Grochow, Qiao, Tang and Zhang (OQ 1.9). The framing (charge, geometric/Kummer split, Remark 8) is from the companion packages ChargePseudorandomnessForSpecialLinearTI, RigidChargeSplittingAndKummerConservation and GeometricChargeInvariantsOfThreeTensors, which also contain the computational data for n ≤ 9 that Theorem 1 now explains.

Classical inputs are due to G. Kempf and L. Ness (closed orbits via the moment map), M. Rosenlicht (generic separation by rational invariants), D. Mumford and W. Haboush (separation of closed orbits, geometric reductivity), and Skolem–Noether. The fixed-space dimension count adapts Lemma R of TensorStructureQueriesSeeOnlyDeterminants. For n = 3 the invariant degrees 6, 9, 12 reported by E. B. Vinberg and A. G. Nurmiev are consistent (not re-checked). Bürgisser–Christandl–Ikenmeyer (stretched rectangular Kronecker positivity) and Amanov–Yeliussizov (Latin-cube conditions for rectangular Kronecker positivity, arXiv 2202.11059) study positivity of g((dⁿ), (dⁿ), (dⁿ)) for individual d. As far as we found, the coprimality statement and the identity gcd D_n = \|π(generic stabiliser)\| are not stated there. Tables of generic stabilisers (Elashvili, Popov) were not opened; Proposition 3 is self-contained.

## Open questions

1. A polynomial-time (or TI-oracle) test of f(T′) = f(T) under the orbit promise, for any invariant f of weight prime to q − 1.
2. Bounds on the Frobenius number of D_n, i.e. explicit coprime weights for every n.
3. Proposition 3 for n = 3, 4, 5 (generic stabiliser exactly Z), or explicit closed-orbit witnesses for the n ≡ 3 (mod 4) range without the generic argument.

Proofs: [Proof.md](Proof.md).
