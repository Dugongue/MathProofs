# Unambiguous graph isomorphism in prime-power degree

Informal proofs for review. The input is an explicit finite simple graph. There are no supplied generators, partitions, field coordinates or orders. A graph is **vertex-primitive** if its full automorphism group is transitive and preserves only the two trivial partitions of the vertex set.

**One consequence.** On vertex-primitive graphs with $2^\ell$ vertices, $\ell$ prime, isomorphism is in promise $\mathsf{UP}\cap\mathsf{coUP}$. Being a vertex-primitive graph of one of these orders is itself an ordinary $\mathsf{UP}$ language. See [Binary](Binary.md).

## General result

Fix a positive integer $b$. Take **all** vertex-primitive graphs of order a prime power $n=p^d>1$ with the following single restriction in the affine case.

* If the full group is affine, write it as $V\rtimes K$ with $V$ its regular elementary abelian translation group and $K$ the linear point stabilizer. Every direct sum decomposition of $V$ into nonzero subspaces permuted by $K$ must have at most $b$ summands.
* In the non-affine case there is no additional restriction, including on the number of product coordinates.

Denote this class by $\mathcal E_b$. Neither the order of the point stabilizer nor $d$ is bounded. For example, [Examples](Examples.md) gives explicit families with exactly $b$ summands and superpolynomial stabilizers.

**Theorem.** Each of the following three ordinary languages belongs to $\mathsf{UP}$.
$$
\begin{aligned}
 &\{X:X\in\mathcal E_b\},\\
 &\{(X,Y):X,Y\in\mathcal E_b,\ X\cong Y\},\\
 &\{(X,Y):X,Y\in\mathcal E_b,\ X\not\cong Y\}.
\end{aligned}
$$
There is a partial unambiguous polynomial-time function with domain exactly $\mathcal E_b$ recovering generators and order of the full automorphism group. On $\mathcal E_b^2$ another such function gives the entire isomorphism coset, represented by one comparison and the source group, or the empty answer. Thus comparison on this promise belongs to $\mathsf{UP}\cap\mathsf{coUP}$.

**Assembly.** Use one tag and a uniquely padded certificate for either [affine recognition](Recognition.md) or [non-affine recognition](NonAffine.md). Both tests have exact domains, disjoint by group type. Therefore there is exactly one passing string per member and none outside the class. For pairs concatenate the two certificates in input order. Different tags imply nonisomorphism because any isomorphism conjugates the full groups and transports a regular normal elementary abelian subgroup. For equal tags use the deterministic comparison following the corresponding recovery. Accept on the specified outcome. This proves all the assertions. $\square$

The third language requires two members. Its verifier does not certify that a graph is outside the class. The result leaves open unrestricted graph isomorphism in $\mathsf{FewP}$ and in $\mathsf{UP}\cap\mathsf{coUP}$.

## How the certificate works

In the affine case a guessed primitive subgroup already forces the true translations once affineness of the full group is known. The central issue is to reject a proper subgroup even when the guessed subgroup is small and the actual one is large.

| Step | Argument |
| --- | --- |
| [Small orders](Small.md) | List maximal subgroups of a table group, construct small primitive linear models and list their immediate overgroups up to a polynomial order cutoff. |
| [Normalized algebras](Algebras.md) | Use two semilinear representations with reciprocal cocycles to find the possible matrix algebras of a larger hidden group. |
| [Large orders](Large.md) | Use the large normal layer of Jaikin-Zapirain and Pyber. Low-rank changes enforce this layer, then comparisons modulo it enforce the whole group. |
| [Primitive linear stabilizers](Recovery.md) | Combine the two size tests without a guess of the true order regime. This proves the case of one summand under the affine promise. |
| [Small permutation images](Systems.md) and [bounded decompositions](BoundedSmall.md) | List summand systems, extend the model and cohomology bounds and test the maximum number of summands. The symbols $\mu$ and $t$ denote this same maximum. |
| [Diagonal subgroups](Strips.md) and [bounded summands](Bounded.md) | Coordinate the large layers across permuted summands, including diagonal copies and central kernels. The rank estimate uses [Structure, Lemma 2](../GraphTranslationRecovery/Structure.md). |
| [Exact affine recognition](Recognition.md) | Test the summand bound on proposals and exclude non-affine full groups even on inputs outside the promise. |
| [Non-affine recognition](NonAffine.md) | Force a unique family of coordinate partitions by fixed-point counts and a two-coordinate test. Compare the remaining tables by Luks's hypergraph theorem. |

The group-theoretic inputs include the classification of finite simple groups. The chapters give source references and specify the deterministic polynomial bounds being used. The bounds are asymptotic for fixed parameters.

## Extensions and scope

[Substitution](Substitution.md) gives exact domain recognition and both comparison languages for a class of arbitrary orders, allowing intransitive groups, unequal child graphs and unbounded modular decomposition depth. The condition on the child types is checked greedily.

[Bounded summands](Bounded.md) also gives promise recovery and comparison for explicit bounded-arity relation tables in the affine case. The exact domain argument above is stated for graphs.

[Sylow subgroups and hidden chains](Sylow.md) gives a separate promise theorem for transitive solvable radicals with bounds on Sylow generator number and iterated central ranks. Its second theorem uses an external manuscript hypothesis. The first theorem there and the results above do not require that hypothesis.

No formal verification or priority claim is made.
