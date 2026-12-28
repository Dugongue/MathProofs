# Unbounded triangular groups with restricted block permutations

We give a deterministic polynomial-time Turing reduction to graph isomorphism (GI). One set of blocks can carry arbitrarily large triangular groups of arbitrary nilpotency class. Only the **permutations on this set** have a group restriction. The other blocks can have unrestricted permutations. We keep simultaneous constraints between the two sets.

Use the notation, radical removal and refinement of [Graph](Graph.md) for binary trilinear forms with unordered completely flagged blocks. The resulting coloured base includes the original block and piece incidence, with dictionaries and types. Any true comparison induces a base isomorphism. At each vertex $v$ the remaining matrix variable lies in the group $P_v$ determined by its colour, acting in the current frame. Let $N$ denote the original total dimension.

**Theorem 1.** Select a union $D$ of block colours by a fixed polynomial-time rule. Assume the following.

1. The image of the colour-preserving automorphism group of the base on the blocks in $D$ is a $2$-group.
2. Each other block passes one of the two tests of [Graph](Graph.md), with fixed bounds. These are an explicit invariant spanning set with short generating dependencies, or an available polynomial-index subgroup of fixed nilpotency class.

Then the comparison reduces to GI in deterministic polynomial time with an oracle. Both conditions can also be checked with that oracle, for the specified rule. One may take all colours that fail both tests as $D$. No bound is imposed on the number, dimension or internal nilpotency class of the blocks in $D$.

For instance, all remaining difficult vertices may be distinguished individually by their colours, or be grouped in colour classes of size two. There can be arbitrarily many such pairs. More generally the base can restrict their permutations by relations. The test uses an overgroup of the necessary permutations which can be read before solving the tensor problem.

**Corollary 2.** With one arbitrary complete flag in the first mode and only lines in the other modes, the problem is GI-equivalent under deterministic polynomial-time Turing reductions. The same GI upper reduction works with one arbitrarily long flag in each of two modes and arbitrarily many line blocks in the last mode.

For the first assertion put the unique first block in $D$. Lines pass the explicit test. For the lower bound take the first block to be a line too, and encode the vertex-edge incidence matrix of a simple graph on the other two block sets. An extra zero column handles graphs with no edges. The empty vertex case can be handled separately. In the second assertion take both unique blocks in $D$.

## 1. A permutation restriction that a GI oracle can enforce

**Lemma 3.** Let two coloured graphs or bounded-arity structures have a distinguished sort with the same coordinate set $\Omega$. Given a permutation $2$-group $P$ on $\Omega$ by generators, one can test by polynomially many GI queries whether some isomorphism acts on that sort by a member of $P$. This works for a specified coset too, by changing coordinates on one side.

**Proof.** Build a rooted binary forest on the leaves $\Omega$ preserved by $P$. Take one tree per orbit and distinguish its root individually. In a transitive orbit of size greater than one take a maximal proper invariant equivalence relation. It can be found by successive merges and orbit closure of pairs. The primitive action on its classes has degree two by the central involution argument in Section 2 of [Graph](Graph.md). Recurse inside one class under its setwise stabilizer, an index-two subgroup, and copy the tree to the other class by any interchanging element. This is a preserved tree since the class stabilizer preserves the first tree. The full group $W$ induced by forest automorphisms fixing the roots is a $2$-group by successive binary swaps. The construction takes polynomial time using ordinary permutation stabilizer operations.

Attach the same forest to the distinguished points of both inputs, using fresh roles for all internal nodes and parent edges. Every required isomorphism extends. Now the images on $\Omega$ of all isomorphisms of these enlarged graphs form either the empty set or a coset $hJ$ inside $W$. Use GI for existence and then to find one isomorphism by successively pinning point images with matching colours. Obtain generators for the source automorphism group by the corresponding point stabilizer chain. At each level try every next point image, completing the successful trials to witnesses. These give the necessary transversals, and their restrictions give generators for $J$. All of this uses polynomially many GI queries and the usual incidence conversion for bounded-arity relations.

Finally test $P\cap hJ\ne\varnothing$. Under $P\times J$ on $\Omega^2$ take the diagonal to the graph $\{(h y,y):y\in\Omega\}$. This is possible precisely if $p j^{-1}=h$ for some $p\in P$, $j\in J$. It is a two-colour transporter in a $2$-group. The two-part recursion of [Graph](Graph.md), Section 2, finds canonical colours and transporters in polynomial time. For the permutation-group bookkeeping, lists can be shortened by the orbit and stabilizer chain procedure of [Elimination](Elimination.md), Section 4. Alternatively triangularize the binary permutation matrices as in the next section. Both arguments retain products as witnesses. $\square$

