# Selmer's cubic: capitulation in cyclic cubic fields and the third-point cover

**Status: written proof, not independently audited.** Full text: [Proof.md](Proof.md).

Does Selmer's curve 3x³ + 4y³ + 5z³ = 0 have a point over some cyclic cubic field? This package does not decide that question. It recasts the earlier K3 criterion (package *SelmersCubicOverCyclicCubicFields*) in terms of the Jacobian E: X³ + Y³ = 60Z³.

| # | Statement | Status |
|---|---|---|
| 1 | The K3 double plane X is birational over ℚ to (C × C)/⟨τ⟩, τ(P₁, P₂) = (P₂, third point); its 9 fixed points are the flex pairs | PROVED |
| 2 | X → Y = {a + b + c = 0 in E³}/(cyclic shift) is an E[3]-Galois cover of degree 9 defined over ℚ | PROVED |
| 3 | ℚ-points of Y are pairs (K, R ∈ E(K)) with K cyclic cubic and trace R = 0. The fibre of X → Y over such a pair has a ℚ-point iff Selmer's class equals −∂_K(R) | PROVED |
| 4 | Capitulation group ker(H¹(ℚ, E) → H¹(K, E)) ≅ 𝔽₃^{rank E(K)/2} | PROVED |
| 5 | Local conditions: each ramified prime p ≡ 1 mod 3 of good reduction imposes a nontrivial local condition (order ≥ 3). Inert primes of good reduction impose none | PROVED |
| 6 | Capitulated part of Ш(E/ℚ)[3^∞] = annihilator of the corestriction of Ш(E/K) under the Cassels–Tate pairing | CONDITIONAL (Ш(E/K)[3^∞] finite) |
| 7 | No genus-one fibration of X over ℚ arises from pencils through points of C or cusps of the dual sextic. Over ℚ(√−3) the complex-multiplication map gives two conjugate genus-one fibrations | Route notes |
| 8 | Point over a cyclic cubic field | OPEN |

## Open questions

1. A cyclic cubic K and R ∈ E(K) with trace zero and −∂_K(R) = [C].
2. A genus-one fibration on X defined over ℚ, or the Brauer group of X.
3. Degree-9 abelian fields of 3-power degree.

## Credits

E. S. Selmer (the curve); J. W. S. Cassels and J. Tate (the pairing); S. Lang (unramified cohomology of abelian varieties); J. S. Milne (duality). Builds on *SelmersCubicOverCyclicCubicFields* and *GenusOneCurvesAndTheAbelianLocalGlobalPrinciple*.
