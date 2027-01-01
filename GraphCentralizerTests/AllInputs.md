# Rejecting false proposals in an arbitrary ambient group

Let $K$ be any finite faithful permutation group on a nonempty set, and $H=\prod U_i\le K$ an internal direct product of nonabelian simple groups, possibly empty. Write $A(x)=\{i:U_i\text{ moves }x\}$, where moving means that some element moves the point. List all $J$ for which there are weights
$$
     w_x\ge 0,\qquad \sum_x w_x\le 5,\qquad
     \sum_{x:i\in A(x)} w_x\ge 1\quad (i\in J).
$$
Set $L_J=\prod_{i\notin J}U_i$. The [activity and counting lemmas](../GraphSimpleFactors/Activity.md) give a deterministic polynomial list using only $H$. In degree one only the empty deletion occurs.

**Theorem 4.** The following tests are equivalent to $\operatorname{Rad}K=1$ and $H=\operatorname{Soc}K$ together.
$$
             C_K(H)=1,\qquad C_K(L_J)\le N_K(H)
                           \quad\text{for every listed }J .
$$
There is no promise on $K$ in this equivalence.

**Proof.** The radical-free case in both directions is [GraphSimpleFactors, Theorem 3](../GraphSimpleFactors/Recovery.md). We show why a nontrivial solvable radical can never pass. Take a nontrivial abelian normal subgroup of $K$, for example the last nontrivial derived subgroup of its radical. Inside it take a minimal nontrivial $H$-invariant subgroup $W$. Choose $x$ moved by $W$.

Delete first the factors active at $x$. The others normalize $W$ and $W_x$ and act on $Wx$ by automorphisms of the abelian group $W/W_x$ under the identification $uW_x\mapsto ux$. Delete also those acting nontrivially there. Each of the latter moves at least half of $Wx$, since a nonidentity automorphism has a proper fixed subgroup. Weight one at $x$ plus total weight two uniformly on $Wx$ covers all deletions. In particular the radical obstruction uses cost at most **three**.

The retained product $L$ fixes $Wx$ pointwise. It is normal in $H$, so it fixes $H(Wx)$ pointwise. This set is $W$-invariant, and the kernel of $W$ on it is $H$-invariant and proper. Minimality makes the kernel trivial. Hence $[L,W]=1$, as $L$ normalizes $W$ and centralizes its action on this set. The tests force $W\le N_K(H)$. Now $W\cap H$ is abelian normal in $H$ and hence trivial. As $H$ and $W$ normalize each other, $[W,H]\le W\cap H=1$. This contradicts $C_K(H)=1$. $\square$

## Two uses of the quantifier over all groups

1. With $K=\operatorname{Aut}X$, any deterministic procedure that either declines a proposed test or returns its exact centralizer allows at most one accepting canonical factor list on **every** input. Reject a decline. This applies both to the [spectral procedure](Spectral.md) and to the earlier [refinement procedure](../GraphSimpleFactors/Centralizers.md). In particular, the existence of a successful word for either fixed procedure with the full deletion family is a total UP language.
2. For a guessed partition $P$ let $K_P$ be the automorphisms fixing each cell setwise. Compute the same tests with cell names added as vertex colors, and require $\operatorname{Orb}H=P$. Even on a wrong partition there is at most one successful list **for that partition**. No implication from the radical of the full group to the radical of a subgroup is needed. Uniqueness across partitions would require a further argument.

## An exact count for orbit tables

As one application of the second point, fix $M$ and a polynomial-time predicate on partitions. Require the predicate, the order bound $M$ on the factors, and all the above tests in $K_P$, using the spectral procedure with fixed parameter. Let $\mathcal P(X)$ be the passing partitions. Verify a table by guessing just the sorted factors and deriving $P$ as their orbits. For each such partition [Theorem 3](OrbitTransport.md) computes the full $K_P$ by fixing every orbit name. Indeed $H=\operatorname{Soc}K_P$ is characteristic in $K_P$, so this comparison loses no elements. Use the least-map test in that theorem with this subgroup.

For any isomorphic pair with source $X$ the number of positive words is exactly
$$
                       \sum_{P\in\mathcal P(X)} [G:K_P],
                  \qquad G=\operatorname{Aut}X .
$$
For a nonisomorphic pair it is zero. The count holds even when the sum is empty. A source promise ensuring a nonempty polynomially bounded sum gives promise FewP.

Here is one quantitative sufficient condition. Fix an invariant integer bound $t(X)$ computable in polynomial time and require $|P|\le t(X)$ in the predicate. Write $\Omega=\operatorname{Orb}G$. Promise that $\Omega$ passes, that $t(X)\le|\Omega|+r$ for fixed $r\ge 0$, and that all true $G$-orbits have size at most $w$. Then the count lies between one and
$$
                 \sum_{j=0}^{r}\binom nj (r+1)^{2wj}.
$$
Indeed every passing $P$ subdivides $\Omega$ since $H\le G$. At most $r$ true orbits are split, each into at most $r+1$ parts. For $j$ split orbits the choices of orbits are bounded by $\binom nj$. On these orbits, labeling each vertex by a part number bounds the number of partitions by $(r+1)^{wj}$. For each partition fix such a labeling with distinct part numbers within each true orbit. The number of its translates is the index of $K_P$, also at most $(r+1)^{wj}$. All other true orbits are fixed setwise by $G$. This proves the bound, polynomial for $w=O(\log n)$ and also for $r=0$ with arbitrary $w$.

For example take $|P|\le t(X)$ as the entire extra predicate. One can promise $\operatorname{Orb}N=\Omega$ in a radical-free graph, the bound $M$ on the simple orders, the spectral tests with $\Omega$ named, and the stated size and count bounds with $|\Omega|\le t(X)$. These conditions ensure the required successful table because $K_\Omega=G$. The all-input uniqueness assertion above concerns a **fixed** table or the full-group tests. The sum over tables has a separate ambiguity analysis.
