# CongruentNumbersInsideThreeProductSystems

**Status: written proof, not independently audited.** Informal mathematics; no computation used in proofs.

H_3 asks whether a linear system over Z plus three product constraints l·l′ = l″ has an integer solution. Earlier
packages showed H_3 is decidable iff a residual class R_3 is (pairs of quadrics whose product vector has a free
direction of support 2 or 3), and asked whether a recognised open problem lies inside. This package places the
congruent-number problem, and rank positivity for all elliptic curves over Q with full rational 2-torsion, inside R_3.

## Results

| # | Statement | Status |
|---|---|---|
| Lemma 1.1 | The system (u − v)(u + v) = As, (u − w)(u + w) = Bs, t·t = s, plus any congruence on (u, v, w, t), is a determined exact-rank-2 disjunct with free direction (A, B, 1): an R_3 instance of support 3 | PROVED |
| Lemma 3.1 | For E: y² = x(x − A)(x − B), E(Q)/2E(Q) → ∏_{p ∈ S} E(Q_p)/2E(Q_p) is injective, S = {2} ∪ {p \| AB(A − B)} | PROVED (Kummer map quoted) |
| Lemma 4.1 | The local 2-descent classes on the quadric model are congruence conditions on p-primitive representatives, with computable modulus | PROVED (decidability of Th(Q_p) quoted) |
| **Thm 5.1** | Given A ≠ B nonzero, one computes finitely many R_3 instances such that rank E_{A,B}(Q) > 0 iff one of them is solvable | PROVED |
| Cor 5.2 | n is congruent iff one of an explicit finite list of instances (u − v)(u + v) = ns, (u − w)(u + w) = −ns, t·t = s, (u, v, w, t) ≡ ρ (mod M_n) is solvable | PROVED |
| **Cor 5.3** | If H_3 is decidable, the congruent-number problem and rank positivity for full-2-torsion curves are decidable. No unconditional algorithm for either is known (Tunnell's criterion needs BSD) | PROVED (reduction) |
| Rem 6.2 | Correction: the earlier remark that nonvanishing conditions in homogeneous three-product systems can only be inequations is too strong; congruences at the bad primes remove all torsion points | correction |
| Rem 6.3 | The support-2 stratum (product × Pell included) contains no smooth genus-one cone, so this embedding needs support 3 | PROVED |

## Method

The congruent-number system always has the four "trivial" solutions with t = 0, forced by the three-product shape.
Instead of excluding them by an inequation, use 2-descent: for a curve with full rational 2-torsion the map from
E(Q)/2E(Q) to the product of local groups at the bad primes and 2 is injective, so a point of infinite order (a basis
element of the free part) has local classes different from every torsion point. Local classes are locally constant,
hence congruence conditions on primitive integer representatives; a finite disjunction over the nontorsion tuples of
residue classes gives the reduction.

## Open questions

1. Does a recognised open problem embed into the support-2 stratum of R_3, in particular into the product × Pell
   systems pq = λ(r, t), r² − dt² = λ′(p, q)?
2. Can rank ≥ 2, or existence of rational points on nontrivial 2-coverings (Tate–Shafarevich elements), be placed in
   H_3 or H_4?
3. Sums of three cubes in H_3 or H_4.
4. Decide R_3 (equivalently H_3); by Cor 5.3 this would decide congruent numbers unconditionally.

## Credits

J. H. Silverman and J. W. S. Cassels (Kummer map, 2-coverings); J. Ax, S. Kochen and Yu. Ershov (decidability of the
theory of Q_p); J. B. Tunnell, J. Coates and A. Wiles (status of the congruent-number problem); N. Koblitz
(exposition). The setting, the class R_3 and the congruent-number system are from the repository packages
ProductSystemsExactRankReduction and ThreeProductGenusOneCurves. That decidability of two quadratic equations bears on
genus-one curves is folklore (cf. J. L. Britton 1979); no priority is claimed for the descent ingredients.

Proofs: [Proof.md](Proof.md).
