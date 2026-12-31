# Reductions, queries and exact path counts

## Padding

We use explicit dense tensors in three named spaces, with independent covariant maps over the specified finite field. The support in a slot is the span of all contractions against the other two dual spaces. An invertible comparison carries these supports onto one another. Add an unused coordinate in each of any chosen subset of slots. Every ordinary comparison extends with arbitrary prescribed determinants there. Conversely a padded comparison on the supports in the padded slots extends to the original slots by arbitrary isomorphisms on complements. Keep the other maps unchanged. The tensor lies in the tensor product of its supports, so this preserves comparison even when the inputs are nonconcise.

In particular $G\le_m^p S$, retaining the field. Padding all three slots also gives the reduction into equal dimensions by enlarging to one above the largest. The results here on unrestricted $S$ use rectangular formats throughout. Padding a constrained slot can lose its determinant condition.

## Which queries can be eliminated?

Let $L$ be any language and $U=\mathsf{UP}\cap\mathsf{coUP}$. The following are equivalent.
$$
\begin{aligned}
 L\in U
 &\iff \mathsf P^L\subseteq\mathsf{UP}
 \iff \mathsf P^L\subseteq U
 \iff \mathsf{UP}^L=\mathsf{UP}\\
 &\iff \#\mathsf P^L=\#\mathsf P
 \iff \mathsf{FUP}_{\rm total}^L=\mathsf{FUP}_{\rm total}.
\end{aligned}
$$
Here a total FUP function has exactly one accepting computation on every input. For sufficiency, guess each oracle answer and attach its unique proof, rejecting any missing or malformed proof. The first wrong answer kills a transcript. Each original accepting path has one surviving simulation, with the same output. The argument preserves adaptive calls, multiplicities, distinct outputs and any promised bound on accepting paths. Deterministic functions with oracle access also become total FUP. In particular NP, FewP and SpanP are unchanged.

For necessity query $L$ once and use either output polarity. An indicator is in $\#\mathsf P$ precisely when its language is in UP. A total FUP bit supplies both sides. These observations prove all converses. This is the standard low-set phenomenon, see [Ivanashev, Low Sets and Closure Properties](https://arxiv.org/abs/2507.04110).

With only positive queries, meaning every accepting computation must have received exclusively yes answers, the counting equality characterizes just $L\in\mathsf{UP}$. Guess all answers yes and verify them. The one-query converse counts one on yes and zero otherwise. The all-negative version characterizes coUP. None of this assumes closure of UP under unrestricted unions.

For comparison, $\mathsf{NP}^L=\mathsf{NP}$ and $\mathsf{SpanP}^L=\mathsf{SpanP}$ each characterize $L\in\mathsf{NP}\cap\mathsf{coNP}$. The same proof permits many certificates since duplicating an output changes neither support nor the number of distinct outputs. Conversely the support of a SpanP function is in NP. For $\mathsf{TotP}$ the criterion is $L\in\mathsf P$. A total path count minus one is positive precisely if the deterministic path before the first split reaches a split. This is testable in polynomial time. A queried bit can be encoded by splitting once precisely when it is one. Deterministic oracle elimination preserves all paths in the converse direction.

## Consequences of a strict inclusion of polarity sets

If $G\in U$ and $S\notin U$ then
$$
 \mathsf P^G\subsetneq\mathsf P^S,\quad
 \mathsf{UP}^G\subsetneq\mathsf{UP}^S,\quad
 \#\mathsf P^G\subsetneq\#\mathsf P^S,\quad
 \mathsf{FUP}_{\rm total}^G\subsetneq\mathsf{FUP}_{\rm total}^S .
