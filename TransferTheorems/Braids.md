# Free subgroups of the pure four-strand braid group with identical finite images

These informal proofs combine the [four-strand embedding](../IdentityAndGroupProblemsAreUndecidableInFourStrandBraids/Proof.md), [fixed subgroup membership](../ArtinSubgroupMembershipIsDecidableExactlyForCoherentGroups/Proof.md) and the universal equivalence viewpoint of [ordinary isomorphism](../ManinGanzOrdinaryIsomorphism/Ordinary.md). The geometric isomorphism theorem is unnecessary here. We use [I. Kazachkov, Proposition 4.1, Sections 4.5–4.6 and the line description in Proposition 6.1](https://arxiv.org/abs/2611.37215).

Finite images always refer to homomorphisms from the ambient group. A computably enumerable equivalence relation is universal if every such relation on natural numbers reduces to it by a computable map preserving and reflecting equivalence.

## 1. A free product with universal equality of subgroups

There are a fixed finite free basis $A$ of a subgroup $U$ in the pure braid group $PB_4$, fixed pure braids $b,e$, and computable nonnegative integers $n_i$ with the following properties. Write

$$
x_i=b^{n_i} e b^{-n_i},\qquad K_i=\langle U,x_i\rangle.
$$

Equality of the $K_i$ is a universal computably enumerable equivalence relation $E$. Choose one index from each class, forming a transversal $T$. Then

$$
\langle U,x_i:i\in\mathbb N\rangle
= U * \mathop{*}_{i\in T}\langle x_i\rangle
$$

internally, with infinite cyclic factors. Within a class the $x_i$ are conjugate under $U$. Moreover every class of $E$ is many-one complete among computably enumerable sets, and no two distinct classes can be separated by a computable set.

**Choice of relation.** On the even numbers partition effectively into columns and take the equivalence closure of the pairs enumerated by machine number $j$ on column $j$. This is universal and includes infinitely many classes. Reserve the odd numbers for two disjoint computably indexed arrays of fresh children. Assign each child a code larger than all its parent indices using a pairing code with a tag.

For each $i,t$ attach the first child $(i,t)$ to $i$ if machine $t$ halts on its own index. For each $i,j,t$ attach the second child $(i,j,t)$ to $i$ if machine $t$ on $t$ outputs zero, and to $j$ if it outputs one. Take equivalence closure. The added edges form descending parent pointers when followed from child to parent. Every vertex reaches a unique root, either even or an unattached odd number. Thus only the even-root classes are further identified by the column relation. The first array gives completeness of each class. A computable separator of two distinct classes would, by the second array, separate the diagonal output-zero and output-one sets. A machine outputting one on that separating set and zero outside contradicts its own diagonal value.

**Deterministic mergers.** Let $E_t$ be equivalence closure after $t$ enumeration steps, starting with equality. From input $i$ run forever, starting at checkpoint $(0,i)$ and updating

$$
(t,a)\longmapsto(t+1,\min [a]_{E_{t+1}}).
$$

Finite-stage minima are computable because only finitely many edges have appeared. Use a deterministic counter machine with a separate checkpoint state and scratch registers cleared on return. Such machines implement finite algorithms by coding tape stacks in a fixed base and using repeated addition and division with remainder. At stage $t$ the representative is the minimum of the original input class at that stage. Two computations meet exactly for equivalent inputs. Any meeting leads to a common future checkpoint, and once a pair is enumerated its checkpoints agree. No run from an input cycles since its stage increases without bound.

Encode state $s$ and registers $r_l$ by $s+M\prod_l p_l^{r_l}$ with $M$ states and distinct primes beginning at two. Thus $n_i=s_0+M2^i$ with input in the first register. As in Section 2 of the braid source, an increment sends $s+Mk$ to $s'+Mpk$, a decrement sends $s+Mpk$ to $s'+Mk$, and a zero branch preserves the multiplier on each nonzero residue modulo $p$ while changing state. This gives finitely many progression rules on all integers with disjoint domains. Jumps just change state.

In a partial functional graph two vertices are in the same undirected component exactly when their forward orbits intersect. Intersection is transitive since two meeting points on the middle orbit are ordered by time. Each component meeting an input is a tree, counting loops and parallel edges as cycles. Any finite undirected cycle would have to be directed by the outdegree bound, and the input orbit would then eventually cycle.

**From trees to free factors.** Use the path right-angled Artin group $P$ on $a,b,c,d$ with consecutive generators commuting, and $L=\langle a,d\rangle$. Adjoin $e$ centralizing $L$, giving the pentagon group $G$. Kazachkov's Proposition 4.1 gives a fixed free subgroup $U\le P$ with a finite basis $A$ such that $Ub^nL=Ub^mL$ exactly for connected indices.

We need an extension of the terminal-vertex argument. For every input index $n=n_i$ one has $U\cap b^n L b^{-n}=1$. In the cited covering complex every reduced path in letters $a,d$ returning to $Ub^n$ lies in the constructed subcomplex. Its relevant lines are the $a$-lines and $d$-lines indexed by integers. The two lines of each index meet at the auxiliary vertex, and an extra intersection joins the source $a$-line to the target $d$-line for each rule instance. These are precisely the intersections described in the proof of Proposition 6.1. The incidence graph contracts along the auxiliary matching to the progression graph. Over a tree it is a tree, since splitting a vertex into two joined vertices preserves acyclicity. The union of these lines has no reduced closed path. Every finite path lies in a finite subtree of lines, and attaching one line at a single point preserves the tree property. This proves the intersection assertion without requiring a terminal state.

The presentation gives $G=F(P/L)\rtimes P$, with a free generator for each left coset and the permutation action of $P$. Send the generator at $gL$ to $geg^{-1}$ and conversely send $e$ to the generator at $L$. The centralizing relations make these inverse maps. The selected cosets have free $U$-orbits by the intersection assertion. They have the same orbit precisely on an $E$-class. The free group on their union, extended by $U$, is the displayed free product. Indeed each generator in the orbit of a representative is uniquely indexed by a conjugating element of $U$, so sending it to that conjugate in the abstract free product gives an inverse. This also proves equality of subgroups exactly on classes.

Finally use the embedding of the pentagon group into $PB_4$ from Section 5 of the braid source. On a sphere with five marked points the curves enclosing consecutive pairs have pentagonal disjointness graph. Sufficiently high common powers of their twists embed the right-angled group by Koberda's theorem. Removing a disk around one marked point away from the twist supports lifts the twists to pure braids, and capping recovers the embedding. All choices are fixed finite words.

## 2. Universal Nielsen equivalence inside one profinite orbit

Consider the ordered tuples $(A,x_i)$, with the same order on $A$ throughout. All are free bases of their generated subgroups. Nielsen equivalence on this sequence is universal, yet every pair is Nielsen equivalent after mapping to any finite quotient. In fact a single element of the closure of $U$ in the profinite completion conjugates the last entry of either chosen tuple to the last entry of the other.

**Proof.** Nielsen moves permute entries, invert entries or multiply one by another. They preserve the generated subgroup. Conversely conjugating the last generator by any word in the preceding generators is a composition of these moves. Section 1 therefore gives exactly $E$.

For any fixed homomorphism $\phi$ to a finite group, the $\phi(U)$-conjugacy orbit of $\phi(x_i)$ is a computable function of $i$. The images of the fixed generators can be hardcoded and the orbit enumerated in the finite multiplication table. This function is constant on each class. If it differed between two classes, the preimage of one value would computably separate them. Hence it is constant everywhere. In particular every $\phi(K_i)$ is the same subgroup.

For a chosen pair impose the conjugacy condition in each finite quotient on the compact closure of $U$. These are closed conditions. Every finite list is satisfied by an element of $U$ by taking the product quotient image. Compactness gives a simultaneous conjugator. This last statement concerns conjugation of the final entry alone.

## 3. Equality versus trivial intersection for conjugate free subgroups

There exists a fixed finitely generated free $H\le PB_4$ and a computable sequence of conjugates $H_j$ such that all have identical images in every finite quotient of $PB_4$. The equality set $H_j=H$ is computably enumerable complete. In every negative case $H\cap H_j=1$ and the natural map $H*H_j\to PB_4$ is injective.

**Proof.** Fix any $i$, take $H=K_i$ and put $H_j=x_j H x_j^{-1}$. The common image result gives $\phi(x_j)\in\phi(H)$, proving the finite-image assertion. If $i\,E\,j$ the conjugator already lies in $H$. Otherwise Section 1 gives the internal free product $H*\langle x_j\rangle$. In this product every alternating word of nonidentity elements of $H$ and its indicated conjugate remains nontrivial after expanding the conjugates, by reduced normal form. This proves the free product assertion and the dichotomy. Completeness follows from the fixed-class property.

Thus even with explicit equal-rank free bases and a supplied conjugator, testing nontrivial intersection on this family is computably enumerable complete. The intersection of the ambient profinite closures can equal the whole common closure while the discrete intersection is trivial.

## 4. The exact finite difference hierarchy for free rank

For each fixed $r\ge1$ consider groups specified by the fixed list $A$ and $r+1$ additional entries from the sequence, with repetitions allowed. Starting with the upper bound $|A|+r+1$, ask whether its excess over the actual free rank is odd. This decision set on index tuples is complete under computable many-one reductions for sets admitting a computable approximation starting at zero with at most $r$ changes per input. The generated subgroups all have the same image in every finite quotient of the ambient group.

**Proof.** By Section 1 the exact rank is $|A|$ plus the number of distinct $E$-classes represented. Enumerate the relation and merge indices when equality is witnessed. Starting from separate positions requires at most $r$ mergers, proving the upper bound. Common finite images follow from Section 2.

Given any such approximation, the predicates that at least $s$ changes have occurred on input $n$, for $1\le s\le r$, are uniformly computably enumerable. Make a relation on pairs $(n,s)$ for $0\le s\le r$ by joining $(n,s)$ to $(n,0)$ exactly when that predicate holds, for positive $s$, and taking equivalence closure. No other identifications occur among the remaining leaves. By universality reduce this relation to $E$. Output the $r+1$ reduced indices at $n$. The excess is precisely the number of changes, so parity gives the final bit. This proves completeness.