We use the fact that the projected group **after attaching the forest** is a $2$-group. Merely computing a coset of arbitrary projected graph isomorphisms and intersecting it with $P$ would require a different justification.

## 2. Putting the unrestricted matrices together

Test the two bases for isomorphism by GI. On failure reject. Otherwise use one base isomorphism to put the source and target $D$ coordinates in correspondence and compute the target base automorphism image $P$ on $D$ by the same generator procedure. Its order can be obtained by multiplying successive orbit sizes. Every possible comparison now uses a permutation on $D$ in $P$. Keep the base throughout, since the permutations outside $D$ must match the incidences with those inside it.

On the direct sums of the $D$ spaces in each mode take the joint group

$$
 L=\left(\prod_{v\in D}P_v\right)\rtimes P.
$$

This is a $2$-group with explicit generators respecting the mode decomposition. Use the same coordinates on both sides. We may include the permutation matrices on the formal block names to record the permutation projection even for empty spaces. Over the binary field any such group can be triangularized in polynomial time in each mode. In any nonzero quotient a common nonzero fixed vector exists by orbit parity. Find one by solving the generator equations, and repeat in the quotient to construct a complete invariant flag. Use the same chosen bases on both sides.

We describe the preparation of the other blocks in some detail.

* At an explicit spanning set use the points and the short dependency relations of Section 4.1 of [Graph](Graph.md). Substitute each choice of points into each affected piece. The point bijections must induce true flag maps, and agreement on all substitutions implies agreement on the piece by multilinearity.
* At each remaining block outside $D$ use the cells of Section 4.2 of [Graph](Graph.md). Thus the group at a cell is the available class-at-most-$c$ subgroup $A_v$ for a common constant $c$. Include the coset tests for right multiplication. For each affected piece keep a form for every tuple of incident cells, applying the inverse of the corresponding cell representatives to the form by the left action. If a comparison uses $x_v p_X=p'_{X'}u_X$, the adjusted forms transform by $u_X$ at that argument. Conversely the right multiplication tests force the single map $x_v$ on the original vertex, and matching these adjusted forms gives the original test. There are at most three incident cells in each tuple.

At each occurrence extend every argument in $D$ to the sum of the $D$ blocks of that mode, by projection to its actual block. Thus the form is zero off its indicated blocks in those arguments. The group $L$ now acts on **the same ambient spaces** at every occurrence with that pattern of arguments. Keep the occurrence linked to the original base piece and to its selected cells and points. Actual names of blocks in $D$ are linked by incidence and are not fixed colours. Even if a substitution makes a zero form, keep the incidence. There are polynomially many occurrences of polynomial total length.

We are left with base matching and a list of forms $S_e$ with prescribed roles. For each type there is a product $G$ of at most three cell groups, acting on the other remaining arguments. Write $u_e$ for the tuple of the chosen cell movements there. The requirements on matched occurrences are

$$
 (\lambda,u_e)\cdot S_e=S'_{e'},\qquad \lambda\in L .
 \tag{1}
$$

The same $\lambda$ is used everywhere, and its permutation on $D$ must equal the base matching there. The extra cell constraints already have the format of [Cubes](Cubes.md). An absent argument group is trivial. One may treat a form with no remaining arguments as a scalar.


## 3. The remaining action on small groups

For each occurrence canonize $S_e$ under $L\times G$. Use the binary triangular procedure of [Graph](Graph.md), Section 1. Add the canonical form $F$ to the occurrence type $\tau$ and put

$$
 H=\operatorname{Stab}_{L\times G}(F),\qquad
 M=\operatorname{pr}_L H,\quad J=\operatorname{pr}_G H,\quad
 K=\{k:(1,k)\in H\}.
$$

In particular $K\trianglelefteq J\le G$. These groups depend only on the type. Obtain $K$ by clearing the $L$ coordinates. Write $S_e=r_e\cdot F$ and project its full transporter coset $r_eH$ to $L$. This gives a left coset $X_e$ of $M$.

Canonize the multiset of all $(\tau,X_e)$ by the common left action of $L$, using the binary coset-tree lemma of [Graph](Graph.md), Section 2. A necessary condition is agreement of the canonical multisets. Apply the selected transporter on each side to **all** its forms and relabel its $D$ block names and incidences by the corresponding permutation. These coordinate changes preserve the problem, since they are in $L$ and they relabel the underlying structures along with the forms. Let $W\le L$ be the full stabilizer of the now common multiset. Any remaining $\lambda$ must be in $W$.

