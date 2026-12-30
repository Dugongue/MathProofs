# Rigid orbital flows with variable overlap dimensions

AI-assisted informal proof. Keep the supplied exact elementary abelian groups and binary action of [the orbital flow theorem](../RigidFlowDiagrams/README.md). Drop the requirement that nonzero overlaps be lines. The algorithm below works under a rank condition which allows arbitrarily large and unequal overlap dimensions. No bound on the order of the elementary abelian group is assumed.

For each orbit $i$ put

$$
d_{ij}=\dim W_{ij},\qquad r_i=\dim\sum_{j\ne i}W_{ij},\qquad R=\max_i r_i.
$$

Thus $p^R\le n$. Suppose for fixed nonnegative integer $k$, every $i$ and every subset $J$ of other indices satisfy

$$
\dim\sum_{j\in J} W_{ij}\ \ge\
\min\left(r_i,\sum_{j\in J}d_{ij}\right)-k.
$$

**Theorem.** On this class there is a polynomial many-one reduction to rigid graph isomorphism. The algorithm can also certify applicability on individual supplied-group instances without testing the universal rank condition or binarity, by checking the final spanning condition described below.

## Necessary properties of a primitive support

Write $Z(S)$ for the space of skew flows on pairs in $S$ balancing to zero at every index. Say $S$ is primitive if the span of $Z(S-\{v\})$ over $v\in S$ is proper in $Z(S)$. The [star projection argument](../RigidFlowDiagrams/Circuits.md) used only binarity for surjectivity. It applies without a rank bound. Thus for each $i\in S$ every relation among the incident spaces inside $S$ is the star of a flow, and a flow outside the deletion span must project to a relation outside the span of relations omitting at least one neighbor. Otherwise subtract lifts of those smaller relations and the remainder misses $i$.

Consequently every edge in a primitive support has positive dimension and every flow outside the deletion span is nonzero on every edge. At $i$, no subfamily omitting two neighbors can span the sum of all incident spaces inside $S$. If it did, for every omitted coordinate one could cancel its contribution using the spanning subfamily alone. This would express every relation as a sum of relations on proper substars.

Deleting any $k+2$ neighbors therefore leaves weight strictly less than $r_i$, where weight is the sum of incident dimensions. Indeed if the remaining weight were at least $r_i$, its span would be deficient by at most $k$, so at most $k$ of the deleted spaces would suffice to complete the span, still omitting two. It follows, including when fewer neighbors are present, that

$$
\sum_{j\in S-\{i\}}d_{ij}\le(k+3)r_i,\qquad
|S|\le 1+(k+3)R.
$$

## Bounding the internal flow space

Delete up to $k+2$ vertices of $S$, one at a time. At each deletion the loss in flow dimension is at most the dimension of the star space, hence at most $(k+3)R$. If vertices remain, every remaining star has weight below $r_i$ and therefore its space of relations has dimension at most $k$. A flow is specified by its stars, giving

$$
\dim Z(S)\le (k+2)(k+3)R+k(1+(k+3)R).
$$

Thus on each primitive support we can include all flows outside the deletion span. They are nonzero on each edge, so the [subset sum encoding](../RigidFlowDiagrams/Encoding.md) applies unchanged. Evaluation of a nonzero vector on the dual space is onto the prime field regardless of dimension. The number of flows and subset states per support is polynomial.

The [counting proof](Counting.md) bounds the number of supports and gives a check that is sound even outside the hypotheses.
