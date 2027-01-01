# Computing a 2-closure from a bound on its composition factors

Write $H^{(2)}$ for the permutations fixing every $H$-orbit of ordered pairs setwise. For fixed $d\ge5$, let $\Gamma_d$ consist of the groups whose nonabelian composition factors embed in $S_d$. There is no bound on primes in cyclic factors.

**Theorem 1.** Given a permutation group $H$ by generators, one can compute $H^{(2)}$ in deterministic polynomial time under the promise $H^{(2)}\in\Gamma_d$. In particular the promise that the output is solvable suffices.

The distinction between input and output is important. The general problem for a solvable input appears in [Ponomarenko and Vasil'ev, Introduction](https://arxiv.org/pdf/2612.38479#page=3). The affine group of a line over a finite field is solvable but has 2-closure the entire symmetric group by double transitivity. The theorem here allows arbitrary input subject to the output condition. It gives no algorithmic test of that promise. Compare the unconditional 2-closure algorithm for [supersolvable inputs](https://arxiv.org/abs/1912.10217) and the higher-arity results for [solvable inputs](https://arxiv.org/abs/2304.02817).

We prove a stronger assertion giving a specific subgroup even in the absence of a bound on the output.

**Theorem 2.** Let $X$ be a finite complete directed graph with named colors of ordered pairs including loops. Let $H\le\operatorname{Aut}X$ be given. On each $H$-orbit choose a saturated chain of $H$-invariant equivalences from universal to discrete. Consider all groups
$$
                H\le J\le\operatorname{Aut}X,\qquad J\in\Gamma_d
$$
that fix each $H$-orbit setwise and preserve the chosen equivalences there. In deterministic polynomial time one can find a subgroup of $\operatorname{Aut}X$ containing **all** these $J$. Its elements preserve the same orbits and equivalences. No restriction is placed on the composition factors of the subgroup returned.

**Proof of Theorem 1 from Theorem 2.** Give each ordered pair the name of its $H$-orbit, using generator traversal. Every graph automorphism now fixes each $H$-orbit of points by the diagonal labels and preserves every $H$-invariant equivalence by the pair labels. Thus under the promise one eligible $J$ is the full graph group. This forces equality. $\square$

## 1. Covering each orbit by a polynomial list of groups

We can assume $H\in\Gamma_d$ in Theorem 2, otherwise return $H$. Membership is testable by computing a composition series and, for each nonabelian factor of order at most $d!$, testing an embedding by enumeration, rejecting larger nonabelian factors. Chains can be constructed by starting at equality and adjoining ordered-pair orbits with equivalence closure while staying properly below an upper endpoint. When no further orbit can be added, any intermediate equivalence would have supplied such an orbit. Repeat on the shorter intervals to obtain immediate consecutive steps.

Fix an orbit $O$. Use the chain as a rooted tree with $O$ at the root and points at the leaves. Each parent at one level has the same number $m_i$ of children by transitivity. Its stabilizer induces a primitive group on them, since any proper nontrivial invariant equivalence there could be transported to the other parents by $H$, contradicting saturation. All $m_i\ge2$ and
$$
                               \prod_i m_i=|O|.
$$
For each level choose one reference parent. Use fixed transports in $H$ from it to each other parent at that level to identify their child sets.

For an eligible $J$ the action of the reference parent stabilizer on its children contains the given primitive image of $H$ and lies in $\Gamma_d$. By [Affine, Theorem 1 and Corollary 2](Affine.md) and [Recovery, Theorem 2](Recovery.md), there is a list of $m_i^{O_d(1)}$ groups in $\Gamma_{d!}$ covering all such actions by containment. The bound here is on the **number of groups**, independent of the length of the input generating list. Every movement between two parents by an element of $J$ is, in our chosen identifications, in that same reference stabilizer image. This follows by composing at each end with the transports in $H$.

Choose one entry per level, allowing independent actions from that entry at all parents of that level. The resulting iterated wreath group is in $\Gamma_{d!}$ and acts explicitly on $O$. Its generators can be read on words in the child coordinates, moving one letter after one specified prefix without changing the remaining letters. All eligible restrictions $J^O$ occur inside these groups, with list size at most
$$
                           \prod_i m_i^{O_d(1)}=|O|^{O_d(1)}.
$$
The singleton orbit uses the trivial list entry. No tuple of choices across different orbits has been enumerated.

## 2. Merging the lists

Here are the details of the [combination argument](../NilpotentCertificates/Combination.md) for arbitrary ordered-pair colors. We use the polynomial set stabilizer and intersection procedures of [Luks and Miyazaki, Theorem 3.7](https://ix.cs.uoregon.edu/~luks/polytimenormalizers.pdf#page=10). For an intersection it is enough that one of the two groups is in $\Gamma_{d!}$. Transport of a string in such a group follows by stabilizing the sets of each color successively.

Index the orbits by $1,\ldots,s$. For $i\ne j$ let $\mathcal P_{ij}$ partition $O_i$ by equality of the rows to $O_j$, recording both directions of each pair. Let $w_{ij}(A)$ be the word on $O_j$ for $A\in\mathcal P_{ij}$. Distinct parts have distinct words. In each list group impose the internal colors and preservation of all these partitions of its own orbit, using tests on points and pairs. These restrictions keep all required movements. Write $\rho_{ij}$ for the action on the classes of $\mathcal P_{ij}$.

Suppose a group $B$ has been formed on the first $j-1$ orbits. It preserves all their internal and mutual colors and all partitions including those defined using later orbits. It contains the restriction of every eligible $J$. Initially take the trivial group on no points.

For one list entry $E$ on $O_j$ and each $i<j$, run through the original restricted list entries $F$ on $O_i$. Inside $F\times E$ compute the subgroup preserving the two-way rectangle by string stabilization. Project it by $(f,e)\mapsto(\rho_{ij}(f),e)$ and generate $D_i$ by all those projections over $F$. Every $(r,e)\in D_i$ satisfies
$$
                         w_{ij}(rA)=e\,w_{ij}(A)
$$
with the usual action of $e$ permuting word positions. This equation is preserved by products and inverses. Because words are distinct, $r$ is determined by $e$. Thus $D_i$ is the graph of a homomorphism from a subgroup $E_i\le E$ to the class permutations.

Intersect the $E_i$ to obtain $T\le E$ and take the joint homomorphism $\sigma$ on the disjoint union of the class sets. It is obtained on generators by lifting through the $D_i$. On that union let $\rho$ be the action of $B$. Compute
$$
                   \{(g,e)\in B\times T\mid\rho(g)=\sigma(e)\}.
$$
Intersect $\rho(B)$ with $\sigma(T)$, lift generators on both sides, and add the two kernels independently. This is valid with no bound on $B$, since $\sigma(T)$ is in $\Gamma_{d!}$. With no earlier orbits use $T=E$ and the trivial action on the empty set.

Each resulting element preserves all imposed colors, by the word equation. Generate the new group by these answers over all $E$. Every element of each required $J$ is retained, since its restriction to each previous orbit belongs to some original list entry and the induction supplies its simultaneous previous restriction in $B$. This proves the induction. All products, images, preimages and kernels are standard permutation group operations on polynomial-size domains, compressing generators after each merge. The final group proves Theorem 2. $\square$

**A further sufficient condition.** The same procedure is exact when $H^{(2)}$ is generated by intermediate groups in $\Gamma_d$ containing $H$. Those groups need not form a chain. This follows immediately from Theorem 2 since each one preserves the pair colors and all the required equivalences.

