# Graph isomorphism from local Sylow actions

These are informal mathematical proofs for review. We obtain unambiguous comparison on classes that require neither a successful color-refinement history nor a bound on the number of conjugacy classes of subgroups of prime order. **Unrestricted graph isomorphism in FewP remains open here.** We make no priority claim.

## Main result

For any explicitly given graph $X$, let $G=\operatorname{Aut}(X)$ and write $N$ for input length. Allow named colors. Fix a polynomial-time construction of a polynomial family of rooted trees with the vertices as leaves, carried as a family by all isomorphisms. One tree preserved by all automorphisms is a special case.

For a tree $T$ let $P=G_T$ be its stabilizer. At each internal node $v$ of $T$, let $m_v$ count its children and let $P(v)$ be the group induced on them by the stabilizer of $v$ in $P$. A tree and a prime qualify if, for a fixed constant $C$,
$$
   t=\max_v v_p\!\left([S_{m_v}:P(v)]\right),\qquad
   \log_2^3(2p(t+1))\le C\log_2(N+2).
$$
Use invariant size and rounding conventions and a fixed polynomial list of primes as in the proofs. The exponent $t$ counts powers of $p$ missing from a local action. At a fixed prime one can allow $t=2^{O((\log N)^{1/3})}$, including every fixed power of $\log N$. There is no bound on the sum over the nodes.

**One qualifying tree at one prime suffices.** The property is recognizable in UP. One successful transcript recovers the full automorphism group and a canonical representative. With two qualifying inputs, comparison is in promise $\mathsf{UP}\cap\mathsf{coUP}$ and the exact isomorphism count, including zero, has a unique successful transcript. With only a qualifying source, positive comparison is in promise UP.

1. [Recovery](Recovery.md) proves the permutation-group generation theorem for named sets. Its lists adapt to the group recovered so far. It treats primitive actions by bases, individual three-cycles, and the local images of normal subgroups. A transitive group with small loss has few systems of blocks even if the group is not a $p$-group.
2. [Trees](Trees.md) substitutes a different local tree at each node and checks all constraints on the original leaves at once. Testing two prescribed tree images together recovers the automorphisms moving the certified tree. This also removes the guess of which tree to use.
3. [Combined](Combined.md) applies the tree theorem inside transport on a quotient set. Section 3 exhibits a family where the original line tests at $2$ would face exponentially many conjugacy classes and unavailable refinement histories, while the local losses are zero. This illustrates the parameter change, without asserting that comparison of that example was difficult.

## Further results

* [Central](Central.md) gives a way to handle abelian Sylow subgroups of large rank using $O(n^2)$ selected subgroups of prime order. It obtains the selection from a small invariant spanning set and an equivariant linear retraction. The original version uses auxiliary graphs. The version in Combined uses the groups induced on the orbit sets instead.
* [Transport](Transport.md) lifts comparisons through cyclic actions on individual orbits at arbitrary primes. A string algorithm allows certain nonabelian normal $p$-groups. One can merge interchangeable blocks before testing the quotient. In the line argument only a merger with exactly $p$ children needs exclusion for the sharper threshold estimate.
* [Count](Count.md) uses the kernels common to all low-degree permutation representations. In Section 5 different proposed groups can guide different searches and have different certified bounds on their indices. Under its generation test the successful groups form one chain. An overall ceiling $D$ then gives fewer than $2D$ accepting words on any isomorphic pair. For polynomial $D$ the total language of isomorphic pairs admitting the certificate belongs to FewP.

## Evidence and scope

The group generation argument in Recovery and Trees uses finite group theory including classification results. Its algorithmic interface asks for intersections with explicit tree groups. For graph applications we use [Ye, Chu and Lin on prescribed-target comparison](https://github.com/xuda-ye-math/Graph-Isomorphism) and [Ye on graph canonical labeling, Chapters 2 and 22–24](https://github.com/xuda-ye-math/Graph-Canonical-Labeling/tree/14907b41b3dc860e0d51fdd0e9238afb298f6362/Paper) as external manuscript inputs. These proofs do not independently verify those manuscripts. Count separates its elementary chain argument from optional algorithmic inputs.

No argument assumes that a unique maximum certificate certifies its own optimality. The gap to an unrestricted ambiguity bound is coverage. We have no construction supplying a qualifying family or a passing small-index certificate for every graph. The various verifiers cannot simply be supplemented by a branch guessing an arbitrary isomorphism while retaining the bounds on accepting paths.
