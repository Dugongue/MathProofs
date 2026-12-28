# Group isomorphism, solvable extensions and outer comparisons

These seven research notes address three different inputs. A generated black-box group can have exponentially many elements in its description length. A multiplication table pays for each element explicitly. A group built from a tensor comes with short coordinate operations. The complexity claims below use the corresponding measure in each row.

| Input and task | Result | Proof |
| --- | --- | --- |
| Arbitrary finite groups, prescribed comparison of the radical quotients | Uniform signed test of liftability with radical and quotient data, allowing every solvable radical | [Nonabelian Hall kernels](hall.md) |
| Generated groups, marked radical quotient models and comparison data | Signed recovery of the full coset of liftable **quotient** maps, with no simple-type hypothesis or supplied radical generators | [The outer quotient reduction](quotients.md) |
| Matrix tuples and coupled products | Signed generation test for special linear groups, projective groups and the full product in a proposed socle model | [Small tensors and generation](generation.md) |
| Black-box generators alone | Promise SPP for the family below, including proper subgroups of unknown order | [Generated-group theorem](raw.md) |
| Cayley tables, abelian solvable radical | Polynomial-time canonical table, witness and automorphism generators under the module and cohomology criteria below, including nonsplit extensions | [Universal covers and canonical tables](canonical.md) |
| Finite-field tensor systems | Isomorphisms modulo inner automorphisms of explicit centerless solvable groups, with a lift respecting composition | [Outer comparison construction](outer.md) |
| Ordinary three-tensors, group tables and graphs | Linear log order, optimal worst-case growth for balanced tensors at fixed field, and exact realization of group and graph comparisons | [Size and applications](linear.md) |

## Abstract comparison from generators

Write $J=G/\operatorname{Rad}(G)$. In the generated-group theorem each simple direct factor of $\operatorname{Soc}(J)$ may independently have polynomially bounded minimum proper subgroup index, be any $\operatorname{PSL}_d(q)$ with $d\ge3$, or be $\operatorname{PSL}_2(p^f)$ over a prime field or in polynomially bounded characteristic. Use a common charged unary bound or fixed polynomial for the bounded cases. Polynomial advice permits arbitrary projective special linear factors in dimension two as well. This includes mixtures with all alternating factors. The conclusion concerns abstract groups, with no requirement to preserve the supplied action or representation.

The earlier small-index case includes abstract isomorphism of permutation groups given by generators and their sections. The present extension has three parts.

1. The generation proof tests individual simple projections by small tensor powers, rejects diagonal correlations, and uses support of relators to certify the intended normal product.
2. For an abelian kernel $V$, once a subgroup $U$ projects onto the quotient, its intersection with $V$ is exactly the set of operator combinations of relator values annihilating all displacements of auxiliary lifts. Iterating this identity rules out excess elements in a proposed solvable kernel. No order of the input subgroup is required.
3. The Hall proof handles large primes shared by the radical and its quotient. It retains noncommutative changes of generator lifts. Vanishing of a first cohomology group lets the prime-by-prime comparisons use one common choice of projected corrections.

A signed bit is an integer gap equal to zero or one. Such a bit is a counting-class conclusion. It supplies no deterministic polynomial-time algorithm. The distribution on quotient models can have negative weights and does not choose a deterministic model. For arbitrary simple types the quotient reduction still requires short marked models with word conversion and either quotient or socle comparison data. Unrestricted finite black-box group isomorphism from generators alone remains open here.

## Canonical tables

Put $A=\operatorname{Rad}(G)$, assume $A$ abelian and let $S=\operatorname{Soc}(J)$. Require each indecomposable summand of the $J$-module $A$, or its character dual, to have bounded module generator number. For each prime $p$ of $A$ also require either bounded generator number for a Sylow $p$-subgroup of $J/S$ or polynomial size for the image of
$$
 H^2(J/S,A_p^S)\longrightarrow H^2(J,A_p).
$$
The latter condition is automatic if $J=S$ or $A^S=0$. The extension class can be arbitrary. Once canonical coordinates for the unmarked action and generators for its compatible pairs are available, only the second condition is needed.

The proof uses a universal central cover to limit the orbit size of the inflated class, then records the central elements needed to descend. The output distinguishes a canonical multiplication table from the comparison coset in [Qiao and Zhang, Theorem 9.1](https://arxiv.org/pdf/2612.33273#page=97). This canonization proof does not rely on that preprint or on signed counting.

## A representation by centerless solvable groups

For an ordinary three-tensor $X$ over $\mathbb F_q$ of dimensions $a,b,c$ the construction gives
$$
 |G_X|\le q^{O(1+a+b+c)},\qquad
 \operatorname{Aut}(G_X)\cong G_X\rtimes\operatorname{Stab}(X).
$$
Every tensor comparison $X\to Y$ has precisely $|G_Y|$ group lifts. Thus the outer group records the full tensor stabilizer, including any scalar symmetries. The construction is unconditional on the signed-counting results. It also realizes every group of order $n$ as the outer automorphism group of a centerless solvable group of order at most $2^{O(n)}$. A separate construction realizes **all comparisons between group tables** modulo inner automorphisms.

Over the ternary field, group isomorphism witnesses and automorphism generators recover determinant constraints. Ordinary group decision by itself does not supply those outputs. The notes leave unrestricted special-linear to general-linear decision reduction open.

## Status and prerequisites

These are proposed proofs for independent review. They make no assertion of priority. The signed results use earlier work by mathematical title as cited in the individual notes. The most important dependencies to audit are the signed small-index and permutation selectors, the matrix and primary-kernel lifting lemmas, and the normalization of projective frames. The equalities in the tensor construction and the table canonization theorem have separate proofs and do not depend on those signed selectors.
