# Recovering hidden orbits by point stabilizers

Let $K$ be the color-preserving automorphism group of a finite simple graph $X$ on $n$ vertices. The goal is one accepting word if $x,y$ are in the same orbit and none otherwise. When $x=y$ allow only the empty word. Otherwise a word must give actual membership in a common orbit of a verified subgroup of $K$. No generators of $K$ or orbit labels are input.

For any acting group make a graph on its nonsingleton orbits. Join two when the adjacency matrix between them is nonconstant. Call the connected component containing the orbit of $x$ the selected component when that orbit is nonsingleton. Between any orbit and a fixed point adjacency is constant.

## A group calculation used in the proof

Guess disjoint blocks of size at least two with $x,y$ together, and on each block $B$ a sorted list giving a transitive group $L_B$ of polynomial order. Use fixed polynomial bounds, canonical block order and unique encodings throughout. Check the group laws as permutation lists. Compute
$$
H=K\cap\prod_B L_B
$$
with all other points fixed. Start from the direct product. Impose colors, internal adjacency, adjacency to individual outside points, and the adjacency between each pair of blocks. For each test project the current group to one or two blocks. This image has polynomial order. List its elements with lifts and retain the ones preserving the specified data. Their lifts and the kernel generate the full preimage of the surviving subgroup. Kernels here are pointwise stabilizers of the selected blocks. Use standard [permutation group algorithms](https://arxiv.org/pdf/2002.06997#page=7) for stabilizers, generator reduction, orders and membership. This takes polynomial time and computes the exact intersection.

Require $H$ to be transitive on every guessed block, and the graph of nonconstant cross-adjacencies on those blocks to be connected. In particular the support $S$ of $H$ is precisely their union.

## Regular local actions

Assume the group induced by $K$ on each of its orbits is regular. This includes every abelian $K$ since a point stabilizer in a transitive abelian action fixes every point. The term [quasiregular](https://arxiv.org/abs/1801.01328) also describes such actions. The induced groups may be nonabelian. Let $\lambda$ be a polynomial-time labeling constant on true orbits, possibly constant everywhere.

**Theorem 1.** Each of the following is a separate sufficient promise for a polynomial-time unambiguous positive verifier.

1. In the selected component, distinct orbits of equal label have distinct point stabilizers in $K$.
2. All nonsingleton orbits have prime-power sizes. For each label and prime $p$, the nontrivial powers of $p$ occurring as orbit sizes with that label are all equal, without needing to be supplied. In the selected component the nonzero number of orbits with a specified label, point stabilizer and prime is always prime to that prime.
3. For each vertex there is a polynomial-time recognizable divisibility antichain of possible sizes in $\{2,\ldots,n\}$ containing its true orbit size whenever nonsingleton.

Use regular lists $L_B$, thus of order $|B|$. For $v\in S$ compute $H_v$ by a stabilizer algorithm and form the classes given by $(\lambda(v),H_v)$, testing equality of generated subgroups by mutual membership. On any true orbit all the $K_v$ are equal by regularity, so all the $H_v=H\cap K_v$ are equal. In particular $S$ is a union of true orbits. Each class is a union of true orbits and also of proposed blocks. Its proposed blocks all have size $a=[H:H_v]$. On each true orbit within it the image of $H$ is a subgroup of the regular local group, so $a$ divides that true orbit size.

In case 1 require exactly one proposed block per class. A class is then already contained in one true orbit and is a union of whole orbits. In case 2 require $a=p^i$ for some prime and $i\ge1$, and the number of proposed blocks in the class prime to $p$. All true orbit sizes within the class have the same value $p^j$ with $j\ge i$. The number of proposed blocks is a multiple of $p^{j-i}$, forcing equality. In case 3 check membership of each proposed size in the allowed set of each of its points. Divisibility again forces equality.

Now each block is a true orbit. Its list is forced since the transitive image of $H$ lies in two regular groups of order $|B|$, the listed group and the actual local group. Every crossing relation from the selection to an outside orbit is constant. Indeed $H$ fixes every outside vertex and acts transitively on each block, and $K$ transports any such outside vertex throughout its true orbit while preserving the block. Connectedness forces exactly the selected component.

Conversely restrict $K$ to the selected component and act trivially elsewhere. These are automorphisms since all crossing relations are constant, and they lie in the product of the true local groups. Thus the true guess passes the group and connectedness tests. For points in the component equality of the resulting $H$-stabilizers is equivalent to equality of $K$-stabilizers, by pulling back under restriction and using $H\le K$. Hence the corresponding class tests pass under each promise. This proves existence and uniqueness. If $x$ is fixed or $y$ is in another orbit, transitivity of the checked subgroup precludes acceptance.

For instance, take three separately colored pairs and a fourth color on four points indexed by $(i,j)\in\mathbb F_2^2$. Join each such point to the positions $i,j,i+j$ in the three pairs. The group consists precisely of translations of the plane with their induced actions on the pairs. For a flip of the first pair, the translations by $(1,0)$ and $(1,1)$ have different cycle partitions. The subgroup certificate is unique even with this freedom.

## Separating prime factors

Suppose the action on the true orbit of $x$ is regular and $K$ is nilpotent. Suppose each Sylow subgroup acts regularly on each of its own orbits after passing to the induced action. For each prime use one of the tests in Theorem 1, fixed in advance by a uniform rule, with the corresponding promises for that Sylow action in place of the full action. Labels may be chosen separately for each prime. Then there is an unambiguous positive verifier even when possible full orbit lengths divide one another. In particular one may prescribe, for each vertex and prime, just a single possible nontrivial Sylow orbit length while leaving open whether that prime acts there.

Guess the directed cycle $C$ through $x,y$ in that order, starting with $x$ immediately followed by $y$. If a transporter exists, regularity of the induced action at $x$ makes its action on the whole orbit unique. Write $\tau$ for succession on $C$ and $m=|C|$. For each $p\mid m$, let $\tau_p$ be the power whose exponent is one modulo the full $p$-part of $m$ and zero modulo the complementary factor. These permutations multiply to $\tau$. A true transporter has primary factors in the respective Sylows, inducing these powers, by the primary decomposition of its cyclic group.

Use Theorem 1 for $x,\tau_p(x)$, requiring every proposed local group to be a $p$-group. The computed intersection with $K$ then lies in its unique Sylow $P_p$. Conversely restricting $P_p$ to the selected component and fixing all other vertices gives a $p$-subgroup of $K$, hence still lies in $P_p$. Thus the same proof applies without knowing $P_p$. From each successful intersection deterministically choose an element realizing the required image of $x$ by orbit traversal. Require its restriction to $C$ to be $\tau_p$. For a true cycle this follows from regularity on $Kx$, since it agrees at $x$ with the true primary factor. Conversely the product of these elements realizes the guessed cycle, and therefore sends $x$ to $y$. Uniqueness follows first for the cycle and then for each component proof in increasing prime order.

## Repeated stabilizers

**Theorem 2.** Suppose $K$ is abelian. In the selected component assume at most a fixed $r$ orbits have any given pair of label and point stabilizer, and such orbits have identical adjacency to every individual point outside that component. Then there is also an unambiguous positive verifier. The second promise is automatic if that component covers the vertices.

Use the same construction and require at most $r$ proposed blocks per class. On $S$ compute the group $U$ preserving its induced colored graph and each class setwise, commuting with $H|_S$. In a class with $s\le r$ blocks of size $a$, an equivariant permutation is determined by its block permutation and the image of one point per block. There are at most $s!a^s$ choices. Propagate from the chosen points by the generators, checking consistency. From these local lists compute $U$ by the same projection method. Require every generator of $U$ to preserve each proposed block individually.

For any passing word $K|_S$ lies in $U$ by commutativity and invariance of the classes. Hence the blocks are whole true orbits. Conversely for the true guess, each map in $U$ extends by the identity outside the component. The equal-adjacency promise ensures this even when a class contains multiple orbits. Thus it preserves each true orbit. All remaining existence and uniqueness arguments follow as in Theorem 1.

## Minimal nonsolvable constituents

**Theorem 3.** Drop the regularity assumption. Let $D=K^{(\infty)}$ be the stable term of the derived series. Suppose $Dx=Kx$. On every nonsingleton $D$-orbit in its selected component suppose the induced group is nonsolvable, all its proper subgroups are solvable, and its order is at most $n^c$ for a fixed $c$. Then common orbit membership has an unambiguous positive verifier. Other components can have arbitrary actions.

Use the initial group calculation with the order bound $n^c$. Compute $R=H^{(\infty)}$ and require the image of $R$ on each proposed block to be exactly its list. Compute a derived subgroup by normally closing the commutators of generators, since the quotient killing these is abelian. Add missing conjugates until stable and shorten generating sets. Each strict enlargement or strict derived descent changes order by a factor of at least two, giving polynomial cost.

Now $R\le D$ is perfect. Its image on the true $D$-orbit of $x$ is nontrivial because $R$ moves $x$ to $y$. Every solvable perfect group is trivial. Thus the image must be the entire local group. This forces the first block and list. A neighboring proposed block has nonconstant adjacency to it and must belong to a neighboring true $D$-orbit, since it is an $R$-orbit in a different $D$-orbit. The same perfect-image argument applies there. Induction and the constant-crossing argument using $R,D$ force the exact component and lists.

Conversely the restriction of $D$ to its selected component extended by the identity is a perfect subgroup of the true guess's $H$, so lies in $R$. This gives every required local projection, and $Dx=Kx$ supplies the desired orbit. For example one can mix different transitive actions of $A_5$ in that component.

## What small orbit sizes can express

Even for elementary abelian automorphism groups with all orbit sizes in $\{1,2,4\}$, the problem can express a span test over $\mathbb F_2$ with rigid graph comparisons as inputs.

Let a binary matrix $M$ and target column $t$ be given. Column $i$ is active if a corresponding pair of connected rooted colored graphs with trivial rooted automorphism groups is isomorphic as rooted colored graphs. We construct a colored graph with two designated vertices in the same orbit exactly when the active columns span $t$.

Use a pair of equally colored points per binary variable, with a private color per pair. Its flip represents one. For column $i$ attach the two rooted graphs to the corresponding two points by edges to their roots, using the same private palette for the two graphs of that column. The pair can flip exactly for an active column. A chosen flip or identity has a unique extension by rooted rigidity.

For three distinct pairs representing $a,b,c$, impose $c=a+b$ on flips using four new points of one fresh color, indexed by $(u,v)$, joined respectively to positions $u,v,u+v$ in those pairs. Their neighborhoods force the unique extension of a valid triple of flips and forbid every invalid one. Tie copies by a matching, and force a zero by giving the two positions different colors. Implement each equation of
$$
Mz=tq
$$
by successive sums, with $z$ the column flips and $q$ a fresh pair. Use fresh copies for repeated positions. Each auxiliary sum is determined by its inputs. Thus the group maps bijectively under the flip homomorphism to the solution subspace with inactive coordinates zero. A vertex inside a rigid comparison has at most two possible images, and all other color roles have size at most four. The two points of $q$ share an orbit exactly when a solution has $q=1$, as asserted.

There is a positive certificate in this construction if the subspace of dependencies supported on the active columns is given correctly, or determined in polynomial time. All valid solutions with $q=1$ then form one coset of that subspace. Require the lexicographically least element of its coset by elimination, check the equations and certify only the active comparisons used in its support by their unique isomorphisms. No certificate about an unused comparison is needed. This last promise is separate from the structural theorems above.