$$
For the first use $S$ itself. For UP and counting take whichever polarity is missing and its indicator. For total functions take the decision bit. Padding supplies every inclusion. Even $\mathsf P^S\subseteq\mathsf{UP}^G$ fails. This would exclude a deterministic polynomial-time Turing reduction in the reverse direction, hence also the usual many-one version of [Chen et al., Question 1.9](https://arxiv.org/pdf/2306.03135#page=10) in this finite-field setting. It does not answer their question unconditionally.

If $G$ has only one polarity and $S$ neither, the preceding proof of strict Turing degrees no longer works. In **all five** strict profiles there is no reverse many-one reduction, even with total FUP preprocessing. A missing polarity of $S$ available for $G$ could then be verified by first producing the single query. Equivalently in these profiles the one-sided counting model above gains functions in at least one orientation. There is no implicit permission to negate the answer. In the two cases with $G$ one-sided and $S$ neither, an input-dependent negation can matter, as [abstract oracle examples](Oracles.md) illustrate.

## Combining positive formulas into ordinary tensor comparison

There is a further exclusion in every strict profile. Suppose a polynomial-size fan-in two monotone Boolean circuit of logarithmic depth on ordinary comparisons decides $S$, with all the comparisons in a circuit over one field. Allow total FUP generation of the circuit and queries. This is impossible. In fact the whole circuit can be made one ordinary comparison. By [Components, Section 9](../PrimeFieldsAndTensorStabilizerOrders/Components.md) it suffices even that all fields in a circuit have the same characteristic. One first restricts to the prime field with linear loops enforcing the old field structure, then applies the ordinary diagram construction. The characteristic condition is per input.

Here are elementary gate details. Represent each tensor by its bilinear map of two dual spaces into the last space. For an ordered pair of such tensors make a unital associative algebra with six orthogonal idempotents indexed from $0$ through $5$. Give its radical the three nonzero corners $01,12,02$ for the two inputs and output of the first tensor, and $34,45,35$ for the second. Add a one-dimensional corner $23$. The only potentially nonzero products between radical corners are the two given bilinear maps on consecutive pairs. Use the usual left and right actions of idempotents. Triple radical products vanish, proving associativity. The ideal is the radical by nilpotence and quotient $k^6$.

An isomorphism permutes the six idempotents modulo the radical. Two complete lifts $e_i,f_i$ in matching order are conjugate by $\sum_i f_i e_i$, a unit congruent to one modulo the radical and intertwining the lifts. After alignment the directed nonzero corners have a unique topological order because of the consecutive arrows. Thus algebra isomorphism is precisely ordered pair comparison. The algebra has no nontrivial central idempotent. A central element commutes with every $e_i$ and is therefore diagonal, with equal coefficients by connectivity. A product of two such algebras compares by matching its two factors as a multiset, by primitive central idempotents.

Unital associative algebra isomorphism reduces to comparison of multiplication tensors. Indeed if $A(x)B(y)=C(xy)$ for three linear isomorphisms then $r=A(1),s=B(1)$ are units, since left multiplication by $r$ and right multiplication by $s$ are bijective. Hence $C(xy)=C(x)(rs)^{-1}C(y)$ and $(rs)^{-1}C$ is an algebra isomorphism. The converse is immediate. Passing between covariant tensors and bilinear maps merely replaces two invertible matrices by their inverse transposes.

For the two input tests $x\sim y$, $u\sim v$, AND compares ordered pairs $(x,u)$ and $(y,v)$. OR compares the products with factor lists
$$
         ((x,u),(y,v))\qquad\text{and}\qquad ((x,v),(y,u)).
$$
The two matching permutations express the alternatives exactly. Each gate increases the maximum slot dimension by at most a constant factor plus a constant, so logarithmic depth costs polynomial size, including dense entries. Constants can use fixed yes and no pairs. This proves the exclusion.

In particular, no bounded-error many-one reduction using $O(\log n)$ random bits and common output characteristic per input exists in a strict profile. Enumerate the seeds and take majority by a constructible logarithmic-depth comparator network, using min and max on bits. See [Ajtai, Komlós and Szemerédi](https://www.researchwithrutgers.org/en/publications/sorting-in-c-log-n-parallel-steps/) and [the simplified network construction](https://urresearch.rochester.edu/institutionalPublicationPublicView.action?institutionalItemVersionId=2353). This argument concerns polynomially many explicit seeds and makes no claim for unrestricted randomized reductions.
