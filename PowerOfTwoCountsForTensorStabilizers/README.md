# Power-of-two counts for tensor stabilizers

Research proofs for independent review. For a decision problem in $\mathsf{EP}$, one polynomial-time verifier has zero accepting words on negatives and a power of two on positives. The verifier need not count the original isomorphisms. In [the unrestricted positive construction](../PowerCountsAndWitnessSeparation/structure.md) an extra known multiplier occurs. These notes remove it under several different hypotheses. They do not prove the unrestricted assertion.

## Main structural result

Consider dense systems of tensors over an explicitly presented finite field of characteristic $p$, with repeated spaces, duals and determinant-product constraints allowed. Use the [signed tensor model](https://hexagonmath.org/pdf/2612.09926v1). Write $H$ for the source stabilizer with the homogeneous constraints. In particular use the special-linear stabilizer for a special-linear comparison. The group is hidden and no order, generators or composition series are given.

**Sufficient condition.** Both ordinary and special-linear tensor comparison admit EP acceptance if no nonabelian composition factor of $H$ is of Lie type in characteristic $p$. In particular **every solvable stabilizer is covered**. Alternating groups of unbounded degree and Lie type in other characteristics are allowed. The actual theorem is stronger and includes many groups in the field characteristic.

Put $G=H/O_p(H)$, let $F$ be its Fitting subgroup and take the simple direct factors of
$$
                    \operatorname{soc}\big(C_G(F)/Z(F)\big).
$$
Only these factors need be considered. Each may independently have polynomial permutation degree, have one of the indicated large natural linear or symplectic realizations, or have the faithful special linear projection in [Theorem 2](matrix.md). All these cases give a **unique optimal witness** recording the full source stabilizer order. The proofs impose no bound on the number of Sylow subgroups. All polynomial promises use a fixed bound for the family and need hold only on positive inputs.

| Proof | Main step |
|---|---|
| [Fitting subgroup](counting.md) | Use a characteristic class-two subgroup at each small cross-characteristic prime. The action of the nilpotent subgroup itself on the labels is retained. The quotient by its permutation image is essential. |
| [Generalized Fitting subgroup](algebra.md) | Treat commuting quasisimple components with possible common center. Normalize the induced conjugation maps before quotienting the remaining nilpotent action. |
| [Small conjugacy classes and special linear sections](matrix.md) | Replace whole simple quotients by their short conjugacy classes and commutator matrices. Use cross-characteristic degree bounds. A separate certificate uses the projection to one matrix factor of a semisimple quotient. |
| [Local arithmetic and flag orbits](circuits.md) | Remove the size restriction on the Sylow subgroups at two and at $p$ simultaneously. Reconstruct the needed integer from odd-prime tests. |
| [Adaptive marking chains](structure.md) | Recover orbit indices by exact signed tests for a polynomial number of occupied labels. The possible label universe and each part can be exponentially large. |

The first three proofs extend [the permutation and nilpotent criteria](../PowerOfTwoCountsForTensorStabilizers/counting.md). The fourth and fifth give independent ways to remove the scale. For example over $\mathbb F_3$ it suffices in the fourth proof that each Sylow subgroup at primes at least five have polynomial order. There is also an extension to certain larger abelian Sylow subgroups. This criterion is unrelated to a bound on the total number of divisors of the group order.

## Combining the routes

The structural results can serve as the terminal step of any marking chain in the fifth proof, provided that the marked self-comparison has the indicated stabilizer, or a known order correction, and still uses the permitted diagram model. Indeed at a valid terminal node run the optimal verifier on self-comparison. If $u_i$ is its count at score $i$ and $v_i$ counts the words there having a requested bit of the certified order, the gap
$$
                      \sum_i v_i \prod_{j>i}(1-u_j)
$$
is that bit. The highest occupied row has exactly one word, all earlier contributions are killed and all later rows are empty. Thus the terminal group order is available in the exact signed sense required by the adaptive proof. This can be applied even when unmarked large factors fail the structural hypotheses.

The [costed reduction framework](../UniversalEngineReductions/README.md) distinguishes the decision problem from the multiplicity of the original witnesses. In particular any deterministic polynomial-time many-one reduction to the covered families transports EP acceptance by using the output verifier. If, on positives, the target homogeneous stabilizer is an extension of the intended source automorphism group by a solvable kernel, then the sufficient composition-factor condition above passes from source to target by joining composition series. This remains true when the number of lifts has large odd divisors. Merely knowing the number of lifts would not prove the composition-factor assertion.

For example, consider vector spaces $V,W$ over a prime field of odd order and a surjective alternating bilinear map $\beta:V\times V\to W$ with zero common radical. On $V\oplus W$ use the product
$$
              (v,w)(x,y)=(v+x,w+y+\tfrac12\beta(v,x)).
$$
Bilinearity gives associativity, the commutator is $\beta$, and both center and derived subgroup are $W$. Every abstract isomorphism induces linear maps on the central subgroup and the quotient preserving this pairing. Conversely such a pair lifts block diagonally, and the kernel on these two spaces consists precisely of additions of linear maps $V\to W$. Indeed the central correction must be additive by the product law. Thus the pairing comparison is equivalent to this compact group comparison. Its stabilizer is the quotient of the group automorphism group by an elementary abelian subgroup. The composition-factor condition on the latter automorphism group suffices for EP, even with the lift multiplicity $|W|^{\dim V}$. For general abstract groups, solvability of the **objects** would not ensure solvability of their automorphism groups.

## Remaining problem

For the structural proof, the unresolved cases involve large simple groups of Lie type in the field characteristic whose least permutation degrees are superpolynomial and whose actual representations do not supply the verified component codes. The arithmetic proof still requires control at the other odd primes. Neither method shows that every input passes one of the tests. The unrestricted bounds used here remain $\mathsf{SPP}\cap\mathsf{ListP}$, with EP a further goal.
