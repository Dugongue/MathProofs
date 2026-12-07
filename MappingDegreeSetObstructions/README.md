# Which sets of integers are mapping degree sets? Obstructions and reductions

> **Status.** Short written proofs, self-checked, not independently checked, not refereed.
> **New:** an infinite primitive mapping degree set, D(M, N) = {0} ∪ {u³ + 2v³ : gcd(u, v) = 1}, for closed oriented 4-manifolds ([PrimitiveDegreeSet.md](PrimitiveDegreeSet.md)). The c.e. conjecture itself remains open.

For closed oriented n-manifolds M and N, D(M, N) is the set of degrees of maps M → N.

## Background

- Every D(M, N) is computably enumerable (Löh–Uschold, Prop. A.1).
- Every finite set containing 0 is D(M, N) for simply connected M and N (Costoya–Muñoz–Viruel, [arXiv 2301.13719](https://arxiv.org/abs/2301.13719)).
- Infinite arithmetic and geometric progressions, and explicit non-realizable sets, are open questions in [arXiv 2109.13790](https://arxiv.org/abs/2109.13790) and [arXiv 2303.11922](https://arxiv.org/abs/2303.11922).

The natural conjecture is that the mapping degree sets are exactly the computably enumerable sets containing 0.

## Results

| | Statement | Status |
|---|---|---|
| 1 | **Cones.** The degree sets onto S² × S^p × S^q from the family in [MappingDegreeSets](../HomotopyDominationAndDegreeOne/MappingDegreeSets.md) are unions of ideals dZ. This is forced for every gadget built from spheres and Whitehead products, because all constraints are weight-homogeneous. | proved |
| 2 | **Lemma P.** Call S *primitive* if no integer a with \|a\| ≥ 2 satisfies aS ⊆ S. If D(M, N) is infinite and primitive, then M and N are inflexible, and N is weakly flexible (some D(·, N) is infinite). | proved, elementary |
| 3 | **Lemma AP.** Sets built from finite sets and cones by sums, intersections and translations, the operations available through connected sums, are finite or *AP-rich*: every element lies in an infinite arithmetic progression inside the set. So {0} ∪ {primes} and {0} ∪ {2^k} cannot arise this way. | proved, elementary |
| 4 | **No primitive sets in low dimensions.** None in dimension 2. None for simply connected 4-manifolds, since by Duan–Wang every such target has self-maps of degree k² for all k. In dimension 3 the target must be a connected sum of at least two flexible prime manifolds. | proved (dims 2, 4); narrowing (dim 3) |
| 5 | **Conditional reduction.** A fixed inflexible pair with a "unit" 2-sphere would realize every symmetric computably enumerable set containing 0. | conditional; the pair is not constructed |
| 6 | **Transfer rigidity.** For aspherical targets in dimension n ≥ 3, a nonzero-degree map pulls a ball back to a single ball exactly when it is π₁-surjective. The degrees of split maps X_A # X_B → A # B are exactly D_surj(X_A, A) ∩ D_surj(X_B, B), sandwiched inside D(X_A, A) + D(X_B, A). This recovers the rigidity of T³ # T³, and gives the first mechanism with no built-in multiplicative closure. Onto tori, D_surj is the value set of the cup form on saturated tuples. | proved (split maps); non-split maps open |
| 7 | **Correction.** AP-rich sets can be primitive, so Lemma AP does not settle the primitive question. | correction |
| 8 | **Torus value sets die.** D_surj(X, Tⁿ) is finite or a union of ideals, so split degree sets onto Tⁿ # Tⁿ are never primitive. Spare free π₁ in the source (S¹ × S^{n−1} summands) makes D_surj = D. A single Heisenberg (Nil) slice is a binary quadratic value set, closed under p² by composition. | proved |
| 9 | **Lemma TM.** By Thue–Mahler, the values on primitive vectors of finitely many binary forms of degree ≥ 3 with three distinct linear factors form an infinite primitive set, and so does every subset that is not finite. Such forms can only come from targets of nilpotency class ≥ 3, so dimension ≥ 4; row 10 realizes one. | proved (number theory) |
| 10 | **An infinite primitive degree set.** M = X # X′ and N = A # T⁴. Here A is the filiform nilmanifold (mapping torus of the unipotent Jordan block on T³). X has π₁ = Z ⋉ (Z³ ⊕ Z³) and fundamental class ι₂[A] + 2ι₃[A]. X′ has π₁ = Z⁵. The π₁-surjective degrees X → A are exactly u³ + 2v³ with gcd(u, v) = 1. A Kurosh, Bass–Serre and Euler-characteristic argument shows that every nonzero-degree map onto A # T⁴ is π₁-surjective on each side, so D(M, N) is exactly this set. It is primitive by Mahler's theorem. | proved |
| 11 | **Toward universality.** k-fold connected sums give intersections ⋂ D_surj(X_i, A_i). Free nilpotent pieces realize the values of Σ c_ι det(MN_ι)^e, forms in Plücker coordinates on primitive Grassmannian points. Example: D(M, N) = {0, 1, 2, …} in dimension 10 (via Hilbert–Waring), a one-sided degree set. The obstruction to Diophantine universality is homogeneity: graded targets make every homomorphism variety a cone. | proved (intersections, forms); universality open |

## The question this isolates

**Does any infinite primitive mapping degree set exist?** Yes (row 10).
- So the planned refutation of the conjecture through {0} ∪ {primes} is closed.
- The new mechanism: the degree set of a connected sum is an intersection of value sets of integer polynomials. Each value set is evaluated on the integer points of a homomorphism variety, subject to a coprimality condition.
- If such varieties are Diophantine-universal, MRDP would give the whole conjecture. That step is open.

Infinite non-primitive sets that are not AP-rich do occur: D(CP², CP²) is the set of squares.

## Files

- [Notes.md](Notes.md): statements, proofs and the analysis of each route.
- [TransferRigidity.md](TransferRigidity.md): single-ball lemma, sandwich, split maps, torus value sets, open steps.
- [ValueSets.md](ValueSets.md): torus dichotomy, stabilization, Nil slices, the Thue–Mahler primitivity lemma, and where cubic degree forms can come from.
- [PrimitiveDegreeSet.md](PrimitiveDegreeSet.md): construction and proof of the infinite primitive degree set, and the no-non-split-maps proposition.
- [Universality.md](Universality.md): k-fold intersections, free nilpotent value sets, the homogeneity obstruction, and leads.

## References

- C. Costoya, V. Muñoz, A. Viruel, *Finite sets containing zero are mapping degree sets*, [arXiv 2301.13719](https://arxiv.org/abs/2301.13719).
- C. Neofytidis, S. Wang, Z. Wang, *Realising sets of integers as mapping degree sets*, [arXiv 2109.13790](https://arxiv.org/abs/2109.13790).
- *On the realisation problem for mapping degree sets*, [arXiv 2303.11922](https://arxiv.org/abs/2303.11922).
- P. Derbez, H. Sun, S. Wang, *Finiteness of mapping degree sets for 3-manifolds*, [arXiv 1010.1638](https://arxiv.org/abs/1010.1638).
- D. Crowley, C. Löh, *Functorial semi-norms on singular homology and (in)flexible manifolds*, [arXiv 1103.4139](https://arxiv.org/abs/1103.4139).
- H. Duan, S. Wang, *Non-zero degree maps between 2n-manifolds*, [arXiv math/0402119](https://arxiv.org/abs/math/0402119).
