# Prescribed maps on the orbitals of a nilpotent group

Let $A\le\operatorname{Sym}(\Omega)$ be a finite nilpotent permutation group given by generators. Its **orbitals** are its orbits on ordered pairs of points, including pairs with equal entries. Its 2-closure $\overline A$ is the group of permutations preserving each orbital individually.

**Theorem.** The group $\overline A$ is nilpotent and generators for it can be computed in deterministic polynomial time. More generally, suppose a partition of $(\Omega')^2$ is given with a prescribed bijection $\rho$ from the orbitals of $A$ to its classes. One can compute in deterministic polynomial time the entire coset of bijections $f\colon\Omega\to\Omega'$ satisfying

$$
                         (f\times f)(R)=\rho(R)
                         \qquad\text{for every orbital } R,
$$

including detecting the empty answer. No group on $\Omega'$ needs to be given.

The polynomial 2-closure calculation also follows from [Ponomarenko and Vasil'ev on supersolvable groups](https://arxiv.org/abs/1912.10217). We give a direct argument for nilpotent groups, including the construction for a prescribed map. Finding a suitable orbital permutation when none is prescribed is a separate problem.

## 1. A tree with directed differences

For each vertex orbit $O=Ax$ construct a chain

$$
              A=A_0>A_1>\cdots>A_s=A_x
$$

with $A_{i+1}$ normal in $A_i$ of prime index $p_i$. To see the existence, build upwards. Every proper subgroup $U$ of a finite nilpotent group is properly contained in its normalizer. Indeed the first term of the upper central series not contained in $U$ normalizes $U$, since the preceding term lies in $U$. Adjoin a lift of a prime-order element in $N_A(U)/U$. The enlarged group has $U$ as a normal subgroup of prime index.

This is also a polynomial construction. Each current $U$ contains $A_x$ and has at most $|O|$ left cosets. Traverse them by generators using subgroup membership. Test representatives for normalizing $U$ by conjugating generators and testing membership, which suffices by equality of orders. The normalizing cosets give $N_A(U)/U$. Orders in this quotient can be tested by successive powers. All steps use ordinary [permutation group operations](../NilpotentGroupRecognition/Recognition.md#the-table-and-its-cost) and there are at most $\log_2|O|$ strict steps.

Identify $O$ with the left cosets of $A_x$ by $aA_x\mapsto ax$. A node at depth $i$ is a left coset $aA_i$, representing its subset of $O$. Its children are the cosets of $A_{i+1}$ that it contains. Choose $u_i\in A_i$ generating $A_i/A_{i+1}$. At a node choose one representative $a$ and label the children by

$$
                    a u_i^j A_{i+1}\quad(j\in\mathbb F_{p_i}).
$$

Changing the representative adds a common offset to the labels. More generally every element of $A$ carrying one parent to another acts on these child labels by a translation, since the two choices of representative differ by right multiplication by a member of $A_i$. All nodes and labels are explicit from the coset traversals. A singleton orbit has just its root.

On an ordered pair of distinct points of $O$ record the depth $i$ of its last common node and the difference of the child labels there, second minus first. This difference is nonzero. Use a separate diagonal value. The data are constant on each orbital of $A$ in $O^2$, by the translation property.

A permutation of $O$ preserves this record exactly when it respects the tree and acts by translations on the children at every node. In fact the relations of sharing a node at each depth are read from the recorded depth, treating equal points as sharing every level. Within a parent, preserving all child differences forces the child map to have the form $j\mapsto j+b$. Conversely these local conditions preserve every first unequal difference.

Write $T_O$ for the resulting tree group. Translations are allowed independently at all nodes. Generate it by applying a generating translation at one node at a time, keeping the descendant label strings unchanged and fixing all leaves outside that node. These maps generate by first matching the root action and then proceeding down the subtrees. Along a path the product of the child group orders is

$$
                             \prod_{i=0}^{s-1} p_i=|O|.
$$

In particular, if $A$ is a $p$-group, then $T_O$ is a $p$-group by the successive tree levels.

## 2. Nilpotence of the 2-closure

The diagonal orbitals force every member of $\overline A$ to preserve each $O$. When $A$ is a $p$-group the preceding argument embeds $\overline A$ in the product of the $p$-groups $T_O$. Thus $\overline A$ is a $p$-group.

For general nilpotent $A$, the tree in Section 1 can use different primes at different depths. To prove nilpotence we separate the Sylow coordinates. Write $A=\prod_p P_p$, and let $O_p$ be the set of orbits on $O$ of the product of all the factors other than $P_p$. Then the map carrying a point to its containing block in each of these partitions gives a bijection

$$
                           O\simeq\prod_{p\mid |O|}O_p .
$$

Indeed $A_x$ is the product of its intersections with the Sylow factors because all prime components of an element are powers of it. The map is therefore the ordinary product decomposition of the coset set $A/A_x$. The induced action on $O_p$ is that of $P_p$ alone.

Each equivalence relation of being in the same block of $O_p$ is a union of orbitals of $A$, by normality of the product defining the partition. Each orbital of the induced action on $O_p$, pulled back to $O^2$, is also a union of orbitals by equivariance. Hence $\overline A$ acts on $O_p$ through the 2-closure of the induced $p$-group, which is a $p$-group by the preceding case. The product of all these coordinate actions over the vertex orbits is faithful. Thus $\overline A$ embeds in a direct product of finite $p$-groups at the respective primes and is nilpotent.

## 3. Transporting a prescribed orbital map

Compute the source orbitals by generator traversal on ordered pairs. Require equal point counts and an actual bijection of the class lists. For each orbit $O$ the diagonal orbital $\{(x,x):x\in O\}$ must map to the diagonal of a set $O'$ of the same size. Require that these sets partition $\Omega'$ and that each class in $O\times Q$ is assigned to a class in $O'\times Q'$ for all $O,Q$. These checks are necessary and polynomial. Empty sets are immediate.

On each $(O')^2$ give the assigned classes the records of their source classes from Section 1. We can reconstruct a target tree directly or reject if the records fail its requirements. For each depth $j$ from zero to $s$, declare two points equivalent if they coincide or if their common depth in the record is at least $j$. Require equivalence relations nested from the indiscrete to the discrete partition. At depth $i<s$ require each parent to have $p_i$ children. For distinct children require a constant recorded difference in $\mathbb F_{p_i}$ on the ordered rectangle between them, at recorded depth $i$. Label one child zero and label every other by the difference from this child. Require that these labels are bijective onto $\mathbb F_{p_i}$ and that every ordered difference is the difference of the resulting labels. Each test is necessary, since a true comparison transports the source tree and all its differences.

If the checks succeed, match the two trees recursively using equal child labels. This gives one bijection $f_0$ respecting the coarse records on every orbit. The full set of maps respecting those records and the prescribed orbit destinations is precisely

$$
                              f_0\prod_O T_O .
$$

Indeed comparing any other such bijection with $f_0$ gives a permutation preserving the source records. This initial coset may still include maps taking some orbital to a wrong class.

## 4. Imposing the exact classes

Give each source pair its orbital as a color, and each target pair the inverse image under $\rho$ of its class. In the initial coset impose these colors one ordered rectangle $O\times Q$ at a time. The source group fixes every vertex orbit setwise. For a rectangle, graft the tree of $Q$ below every leaf of the tree of $O$. Its leaves are precisely the ordered pairs of that rectangle. Use the actual action on pairs, also when $Q=O$. It respects the tree and the child actions of node stabilizers are subgroups of the translation groups from Section 1. The product of child action bounds along any path is at most $|O||Q|$.

For detail, at a node use a coset $fU$ with $U$ a source subgroup stabilizing that node and $f$ specifying its target. Enumerate the image of $U$ on the children by traversal with representatives and Schreier generators for the kernel. In each image choice impose the child subtree conditions successively in the kernel coset. The kernel fixes every child setwise. At a leaf compare its label with the label of its image. On returning to the parent, combine the successful cosets. On an invariant source domain the solution set is empty or a coset of the source label stabilizer, since any two solutions differ by an element of that stabilizer. Thus one representative, the successful source subgroups and the relative representatives generate exactly the answer. Combine successes before continuing to the next constraint.

Keep generators on the original point set and shorten the lists by permutation membership after each operation. The number of visits to any node during one rectangle test is at most the product of the bounds at its ancestors. Hence each tree of polynomial size takes polynomial time, and there are only polynomially many rectangles. This is the [ordered-pair tree procedure](../NilpotentGroupRecognition/Graded.md#5-imposing-the-graph-relations) with translations as child actions.

The final maps are precisely those realizing $\rho$. If one exists, all are obtained from it by composing on the right with $\overline A$. Using the identity assignment on the source orbitals therefore computes generators of $\overline A$. This proves the theorem.
