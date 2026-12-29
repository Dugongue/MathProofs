# Reducing graph comparison with supplied groups to nilpotent automorphism groups

Given a graph $X$ and permutation generators of its **full** automorphism group $H$, one can construct in deterministic polynomial time a graph $X^*$ and generators of its full group such that

* $\operatorname{Aut}(X^*)$ is nilpotent,
* on any two inputs satisfying the full-group promise,
$$
                             X^*\simeq Y^* \quad\Longleftrightarrow\quad X\simeq Y,
$$
* every comparison of the outputs gives one of the inputs by restriction to the original points.

The intermediate construction keeps the original domain and adds only relations of arity four. Its group is a subgroup of the original group. The construction chooses one comparison problem with fewer symmetries. It need not express the new group as a quotient of the original group, nor preserve the number of comparisons.

The proof also works for bounded-arity structures. A relative version retains a prescribed quotient of the full group while making its kernel nilpotent. We give an application to the complexity of nonisomorphism, and a decomposition of the resulting comparisons into prime-power actions with shared labels.

## 1. A relation forcing a Sylow normalizer

On a finite domain $\Omega$ let $P$ be a permutation $p$-group. Write $P^{(2)}$ for the permutations preserving **each** $P$-orbit on $\Omega^2$ setwise. This $2$-closure is a $p$-group, a standard fact recalled for instance by [Churikov and Ponomarenko](https://arxiv.org/pdf/2011.12011). Here is a short proof.

The $2$-closure preserves each point orbit by using the diagonal pairs. On each such orbit of size $p^a$ it acts inside the $2$-closure of the induced group. The induced $p$-group lies in some Sylow $p$-subgroup of the symmetric group on the orbit. For clarity, containment of a group in another implies containment of their $2$-closures, by the orbit partitions.

On the words of length $a$ over $\mathbb F_p$, use the group of all maps
$$
                  x_i\longmapsto x_i+u_i(x_1,\ldots,x_{i-1}),
                       \qquad 1\le i\le a.
$$
Its order is $p^{1+p+\cdots+p^{a-1}}$, with empty exponent sum for $a=0$, giving a Sylow group by the $p$-valuation of $(p^a)!$. It is $2$-closed. Indeed it preserves the first position of difference of any two distinct words, and the difference there. Any permutation preserving those labels preserves agreement on every prefix. At each fixed prefix the next letter is therefore changed by a map preserving all differences, hence by a translation. This gives exactly the displayed form. All Sylow subgroups are conjugate, so every induced $2$-closure in the preceding paragraph lies in a $p$-group. Restriction to all point orbits is faithful, proving the fact.

Let $N$ be a normal subgroup of $H\le\operatorname{Sym}(\Omega)$, and now take $P$ Sylow in $N$. Use the single relation
$$
 R_P(x,y,u,v)\quad\Longleftrightarrow\quad
          (x,y)\text{ and }(u,v)\text{ belong to the same }P\text{-orbit}.
$$
The individual orbits are **unlabeled**. The stabilizer of this relation inside $H$ is exactly $N_H(P)$.

Indeed a normalizer element permutes the pair orbits. Conversely a permutation permuting those orbits normalizes $P^{(2)}$, the subgroup preserving them individually. A member of $H$ also normalizes $N$. It must therefore normalize
$$
                           N\cap P^{(2)}=P,
$$
where equality follows from the $p$-group fact and Sylow maximality. This proves the stabilizer assertion. Repeated coordinates in the four-place relation are allowed.

## 2. Iteration on the domain

First use $N=H$. Start with the given structure and full group. If the current group has a nonnormal Sylow subgroup, choose the smallest prime $p$ for which this happens. Find any Sylow subgroup $P$ for that prime, add $R_P$ with a fresh name specifying the stage and prime, and replace the current group by $N_H(P)$, with $H$ here denoting the current group. Keep all previous relations.

At each step the new group is exactly the full group, by Section 1. Also any isomorphism of two current structures conjugates their full groups and hence gives the same selected prime. Its image of the chosen Sylow subgroup on the source is Sylow in the target. Postcomposition with a current target automorphism takes this subgroup to the actual target choice, by Sylow conjugacy. The adjusted isomorphism preserves the added relation. Conversely forgetting that relation takes any new comparison to a current one. In particular if only one side has stopped, the inputs were nonisomorphic. No branching over Sylow subgroups is needed.

Each step takes a proper subgroup and hence reduces the order by a factor at least two. There are at most $\log_2(n!)$ steps on $n$ points. At termination every Sylow subgroup is normal. Distinct ones commute, since their commutator lies in their intersection. They give the direct product decomposition of the group, proving nilpotence.

For the algorithms use Kantor on [Sylow subgroups and conjugators](https://www.sciencedirect.com/science/article/pii/0022000085900522) and [Sylow normalizers](https://darkwing.uoregon.edu/~kantor/PAPERS/SylowNormalizer.pdf), and [standard permutation group operations](https://doi.org/10.1109/SFCS.1980.34). Only primes at most $n$ are needed. Normality of one chosen Sylow subgroup can be tested by conjugation by generators and membership. Generators can always be shortened by discarding elements already in the group generated by earlier retained ones. Each addition at least doubles that group. The pair orbits and the four-place relation are found by ordinary orbit traversal and listing the true tuples. Thus the entire procedure is deterministic polynomial time.

To return to graphs, add for each distinct true tuple of each relation a vertex colored by the relation and link it to its arguments via separate position vertices with the appropriate colors. Use a distinct sort for the domain. Every comparison extends uniquely, since each tuple is uniquely determined by its relation and ordered entries. Generators extend by the same rule. To remove colors numbered $c\ge0$, attach three disjoint pendant paths of lengths $1,2,3+c$ at every vertex of color $c$. The former vertices are exactly those of degree at least three, and all extensions are unique. The names used for stages and relations have a polynomial-size common numbering, so this is still polynomial. This completes the construction of $X^*$.

## 3. Relative form

Suppose a normal subgroup $N$ of the full group $H$ is also supplied, transported by all original comparisons. It may for example be characteristic by a common group rule. The aim is to retain $H/N$ while making the kernel nilpotent.

Start with $H_0=H$, $N_0=N$. At step $i$ choose the least prime for which $N_i$ has a nonnormal Sylow subgroup $P$, stop if there is none, and add $R_P$. The group recursion is
$$
                  H_{i+1}=N_{H_i}(P),\qquad N_{i+1}=N_{N_i}(P).
$$
This is the nilpotent supplement procedure of [Hajiaghayi and JafariRaviz, Appendix A.3](https://hexagonmath.org/pdf/2612.06414v1#page=36). The added relation realizes each new group as the full group of the augmented structure, by Section 1.

Inductively $N_i=H_i\cap N$ and $H_iN=H$. Indeed for any $g\in H_i$ one can follow $g$ by a member of $N_i$ conjugating $gPg^{-1}$ back to $P$. Correcting the generators this way and adjoining generators for $N_{i+1}$ gives generators of $H_{i+1}$, since the corrected generators still cover the quotient by $N_i$. The normalizer algorithm is used inside $N_i$ where $P$ is Sylow. Each nonterminal step now at least halves $|N_i|$.

Comparisons still conjugate the current kernels, by the intersection formula. The comparison correction of Section 2 may always be chosen inside the current target kernel. Thus every original comparison survives up to postcomposition by an element of the original target $N$. This yields the claimed relative version, including preservation of all original actions on which $N$ acts trivially.

## 4. Separating the primary actions

Here we detail an optional further reduction for any bounded-arity structure with given full nilpotent group $G$. It uses shared labels that are fixed pointwise by the full group but can be permuted in comparisons between inputs. The primary pieces must agree on the correspondence of those labels.

Let $G=\prod_p P_p$ be the product of its Sylow subgroups, over primes dividing its order. A discrepancy in orders between two inputs gives immediate nonisomorphism. Use labels for point orbits $O$ and for $G$-orbits $C$ on tuples of each arity used by the structure. Record the ordered endpoint orbits of $C$ and all relation memberships on it. For each prime form
$$
                  O_p=O\Big/\prod_{q\ne p}P_q.
$$
Keep these as actual sets of points with links to their label $O$ and with separate prime sorts. The original $O$ is the Cartesian product of the $O_p$. Indeed a point stabilizer splits across the primary subgroups because each primary component of its elements is a power of the element. The transitive coset description gives the product bijection. With trivial group and no primes use the empty product of size one.

For each tuple orbit $C$ record, at prime $p$, all the tuples in its projection $C_p$ on the corresponding $p$-coordinates, with incidence to its label. The orbit $C$ is the product of these projections since the primary actions are independent. Thus a comparison of labels and primary pieces induces a comparison of the original by taking products. Conversely every original comparison determines all label and primary maps, since it transports every Sylow subgroup. These operations are inverse. In fact all original point maps determine the label images by the orbit records and determine the primary coordinate maps by the surjective projections. This includes the singleton case, where the point-orbit label suffices.

A primary group $P_p$ acts faithfully on the union of the $O_p$, since a kernel element there fixes every point in the original domain. With all labels fixed the group on that piece is **exactly** $P_p$. Indeed the given action preserves the records. Any extra action fixing the labels would extend by identities elsewhere to an original automorphism, whose action on that primary domain comes from $P_p$. Globally the labels are automatically fixed by automorphisms because the original group fixes its own orbits. The argument is a decomposition with shared labels, and does not allow separate existential choices of their images at each prime.

## 5. Consequences for unambiguous verification

For each $\mathcal C$ among $\mathsf P,\mathsf{NP},\mathsf{UP}$, the following are equivalent.

1. General graph nonisomorphism belongs to $\mathcal C$.
2. Graph nonisomorphism on two graphs with nilpotent automorphism groups belongs to promise-$\mathcal C$, with **no groups supplied**.
3. The problem in item 2 with both full groups supplied by generators belongs to promise-$\mathcal C$.

The first two implications follow by restriction. For the reverse apply Section 2 to general nonisomorphism with both full groups supplied, then use the [maximum-orbit equivalence](MaximumOrbits.md). In particular the proof in $\mathsf{UP}$ uses a deterministic construction on each promised comparison. Different valid Sylow choices never appear as different guessed words.

An equivalent **total** problem is testing that a supplied $H$ is nilpotent and is the full group of a given graph. To see necessity under item 1, test nilpotence directly and use the maximum-orbit result for fullness. Conversely on the promised pair in item 3 with groups $A,B$, join each graph to a new root with a common special color and take the disjoint union of these two rooted components. The supplied group $A\times B$ acting separately is nilpotent. It is the full group exactly when the inputs are nonisomorphic. The unique color encoding of Section 2 preserves this test. On isomorphic inputs the supplied group has index two, so even this gap suffices for the reverse implication.

By the same maximum-orbit equivalence, item 3 for $\mathsf{UP}$ would imply both GI and GNI in $\mathsf{UP}$. The converse asserted here uses GNI. This reduction does not establish a negative verifier for the remaining nilpotent case, which includes rigid comparisons.
