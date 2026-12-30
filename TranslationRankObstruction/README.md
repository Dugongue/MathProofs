# Exponential translation rank for certificates excluding a swap

AI-assisted informal proofs. The [small support lemma](../UnambiguousGroupChains/Translation.md) makes low translation rank useful for finding a failed test when a symmetry is present. Here we study a different task, combining local edge discrepancies into a certificate that **no** symmetry exchanges two components. We prove a lower bound for specified algebraic and semantic proof rules. This does not exclude general unambiguous verifiers.

## Model and theorem

Let $A,B$ be ordinary connected simple graphs on $m$ vertices each. Write $\mathcal P$ for all bijections $P:A\to B$ on their vertex sets. For each unordered vertex pair $e$ in $A$, let $D_e(P)$ be one if the adjacency status of $e$ differs from that of $P(e)$, and zero otherwise. View these bits in a field $F$. The translation rank of $H\colon\mathcal P\to F$ is the dimension of the span of the functions $P\mapsto H(Pg)$ as $g$ ranges over permutations of the source vertices.

There are arbitrarily large pairs of **rigid nonisomorphic** $A,B$ and an absolute $c>0$ such that over every field, including one chosen after seeing the pair, the following hold.

1. In any identity of functions on $\mathcal P$
   $$
   1=\sum_e H_e D_e,
   $$
   some coefficient has translation rank at least $2^{cm}$. The conclusion also holds for any finite number of summands with repeated edge labels.
2. Over the reals one may replace the left side by $1+\sum_j U_j^2$. Then some coefficient or some $U_j$ has rank at least $2^{cm}$.
3. A derivation from the equations $D_e=0$ by linear combinations and multiplication by arbitrary functions, ending with $1=0$, must have an exponentially large translation rank among lines and multipliers. One may additionally allow bounded-premise pointwise semantic consequences when each premise in that step has a bounded number of distinct values. For fixed bounds the exponential constant can depend on those bounds. In particular this permits bounded-premise semantic reasoning on Boolean-valued lines, regardless of proof length.

These bounds already hold when translation rank is measured only under a specified subgroup acting by independent even permutations on small disjoint sets of vertices. The graphs and subgroup are independent of $F$. The restriction uses different sets of trial bijections for different characteristics, all within the same domain $\mathcal P$.

## Interpretation

Every $P$ defines an involution on the disjoint union, acting as $P$ in one direction and $P^{-1}$ in the other. It is an automorphism exactly when all discrepancies vanish. The constructed union is rigid. The first bound covers, for example, any partition of all candidate maps according to one failed edge test, by taking indicator coefficients. Such a partition always exists. Its indicators cannot all have low translation rank.

The argument uses a [family of actual bijections and a translation rank estimate](Restriction.md) and a [local quotient of character spaces](Calculus.md). It adapts [the sparse translation construction](../PrimeShiftCertificates/Rigidity.md). For related work on polynomial calculus for graph isomorphism see [Berkholz and Grohe](https://arxiv.org/abs/1502.05912) and their [cross-characteristic construction](https://arxiv.org/abs/1607.04287). The resource measured here is a dimension of functions on permutations. It need not bound the time required to evaluate a function on an individual permutation.
