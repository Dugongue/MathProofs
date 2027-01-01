# Recovering graph automorphisms at quadratic cost

**Main result.** Let the solvable radical of the full automorphism group act transitively on the $n$ vertices. For any fixed $c$, suppose
$$
                  \sum_p v_p(n)^2\log_2 p\le c\log_2(n+1).
$$
One polynomial-time accepting transcript recovers the full group, its order and its solvable radical. On pairs satisfying the promise it recovers the entire comparison coset, including emptiness. In particular **graph isomorphism on this promise is in $\mathsf{UP}\cap\mathsf{coUP}$**. The proof also applies to explicit relational structures of fixed arity. It needs no supplied group, invariant partitions or translation coordinates.

[Recovery](Recovery.md) proves a more general structural version, including the quadratic weight $W_2$ of [Combined](../GraphRadicalActions/Combined.md). This removes that result's additional cubic condition on regular local actions for two-sided recovery. With the source promise alone, positive comparison is in promise UP. Recover its full group and guess the lexicographically least isomorphism, checking minimality in its coset by stabilizer chains. This test leaves exactly one word on isomorphic inputs even when no promise is imposed on the target. The nonisomorphism procedure here uses both promises.

[Orders](Orders.md) counts the exceptional vertex counts for the numerical test with right side $(1+\delta)\log_2 n$. For each fixed $\delta>0$ their number through $X$ is of order $X\,2^{-\sqrt{\delta\log_2 X}}$. The group hypothesis is still essential to this argument.

[Hierarchy](Hierarchy.md) combines this result with invariant partitions, including unnamed radical orbits. It permits arbitrarily many coupled cells and unbounded height under the stated local table hypotheses. This version puts no transitivity requirement on the whole graph.

## Proof guide

1. [Shears](Shears.md) finds and counts normal regular elementary abelian subgroups in time $p^{O(d^2)}$ at degree $p^d$. Their number can be $p^{\Omega(d^3)}$.
2. [Structure](Structure.md) extracts short commutators in large classical sections, using the primitive linear theorem of Jaikin-Zapirain and Pyber. The elements can be chosen compatibly across arbitrary isomorphisms of simple factors.
3. [Local](Local.md) lists the maps needed for these commutators. It projects a linear system before enumeration, to control the cost even over large extension fields.
4. [Recovery](Recovery.md) proves that simultaneous trials at all levels force the full group. A nontrivial diagonal simple factor would otherwise give local maps which the verifier already covers.

[Reversers](Reversers.md) gives an independent odd-prime procedure with an orbit-sensitive cost. [Layers](Layers.md) treats a different promise allowing arbitrary narrow levels and a large affine bottom level. That separate result relies on the stated external string and affine transport results from manuscripts. The main proof does not use those results.

These are informal proofs for review. No priority claim is made. The results leave unrestricted graph isomorphism in FewP open.
