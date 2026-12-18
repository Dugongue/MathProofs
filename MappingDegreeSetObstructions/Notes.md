# Notes: mapping degree sets, obstructions and reductions

Status: elementary proofs and analysis, self-checked, not refereed. The main question remains open.

D(M, N) denotes the set of degrees of maps M → N between closed oriented manifolds of the same dimension. Throughout, D(M, M)·D(M, N)·D(N, N) ⊆ D(M, N), by composition.

## 1. Sphere gadgets only produce cones

The construction in [MappingDegreeSets](../HomotopyDominationAndDegreeOne/MappingDegreeSets.md) gives exact degree sets T(G) = { w_1 : w ∈ Z^n, wᵀG_k w = 0 for all k }. These are unions of ideals dZ.

This is forced for every gadget of that kind:
- an attaching map of weight k in the homotopy of a wedge of 2-spheres gives an equation homogeneous of degree k in the sphere degrees;
- cohomology rings are graded, and c ↦ t^{|c|}c is a ring endomorphism of integral cohomology;
- torsion in homotopy adds only congruence conditions, which are preserved by scalings s ≡ 1 mod m.

So the solution sets are cones. Breaking the cone needs a coordinate forced to equal ±1.

A further obstruction: if the source is a cobordism twin of X′ = N ∪ K, the degree of a map to N is the degree of a partial endomorphism of the low-degree structure of N. When N is inflexible in that range, the degree lies in {0, ±1}.

## 2. Lemma P

Call S ⊆ Z *primitive* if no integer a with |a| ≥ 2 satisfies aS ⊆ S.

**Lemma P.** If D(M, N) is infinite and primitive, then D(N, N) ⊆ {0, ±1} and D(M, M) ⊆ {0, ±1}, and N is weakly flexible: some D(·, N) is infinite.

Proof. For a ∈ D(N, N) and s ∈ D(M, N), composing realizes as. So aD(M, N) ⊆ D(M, N), and primitivity forces |a| ≤ 1. The same holds for D(M, M) by precomposition. Weak flexibility is the definition, since D(M, N) itself is infinite. ∎

So the conjecture that every c.e. set containing 0 is a degree set needs inflexible but weakly flexible targets. Such targets exist with nontrivial fundamental group: T³ # T³ is inflexible, yet some source maps to it with infinitely many degrees (Derbez–Sun–Wang, arXiv 1010.1638). Crowley and Löh (arXiv 1103.4139) noted that no simply connected strongly inflexible manifold was known. That is now settled: every simply connected manifold whose minimal model is rationally inflexible is strongly inflexible (SimplyConnectedStronglyInflexibleManifolds). So a simply connected inflexible but weakly flexible target must have a minimal model that is not rationally inflexible.

## 3. Conditional reduction

Suppose there are simply connected closed n-manifolds Y′ and N, and 2-spheres S²_0, S²_1 ⊂ Y′, such that:
0. the minimal model of N is not rationally inflexible (some weight detects its fundamental class). This is necessary: condition 3 makes D(Y′, N) infinite, which is impossible for a rationally inflexible model (SimplyConnectedStronglyInflexibleManifolds);
1. N is inflexible, and its top class is a product of classes of degree at most n − 5;
2. every map Y′ → N of nonzero degree has degree ±1 on S²_0 and degree t on S²_1, and total degree ±t;
3. every pair (±1, t) is realized, and the relevant homotopy of N is detected in degrees at most n − 5.

Then the construction of MappingDegreeSets, with the cells attached along S²_0 ∨ S²_1 ∨ ⋁S², realizes every computably enumerable set S = −S containing 0. The unit turns the homogeneous quadratic system into an arbitrary inhomogeneous one. The existence of such a pair is not shown. By condition 0 the only known candidates for N are the inflexible manifolds of $SC whose model is not rationally inflexible (the 729-dimensional example), and whether those are strongly inflexible is open. The reduction is in any case superseded for symmetric sets: EveryComputablyEnumerableSetContainingZeroIsAMappingDegreeSet realises every c.e. set containing 0 with an aspherical target.

## 4. Lemma AP and the connected-sum route

Connected sums give, in the cases where the inclusions are equalities:
- sums, D(A # B, C) ⊇ D(A, C) + D(B, C);
- intersections, D(#A_i, #B_i) ⊇ ∩ D(A_i, B_i);
- shifts by 1, D(R # R, R) ⊇ 1 + D(R), as used by Derbez–Sun–Wang.

**Lemma AP.** Call A ⊆ Z *AP-rich* if every element of A lies in an infinite arithmetic progression contained in A. Nonzero cones are AP-rich. AP-rich sets are closed under finite unions, finite intersections, translations, and sums with arbitrary sets. The intersection of any set with a finite set is finite.

Proof.
- If s ∈ A_i with s + L_iZ ⊆ A_i for each i, then s + lcm(L_i)Z lies in the intersection.
- If a + LZ ⊆ A, then f + a + LZ ⊆ F + A for every f ∈ F.
- Unions and translations are immediate. ∎

**Consequence.** From finite sets and cones these operations produce only finite or AP-rich sets. So they never produce {0} ∪ {primes} or {0} ∪ {2^k}. A connected-sum identity shifts the degree, but the gadget equations stay homogeneous.

Not every infinite degree set is AP-rich: D(CP², CP²) = {k²}. That set is not primitive, since 4·{k²} ⊆ {k²}.

## 5. Low dimensions

- **Dimension 2.** Every D(M, N) is Z or [−k, k] (Neofytidis–Wang–Wang, Example 1.5). There is no infinite primitive set.
- **Simply connected dimension 4.** By Duan–Wang (arXiv math/0402119, Theorem 3), d ∈ D(M, L) exactly when an integer matrix P satisfies Pᵀ A P = d B for the intersection forms A, B. P = kI shows that L has self-maps of degree k² for all k, so D(M, L) ⊇ k²·D(M, L). There is no primitive set. The same argument excludes any target with self-maps of degree k² for all k, which includes every formal simply connected manifold.
- **Dimension 3.** By Derbez–Sun–Wang, an infinite D(M, N) forces every prime factor of N to have infinite self-degree set. If N is prime it is then flexible, and D(M, N) is not primitive. So N must be a connected sum of at least two flexible primes. Whether some such pair gives a primitive set is open.

  A mechanism, as I read it: for N = T³ # T³ and a map that preserves the free factors with degree d on each torus, the neck sphere must go to the transfer sum Σ_{g ∈ Z³/AZ³} g·s in π₂(N) = Z[π₁]·s from each side. This identity in the group ring forces the two sides to match. Such identities are not homogeneous, and might supply the unit of §1 in higher dimensions. This is untested.

## 6. Explicit non-degree sets

Since degree sets are c.e., any set containing 0 that is not c.e. fails to be one. Example: {0} ∪ (N ∖ H), where H is the halting set.

For self-maps, let S be the set of primes p_n with n ∉ H. The multiplicative set generated by S, together with {0, 1}, is not c.e.: a prime p_n lies in it exactly when n ∉ H. So it is not D(M, M) for any M.

These follow at once from computable enumerability. An explicit *decidable* non-degree set would need §5 to be resolved negatively.