Call a distinct occupied pair $(\tau,X)$ a site. A site has only one name even if many occurrences project to it. Keep one vertex per site with its type and links to its occurrences. For each site use a common representative $t_X\in X$ in the two structures, suppressing $\tau$ in the notation. At an occurrence at $X$ the rest of the information is the coset

$$
 z_e K=\{g:(t_X,g)\cdot F=S_e\}\subseteq G.
$$

It is obtained by lifting $t_X$ into the adjusted transporter coset. For $\lambda\in W$ put $X'=\lambda X$ and choose $b_X\in J$ satisfying

$$
 (t_{X'}^{-1}\lambda t_X,b_X)\in H.
 \tag{2}
$$

This condition specifies exactly one coset $b_XK$. All these lifts are computed by triangular bit kernels with words retained, as in [Cubes](Cubes.md), Section 5.

Now (1) for the matched occurrence at $X'$ is exactly

$$
 u_e z_e K=z'_{e'} b_X K.
 \tag{3}
$$

Indeed $(t_{X'},z'_{e'})^{-1}(\lambda,u_e)(t_X,z_e)$ must belong to $H$. In particular all occurrences at a single site use the **same** $b_X$. For a given $\lambda$, changing its lift by any element of $K$ leaves (3) unchanged.

Use a variable with group $J$ at the site, and the existing cell variables at each incident occurrence. The constraint subgroup in $G\times J$ is

$$
 E=\{(a,b): b^{-1}a\in K,\ b\in J\}.
$$

It is generated by $(k,1)$ and $(j,j)$ on generators for $K$ and $J$, since $K$ is normal in $J$. Use the label $(z_e,1)E$. Translating it by $(u_e,b_X)$ gives the other label precisely under (3). All groups in these constraints are now of class at most $c$. The remaining task is to restrict the site permutations and shifts to those coming from a common $\lambda$, while retaining the prescribed action on the original names in $D$.

## 4. Enforcing one common lift

Apply Theorem 1 of [Cubes](Cubes.md) to the small-group constraints, keeping the base and site incidences. In the construction of that theorem, each site variable has a covering group $\rho:\widehat J\to J$ which acts faithfully on a polynomial number of designated points, by separate left translations on its small factors. The type fixes the list of these factors and their coordinates. A graph isomorphism on these points has one translation in $\widehat J$ as it carries a site to another of the same type. Its image under $\rho$ is the site movement in (3). **Every** lift of a given movement works, since the constraint groups were pulled back by the full inverse images. The internal auxiliary vertices of the coset constructions need not have prescribed images.

Take the distinguished sort $\Omega$ to consist of the original $D$ names, the site vertices and all these designated site points. Use a unary mark in addition to the existing roles. The two copies have a common coordinate set. For each generator $\lambda$ of $W$ include a permutation on this sort given by its action on $D$, its action on the sites, and any lift to $\widehat J$ of the corresponding $b_X$ from (2) at each site, acting from the source site to its target. Add the independent left translations by generators of $\rho^{-1}(K)$ at each site. These generators are available by the kernel and lifting operations of [Cubes](Cubes.md). Use the generators of the full $W$, since even elements fixing every site can require nontrivial translations.

The resulting permutation group consists exactly of the allowed combinations on $\Omega$. To see this, (2) for two successive elements $\lambda,\mu$ composes by multiplication in $H$, giving

$$
 b(\mu\lambda,X)K=b(\mu,\lambda X)b(\lambda,X)K .
$$

Inverses follow too. Thus every word gives an allowed combination. Conversely, write a desired $\lambda$ as a word. The designated movements for this word differ from any prescribed lifts for $\lambda$ only by the independent inverse images of $K$. These can be supplied by the extra generators. The group is a $2$-group, since its action on the names and the sites together is an image of $W$, and the kernel embeds in the product of the site covering groups.

Apply Lemma 3 on $\Omega$. A true comparison acts by an allowed permutation and supplies the compatible coset translations at all occurrences, so it lifts to the graph. In the converse direction an accepted graph isomorphism supplies one $\lambda$ accounting for all designated movements and one set of cell movements satisfying (3). Consequently (1) holds for every occurrence. Undoing the projections, cell choices and frame changes gives the original comparison. This proves Theorem 1. $\square$

The $2$-group assumption is needed only for the residual action on $D$ in this proof. In particular the test on one long block and two sets of lines works without any sparsity requirement on the resulting linear relations. If viable base permutations exchange many difficult blocks through larger groups, the binary forest and triangularization arguments need not apply. The proof gives no unrestricted reduction to GI in that case.
