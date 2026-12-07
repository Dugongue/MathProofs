# Mapping degree sets II: unconditional polynomial images, and squares in residue classes

**Status.** Informal written proofs, checked once by hand, not independently audited. The rigidity hypothesis of the earlier folder **PolynomialMappingDegreeSets** is removed, so its Theorems A and C now rest only on cited classical results (Belolipetsky–Lubotzky, Mostow, Gromov, and Sullivan's realisation theorem, the last cited from memory). The conjecture that every computably enumerable set containing 0 is a mapping degree set remains open.

## Results

D(M,N) is the set of degrees of maps M → N between closed oriented connected manifolds of equal dimension.

| Statement | Status |
|---|---|
| The hypothesis "a closed hyperbolic 3-manifold with b₁ = 2 and no isometries" is unnecessary: b₁ ≥ 2 and a volume bound suffice, and such manifolds exist with arbitrarily large volume by the proof of Belolipetsky–Lubotzky. Hence {0} ∪ ±q(Z) is a degree set of closed oriented 8-manifolds for every one-variable integer polynomial q, unconditionally. | Proved (informal) |
| **Theorem D.** For all m ≥ 1 and a ∈ Z, {0} ∪ {d² : d ≡ a (mod m)} is a degree set of closed oriented 7-manifolds; more generally {0} ∪ {(c₂/n₂)d² : n₂ ∣ c₁d − n₁, n₂ ∣ c₂d}. Sums over a common target are also degree sets. | Proved (informal) |
| For m ≥ 3 and a ≢ 0, ±1 (mod m) the set in Theorem D is not multiplicative, has no infinite arithmetic progression, and is not a value set of a quadratic form, so it lies outside the previously realised classes we know of. | Proved (informal); literature check partial |
| Torus-base designs of odd base rank give only symmetric sets; a four-coordinate design on Y³ × S¹ gives only finite sets. | Proved (informal) |
| **Lemma E.** In {0} ∪ ±Q(Zⁿ) every nonzero element has infinitely many multiples, so {0} ∪ ±{primes} is never a symmetrised polynomial image. Every symmetric c.e. set containing 0 is {0} ∪ ±{y₁ : P(y) = 0}; this, not polynomial images, is what a general construction must produce. | Proved (informal) |
| Correction: {0} ∪ {n²} = D(CP², CP²) and Z≥0 are already known; the earlier remark that {±n²} lies outside all realised classes "because it contains no infinite progression" was not justified. | Correction |
| Asymmetric {0} ∪ q(Z) for general q; progressions containing 0 with finitely many positive terms; general c.e. sets. | Open |

## Method

The target is a torus bundle over P × T^m, with P a closed hyperbolic 3-manifold that has no isometries. Two observations remove the earlier hypothesis. First, when a map has nonzero degree the three cohomology classes it pulls back from the torus are independent, and the mixed Künneth component of the bundle equation then kills every H¹(P) contribution, so no condition on cup products in P is needed. Second, maps that factor through the 3-manifold Y are excluded by Gromov's simplicial-volume inequality once vol(P) exceeds v₃‖Y‖. The required P are the asymmetric hyperbolic manifolds of Belolipetsky–Lubotzky: in their construction the fundamental group maps onto a nonabelian free group, which gives b₁ ≥ 2.

For Theorem D the torus base has rank 2 (even, so no orientation-reversing symmetry). One fibre direction is pinned by a class of P and one is left free. The pinned direction imposes a congruence on the base degree d, and the free direction contributes a second factor d, so the degree is a square.

## What it rests on

* M. Belolipetsky, A. Lubotzky, *Finite groups and hyperbolic manifolds*, Invent. Math. 162 (2005), arXiv:math/0406607. Used: Theorem 3.1 and its proof (case of the trivial group), Proposition 4.1, Remark 5.3, Proposition 2.2. The bound b₁ ≥ 2 is read off from the proof, not from a stated theorem (this is the weakest step).
* Mostow rigidity; Gromov's inequality and the proportionality of simplicial volume and hyperbolic volume; Mal'cev's residual finiteness theorem.
* D. Sullivan, *On the intersection ring of compact three dimensional manifolds*, Topology 14 (1975), cited from memory.
* C. Neofytidis, H. Sun, Y. Tian, S. Wang, Z. Wang, arXiv 2303.11922 (connected-sum lemma; D(CPⁿ,CPⁿ) = {kⁿ}).
* C. Costoya, V. Muñoz, B. Valverde-Morales, A. Viruel, arXiv 2607.27993 (additive monoids, the class C, norm-form self-degree sets, the open case of progressions).
* Davis–Putnam–Robinson–Matiyasevich.

## Credits

The constructions build on the fibre-preserving method for circle and torus bundles of Neofytidis–Sun–Tian–Wang–Wang and on the realisation results of Costoya–Muñoz–Viruel and Costoya–Muñoz–Valverde-Morales–Viruel. The existence of the rigid base manifold is due to Belolipetsky–Lubotzky.

## Open questions

1. Asymmetric {0} ∪ q(Z) for general q. This needs a four-dimensional analogue of Sullivan's theorem, with prescribed cup products H¹ × H¹ → H² and 4-form, or another chiral mechanism.
2. Arithmetic progressions containing 0 with only finitely many positive terms (open in arXiv 2607.27993). Not reached here.
3. Realise {0} ∪ ±{y₁ : P(y) = 0} for every integer polynomial P (Problem B\* of the earlier folder, in normal form).

## Files

- [Proof.md](Proof.md)
