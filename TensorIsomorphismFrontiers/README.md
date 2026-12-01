# Tensor isomorphism and orbit-closure frontiers

## Fixed-slice orbit closure intersection

For every fixed \(m\), orbit closure intersection for the action of \(\mathrm{SL}_n(\mathbb C)\times\mathrm{SL}_n(\mathbb C)\times\mathrm{SL}_m(\mathbb C)\) on Gaussian-rational \(n\times n\times m\) inputs is in deterministic polynomial bit time. This covers nonclosed and unstable inputs. Two successive finite truncations of a Laurent polynomial matrix recover the valuation of a determinant invariant. Prescribed blowup sizes and a constructive trace-word separator then let the algorithm refine equations in a fixed number of variables. The degree and coefficient bounds are independent of the sampled number fields. This gives a deterministic algorithm in the fixed-slice setting of the 2026 coRP theorem and answers the fixed-slice part of Question I.13. [Proof](OrbitClosure.md) · [Doğan, Maar, Oliveira and Qiao](https://doi.org/10.4230/LIPIcs.CCC.2026.32) · [Lysikov–Walter, Question I.13](https://arxiv.org/html/2411.04639v2#S1.SS4)

## Real matrix congruence certificates

Every negative real bilinear congruence instance has a real sum-of-squares refutation of degree \(O(n)\) and expanded size \(2^{O(n\log(n+1))}\) in the original comparison variables. The result allows singular and nonsymmetric matrices, including real negative pairs with complex congruences and pairs with identical inertias of their symmetric parts. The method also applies to linked diagrams of linear maps and bilinear forms. This resolves the stated certificate upper bound for the real matrix systems studied in Question 7.3. Ordinary Polynomial Calculus has no refutation on real negative pairs with a complex solution. [Proof](RealCongruence.md) · [Galesi–Grochow–Pitassi–She, Question 7.3](https://arxiv.org/html/2305.19320#S7.SS3)

## Dyadic matrix tuple isometry

For any depth \(e\), exact comparison and witness recovery over \(\mathbb Z/2^e\mathbb Z\) take deterministic polynomial time on two recognizable classes, with the modulus \(2^e\) written in binary. The first has a commutative adjoint algebra. The second has a surjective trace map on the relevant symmetric radical-layer classes. The proof includes pairs that become equal modulo two but have no dyadic isometry, as well as noncommutative examples with trace-one elements. The arbitrary dyadic tuple question remains open here. [Proof](Dyadic.md) · [Grochow–Qiao–Stange–Sun, §1.4 and §5.3](https://arxiv.org/html/2611.00735v1#S5.SS3)

## Uniform finite-field ascent

Ordinary TI over a displayed finite field extension suffices to compare tensors over the base field under monomial actions, uniformly in the characteristic and extension degree. For ordinary comparisons there are two sufficient conditions. One uses the Frobenius cycles on the centroid and a coprimality condition on the rational component groups. The other uses the rank-two slice locus of geometric simplex tensors and also handles even component groups invisible to the centroid. The full field-ascent question for unrestricted ordinary TI remains open. [Proofs](Frobenius.md) · [Grochow–Qiao, Question 10.6](https://arxiv.org/html/1907.00309#S10.SS2)

## Verification

These are written proofs. Lean independently checked the two-column Gram identity for an arbitrary list of integer rows. The included finite controls checked 51 explicit Gram matrices and adjacent truncation ranks for 250 polynomial matrices. The controls exercise individual identities and do not implement the full decision algorithms. [Lean identity](Core.lean) · [Finite controls](check.py)
