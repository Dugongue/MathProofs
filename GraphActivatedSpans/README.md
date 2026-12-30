# Graph isomorphism tests for spans and ranks

AI-assisted informal proofs. We combine graph gadgets for linear relations, a folded Wronskian projection and the paired graph encoding of Torán. All comparisons below reduce to **one** ordinary GI instance by polynomial-time many-one reductions. No preservation of the number of isomorphisms is asserted.

## Theorem

Take graph pairs $(A_i,B_i)$ and vectors $v_i$ in $F^d$ over an explicitly presented finite field of polynomial cardinality. Call $i$ active when $A_i\cong B_i$ and write

$$
W=\operatorname{span}_F\{v_i:i\text{ active}\},\qquad r=\dim W.
$$

The following tests are GI-equivalent.

1. A specified target $b$ belongs to $W$.
2. The rank $r$ is at least a given $k$.
3. The rank exceeds $k$, or it equals $k$ and a further pair of graphs is isomorphic. Each adjacency bit of that pair may be given by a polynomial-size logarithmic-depth bounded fan-in Boolean circuit in polynomially many tests $b_j\in W$, with negations allowed.

The first two assertions use [the linear construction](Construction.md). For the third, only at equality must the representation of the further comparison be valid. See [the rank boundary](Boundary.md). One vector of value one in dimension one already proves hardness of the first two tests. Use a constant true comparison at equality for the third.

In particular GI is closed under polynomial-size monotone span programs over these fields. One can repeat graph tests as labels of different columns and include unconditional columns using fixed yes pairs. For example a path test in an undirected graph whose edges are activated by GI uses columns $e_u-e_v$ for its edges and target $e_s-e_t$. Along a path the differences telescope, and summing coordinates on a component rules out disconnected endpoints.

## Implication for unambiguous proofs

If GI is in UP then all three tests have unambiguous yes proofs. Under the promise of an exact supplied rank, both answers to span membership would have unique proofs. Without that promise the conditional argument does not verify an upper bound on rank. Already for one column the test $r=0$ is graph nonisomorphism. The [two-pin equivalence](../GraphIsomorphismAndOrderBits/Certificates.md) explains why unambiguous negative certificates are a central part of the joint UP and coUP question.
