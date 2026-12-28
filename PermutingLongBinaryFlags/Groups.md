# Permutation restrictions on graphs and binary flag tensors

An isomorphism of two coloured graphs may have to belong to a prescribed permutation group on just one marked set. The graph outside that set can have arbitrary symmetries. We give a polynomial-time reduction to ordinary graph isomorphism (GI) when the prescribed group has nonabelian composition factors of bounded order. This includes **all solvable groups**, without a bound on their primes or derived length. The reduction returns the projected transporter coset.

We apply the result to binary trilinear forms with unordered completely flagged blocks. On one set of blocks the triangular matrix groups are arbitrary and the block permutations satisfy the group bound. On the other blocks the permutations are arbitrary and the matrix choices admit the local graph constructions specified below. A single simultaneous comparison must work across the two sets. The proof uses ordered tuples of block names to carry the large matrix groups through the comparison.

We also give a separate restriction criterion allowing large alternating factors. It uses a chain of subgroups inside an action already represented by a graph. None of the results requires canonizing the input graphs.

## 1. Groups and colour comparisons

For a fixed integer $a\ge 1$ let $\mathcal B_a$ be the class of finite groups whose nonabelian composition factors have order at most $a$. There is no bound on the abelian factors. This class is closed under subgroups, quotients and extensions. For subgroups intersect a composition series with the subgroup. Each resulting factor embeds in the corresponding original factor, and one can refine the intersected series. For quotients take images. For extensions concatenate series. In particular finite direct products and wreath products of groups in the class stay in the class.

The proofs through Section 4 use only these closure properties and a uniform order bound on the primitive permutation groups in the class. By [Babai, Cameron and Pálfy, *On the orders of primitive groups with restricted nonabelian composition factors*](https://www.sciencedirect.com/science/article/pii/0021869382903234), there is a constant $q=q(a)$ such that every primitive permutation group in $\mathcal B_a$ of degree $m\ge2$ has order at most $m^q$. Thus, except for the membership test below, one may also use the following broader promise through Section 4. Among the **simple sections** of the group, alternating groups have bounded degree and finite simple classical groups have bounded dimension. A section is a quotient of a subgroup. This promise is hereditary. For extension closure, if $N\trianglelefteq G$ and $U/V$ is a simple section of $G$, then the image of $U\cap N$ in $U/V$ is either the whole section or trivial. In the former case the section comes from $N$, and in the latter it comes from $G/N$. The same primitive order theorem applies.

We use permutation groups by generators. Order, membership and generators of point stabilizers are polynomial-time operations by the Furst–Hopcroft–Luks algorithms, reviewed in [Luks, *Isomorphism of graphs of bounded valence can be tested in polynomial time*, Lemma 1.2](https://ix.cs.uoregon.edu/~luks/iso.pdf#page=4). Products in a stabilizer chain can retain representatives in a group mapping onto the permutation group, by performing the same multiplications and inversions there.

**Colour transporter.** We give the needed form of the orbit and block recursion of [Luks, Sections 2–3](https://doi.org/10.1016/0022-0000%2882%2990009-5), using the primitive order bound. In any class as above, given a group $H$ acting on a finite domain, one can find the entire coset taking one colouring to another in polynomial time. This means deciding emptiness and otherwise returning one transporter and generators of the source stabilizer. Elements of $H$ may carry extra actions, so the kernel on the domain must be retained.

If there is at most one point, test equality and keep the whole group on success. For an intransitive action, align one orbit, then use its colour stabilizer to align the rest. More explicitly, after finding a transporter $h$ on an invariant subset, pull the target on its complement back by $h$ and solve there under the source stabilizer of the first part. Multiply the answer on the left by $h$. Failure on either subset gives failure on the union.

For a transitive domain of size $n>1$, take a maximal proper invariant equivalence relation. Starting with equality, try merging two distinct classes and closing under the generators and equivalence. Accept any merge that leaves more than one class until none exists. Any strictly coarser proper invariant equivalence would allow another such merge. The induced group on the $m$ classes is primitive and has order at most $m^q$. Enumerate this image with representatives by orbit traversal on the group itself. For its kernel use the products $t_{gx}^{-1}gt_x$, with $g$ ranging over generators and inverses, $x$ over the image and $t_x$ a lift of $x$. These generate by telescoping, with $t_1=1$.

Try every coset of the kernel. Pull the target back by its representative, and carry out the intransitive procedure successively on the $m$ classes, each of size $n/m$. If there is a successful representative with completed transporter $h_0$, retain the source colour stabilizer in the kernel and adjoin $h_0^{-1}h$ for one completed transporter $h$ per successful coset. All transporters in one coset differ on the right by the kernel stabilizer. This proves correctness, including the full action kernel. There are at most $m^{q+1}$ calls of size $n/m$. Together with additive splits in the intransitive case this gives polynomially many calls, by induction with an exponent greater than $q+2$. All lists can be shortened at every step by the procedure in Section 3.

## 2. A forest for a prescribed group

**Theorem 1.** Let $P\le\operatorname{Sym}(\Omega)$ be in $\mathcal B_a$. For two graphs with a distinguished sort identified on both sides with $\Omega$, one can compute the coset of isomorphisms projected to this sort and restricted to $P$, using polynomial time and a GI oracle. An empty answer is permitted. The same holds for a prescribed coset by first changing coordinates on one side. The graphs can also be coloured structures with ordered incidences encoded as graphs.

**Proof.** Construct one rooted tree per orbit of $P$, with its leaves identified with that orbit. Mark the roots individually. On a nonsingleton orbit use the primitive partition from Section 1 for the children of the root. Choose one child, recursively build its tree under its setwise stabilizer, and transport this tree to all siblings by chosen elements of the parent group. The child stabilizer acts transitively there, since any element carrying one of its points to another fixes the child setwise. The transports ensure that the construction is preserved by the whole parent group. Carry all decorations of a subtree along in these transports.

At a node with children numbered $1,\ldots,m$ temporarily, let $B$ be the primitive group on them. Attach one row for every $b\in B$. A row has one port of role $i$ to child $b(i)$ for each $i$. Attach each row to its parent node. The port roles are fixed, and neither the rows nor the children are given their temporary numbers as names. The induced permutations of these children preserving the rows are exactly $B$, since a permutation $u$ sends the row set to $uB$. When a subtree is copied, the numbering and rows are copied together. There are linearly many tree nodes and the number of ports at a node is at most $m^{q+1}$.

The induced group $W$ of this decorated forest contains $P$. It belongs to $\mathcal B_a$. At a node its action on the children lies in $B$ and the kernel embeds, on leaves, in the product of the subtree actions. Induct from the leaves and use the distinguished roots. This argument permits independent extra automorphisms of the subtrees.

Attach the same decorated forest to both graphs, sharing precisely the leaves with the marked sort. Preserve all original relations and use separate roles for the added structure. GI decides isomorphism and successive individualizations give a witness. Trying each possible next point image while fixing preceding points gives transversals of the point stabilizer chain of the automorphism group, by completing successful trials to witnesses. This takes polynomially many queries. Restriction to $\Omega$ gives the empty set or a coset $hJ$ with $h\in W$ and $J\le W$.

All required isomorphisms survived the attachment. To impose the exact restriction, act by $P\times J$ on $\Omega^2$ and transport the diagonal to

$$
 \{(hy,y): y\in\Omega\}.
$$

This two-colour test is precisely $pj^{-1}=h$ with $p\in P$ and $j\in J$. Both groups lie in the required class. The source stabilizer projects to $P\cap J$, so the first components give exactly the desired intersection $P\cap hJ$. This proves the theorem. $\square$

**Recognizing the hypothesis.** For fixed $a$ one can test membership in $\mathcal B_a$ during the tree construction. Stop with failure if a primitive image has order exceeding the fixed bound $m^q$. Otherwise list that image and find its composition factors explicitly. For instance, try normal closures of nonidentity elements until finding a proper nontrivial one, then recurse on that subgroup and the quotient. If none exists the group is simple. With multiplication tables this is polynomial in the listed order. Reject if any nonabelian factor is too large. Each primitive image is a section of $P$, proving necessity. Conversely, if all pass then $P\le W\in\mathcal B_a$ by the same tree argument. For the broader simple-section promise in Section 1 the reduction holds on the promise, without a recognition claim.

Only the permutation group on the marked sort is restricted. In particular the graph used for the GI queries can have arbitrarily large alternating groups acting on the other vertices.

## 3. Matrix groups attached to a permutation domain

Let $D$ be a set of coloured names and $P$ a group in $\mathcal B_a$ permuting them within colours. Each $v\in D$ has a group $U_v$ of upper unitriangular matrices over $\mathbb F_2$, specified by generators depending only on its colour. Work with

$$
 R=\prod_{v\in D} U_v,\qquad L=R\rtimes P .
$$

Write an element as $(x,p)$ with the matrices indexed by **destination** names. Thus $(y,q)(x,p)=(y\,q(x),qp)$ where $q(x)_{qv}=x_v$. Since $R$ is a $2$-group, $L$ lies in $\mathcal B_a$. There need be no complete flag preserved by $L$ on the whole sum of the spaces.

**Shortening lists.** In $L$ take the chain fixing the names one by one, followed inside $R$ by requiring zero successively in strictly upper positions, ordered by increasing distance from the diagonal, with ties fixed. Once earlier entries vanish the current entry adds under multiplication. The point steps have index at most $|D|$ and the bit steps at most two. In each step store at most one element per nontrivial left coset of the next subgroup within the current one. To process a generator, skip trivial cosets. At an occupied nontrivial coset multiply on the left by the inverse of its stored element and continue. At a fresh nontrivial coset store the remainder. The relevant cosets are identified by a point image or a bit. All original elements are products of stored ones and each stored one is in the group generated by the original list. This suffices for shortening, with at most

$$
 |D|^2+\sum_{v\in D}\binom{\dim V_v}{2}
$$

entries, where $V_v$ is the space at $v$. The same argument works for pure permutation lists. In particular the colour recursion keeps the actual elements of $L$ even if its action on the current domain has a large kernel.

For each type $\tau$ prescribe an ordered list of at most three name colours and a subgroup $M_\tau$ of the corresponding product of matrix groups. Let $\mathbf i$ be an ordered tuple of distinct names of these colours, and write $x_{\mathbf i}$ for the corresponding subtuple of $x$. Consider an explicit multiset of labels

$$
 (\tau,\mathbf i,X),\qquad X=lM_\tau .
$$

The coset is given by a representative in that product. The action is

$$
 (x,p)(\tau,\mathbf i,X)=(\tau,p\mathbf i,x_{p\mathbf i}X).
 \tag{1}
$$

Empty name tuples are permitted with the trivial product.

**Multiset comparison.** One can find the full transporter coset between two such multisets, including generators of the stabilizer in $L$, in polynomial time.

To prove this, for each type let $J_j$ be the subgroup of its matrix product zero at the first $j$ positions in the bit order above. These groups are normal. Conjugation preserves the entries at the first possibly nonzero distance from the diagonal, by direct multiplication. The chain

$$
 J_j M_\tau
$$

therefore consists of subgroups and has successive indices at most two. For the index bound use $J_jM_\tau=J_j(J_{j+1}M_\tau)$ and $[J_j:J_{j+1}]\le 2$. Attach the tree of left cosets along this chain at every root $(\tau,\mathbf i)$. Each child is obtained by multiplying a parent representative on the right by a representative for $J_j/J_{j+1}$ and then identifying duplicates. The groups, representatives and equality tests are available by the triangular bit procedure. Namely, on a subgroup fixing the earlier bits the next bit is a homomorphism. Its kernel uses the same representative products as in Section 1. To test membership in any matrix subgroup one can similarly prescribe the bits of a left translate of the identity, retaining a transporter at each step. These are the operations of Section 1 of *Local refinement and a graph reduction for binary complete flags*.

The roots are polynomial in number since the tuples have length at most three. The rest of the trees are implicit. Give each node the count of input labels descending from it. First align the root counts under $L$ by the colour transporter. After each successful level move the whole first multiset by the selected transporter. Keep the full stabilizer of the now common counts, conjugating the source stabilizer as necessary. It permutes all children of occupied parents, including children with zero count. This domain has size at most twice the input multiplicity. Formula (1) also acts on these nodes, so each generator gives a permutation computable by coset comparison. Align the child counts under the retained group and repeat, leaving terminal nodes unchanged at later levels. Any element matching the next counts must match the preceding ones, which are their sums. Hence this procedure discards no transporter. At the end the two multisets agree and the retained group is their full stabilizer. The depth is bounded by the number of matrix entries. This proves the assertion.

## 4. The application to triples

Consider explicit trilinear forms over $\mathbb F_2$ with three ordered modes, each split into unordered blocks of equal dimension within that mode. A complete flag is given in each block. An isomorphism permutes the blocks within each mode and preserves the flags. Let $N$ be the sum of the dimensions. Use the coloured base, current frames and groups of *Local refinement and a graph reduction for binary complete flags*, Sections 1–3. The base records the block and nonzero piece incidences and their colours. At a block $v$ the remaining comparison matrix in the current frame belongs to a group $U_v$ determined by the colour. Every true comparison obeys these restrictions. One may also start with the original flags and full triangular groups.

**Theorem 2.** Select a union $D$ of block colours by a fixed polynomial-time rule. Assume that the action of the base automorphism group on $D$ belongs to $\mathcal B_a$. At each active block outside $D$ assume one of the following, with common fixed constants $b,c,t$.

* There is an explicit $U_v$-invariant spanning set chosen from the colour, of size at most $(N+2)^b$. Its points in each flag subspace span that subspace, and its linear dependencies are generated by dependencies of support at most $t$.
* A rule on the colour produces a subgroup of $U_v$ of index at most $(N+2)^b$ and nilpotency class at most $c$.

The rules and explicit data must be polynomial-time available. Then comparison admits a deterministic polynomial-time Turing reduction to GI. The same holds with the broader group promise of Section 1. More generally one can restrict the requested comparisons on $D$ to a supplied coset of a colour-preserving group in the class. This suffices for unrestricted decision whenever that coset contains a viable restriction on every yes-instance.

**Proof.** Use GI to align the two bases, rejecting on failure, and compute generators for the resulting image $P$ on $D$ by individualization. In the supplied coset version use the given bijection to identify the $D$ coordinates and impose the given group $P$, retaining the original base test. We may ignore inactive names of dimension zero in the matrix product, keeping their permutation coordinates. The membership test of Section 2 checks the $\mathcal B_a$ condition when needed.

We describe how to replace triangularization of the full direct sums in *Unbounded triangular groups with restricted block permutations*. The following preliminary steps are the ones in Section 2 of that note.

1. At a block with the spanning set, represent its points with flag heights and incidence records of nonempty zero sums of size at most $t$. A point isomorphism preserves the entire space of dependencies and induces a linear map preserving the flag. Conversely every element of $U_v$ acts on these points. Substitute all point choices for the corresponding arguments of every incident piece. Equality after all substitutions is sufficient by multilinearity, even if a point isomorphism allows additional flag maps.
2. For the other blocks outside $D$, use the left cosets $p_X A_v$ of the available bounded-class group as cells, with a variable $u_X\in A_v$ per cell. A matching of cells specifies the bijection $p_X a\mapsto p'_{X'}u_Xa$. Enforce commutation with right multiplication by the generators of $U_v$. This forces a single left translation on the whole group. On a pair of cells the graph of right multiplication by $s$ is given by $a s b^{-1}=p_X^{-1}p_Y$. Its solutions are empty or a left coset of the stabilizer of $s$ under the two-sided action of $A_v^2$. Use the coset constraints of Section 4.2 of *Local refinement and a graph reduction for binary complete flags*. At each occurrence take every tuple of incident cells and apply the inverse cell representatives to the corresponding arguments by the left action on forms. The adjusted arguments now transform by the cell variables.

Preserve the original base, and link each resulting occurrence to its original piece, chosen points and cells. Keep zero forms and scalars as well. The expansion is polynomial because each piece has three arguments. At an occurrence $e$ let $\mathbf i$ be the tuple of its names in $D$, ordered by mode. Its form $S_e$ has a comparison group

$$
 U_{\mathbf i}\times G,\qquad U_{\mathbf i}=\prod_{v\in\mathbf i} U_v ,
$$

where $G$ is the product of the remaining cell groups in their fixed argument order. For $(x,p)\in L$ and the tuple $u_e$ of cell movements the required equations are

$$
 \mathbf i'=p\mathbf i,\qquad
 (x_{p\mathbf i},u_e)\cdot S_e=S'_{e'} .
 \tag{2}
$$

The forms are written on standard coordinates of the indicated colours. In particular permuting the block names does not permute any entries inside these standard tables. This distinction allows arbitrary groups $P$ in the stated class.

Canonize $S_e$ under $U_{\mathbf i}\times G$ by triangular substitution on its table in lexicographic order, as in Section 1 of *Local refinement and a graph reduction for binary complete flags*. For each next bit the stabilizer of the processed prefix acts by translations, so one can choose the least attainable bit and pass to the binary kernel. Include the resulting table $F$ and all ordered argument types in the type $\tau$ of $e$, without the individual names in $D$. Write

$$
 S_e=r_e\cdot F,\qquad H=\operatorname{Stab}_{U_{\mathbf i}\times G}(F),
 \quad M=\operatorname{pr}_1 H,\quad J=\operatorname{pr}_2 H,
 \quad K=\{k:(1,k)\in H\}.
$$

These groups depend only on the type and $K\trianglelefteq J$. Project $r_eH$ to its first factor to obtain $X_e$, a left coset of $M$. The multiset of $(\tau,\mathbf i,X_e)$ must be transported by (1). Apply Section 3. On success move the whole first structure by the resulting element of $L$, relabelling the $D$ incidences and transforming the forms with it. This is an invertible change of coordinates. The remaining common movement must belong to the full stabilizer $W\le L$ of the aligned multiset.

**Keeping the joint conditions.** Call a distinct occupied triple $s=(\tau,\mathbf i,X)$ a site. Use a common representative $t_s\in X$ on both sides. For each occurrence at $s$ let

$$
 z_e K=\{g\in G:(t_s,g)\cdot F=S_e\}.
$$

For $\lambda=(x,p)\in W$ and $s'=\lambda s$ define $b(\lambda,s)K$ by

$$
 (t_{s'}^{-1}x_{p\mathbf i}t_s,\ b(\lambda,s))\in H.
 \tag{3}
$$

The first component belongs to $M$ by (1), so the second runs through exactly one coset of $K$ in $J$. One obtains representatives by prescribing the first-factor entries of a matrix in $H$ successively. This also gives generators of the kernel $K$. Equation (2), given the site matching, is exactly

$$
 u_e z_e K=z'_{e'} b(\lambda,s)K .
 \tag{4}
$$

Indeed, $(t_{s'},z'_{e'})^{-1}(x_{p\mathbf i},u_e)(t_s,z_e)$ must belong to $H$. The destination convention in Section 3 gives, by multiplication in $H$,

$$
 b(\mu\lambda,s)K=b(\mu,\lambda s)b(\lambda,s)K.
 \tag{5}
$$

Give each site a variable in $J$ and link it to its occurrences. With the constraint subgroup

$$
 E=\{(a,b)\in G\times J:b^{-1}a\in K\},
$$

use the label $(z_e,1)E$. Translation by $(u_e,b)$ carries this label to $(z'_{e'},1)E$ precisely when (4) holds with $b$ in place of $b(\lambda,s)$. Generators of $E$ are $(k,1)$ and $(j,j)$ on generators of $K$ and $J$, since $K$ is normal in $J$. This uses only groups of class at most $c$.

Apply the graph construction in *Representing coset constraints by graphs in bounded nilpotency class*, Theorem 1 and Section 5, including the right multiplication tests. We recall the precise lifting property needed here. Each variable of group $J$ has a cover $\rho:\widehat J\to J$. The cover is a subgroup of a product of small $2$-groups whose orders have polynomially bounded sum. It acts faithfully by separate regular translations on those factors. The graph has designated points for these actions. On mapping a variable to another variable of its type, the designated bijection is given by an element of $\widehat J$. Every simultaneous solution on the variables extends for **every** choice of lifts, because each constraint is pulled back by the full inverse image. Generators of the cover and of $\rho^{-1}(K)$ and lifts of elements are available by the matrix operations in that construction.

Take as marked sort $\Omega$ all names of $D$, all sites, and the designated points of the site covers. For each generator $\lambda$ of the **full** $W$, use its name and site permutations and, from $s$ to $\lambda s$, any lift in the cover of $b(\lambda,s)$. Adjoin independent translations by generators of $\rho^{-1}(K)$ at each site. The permutation group $Q$ generated on $\Omega$ is exactly the set of allowed simultaneous movements. Indeed (5) shows that every word works for the corresponding movement of $W$. Conversely a word for that movement gives the desired shifts up to independent elements of $\rho^{-1}(K)$, all of which are available. This includes movements fixing the sites but inducing nontrivial translations.

The image of $Q$ on names and sites is an image of $W$ and the kernel embeds in the product of the site covers. Thus $Q\in\mathcal B_a$. Theorem 1 imposes precisely this group on the marked sort. An accepted graph matching now supplies one $\lambda$ accounting for every shift in (4), hence a simultaneous solution of (2). Undoing the cell and spanning-set constructions yields the desired flag comparison. Conversely any permitted flag comparison passes the multiset test and yields the designated shifts, so lifts to an accepted graph isomorphism. This proves Theorem 2. $\square$

**Consequences.** The theorem includes any number of colour classes of size three on $D$, and even classes of unbounded size with a solvable base action. No bound is required on the solvable radical. The class with the unrestricted outside blocks retains GI hardness, by taking $D$ empty and encoding the vertex-edge incidence matrix of a simple graph on line blocks with a singleton third mode. An extra zero column handles empty edge sets. The support determines the graph, with the empty vertex case handled separately.

If all blocks lie in $D$ and a permitted block permutation group is supplied in $\mathcal B_a$, the comparison with this restriction takes ordinary polynomial time without GI. Use the original frames, the full triangular groups and the nonzero pieces, with the supplied permutations respecting the format. There is exactly one piece over each occupied ordered triple, with no outside cell or point choices. The equality of a pair of projected transporter cosets, after the movement in (1), is then the full comparison of the two pieces because $G=1$. The multiset transporter in Section 3 already solves the simultaneous problem.

## 5. Restrictions retaining large alternating groups

The next result concerns the graph comparison itself. There is no bound on the composition factors of its ambient action. It also applies to a tensor reduction whenever the preceding steps already produce such a graph and a remaining group restriction.

**Theorem 3.** Suppose the projected isomorphism coset on a marked sort is contained in a supplied permutation group $W$. One may first attach a common auxiliary graph inducing $W$ on that sort, provided the desired group lies in $W$. Given a chain by generators

$$
 W=W_0\ge W_1\ge\cdots\ge W_l=P
$$

of polynomial total description length, one can restrict the projected coset to $P$ with polynomial work after the initial GI queries, if each step $V\le H$ has one of the following forms.

1. $V$ is normal in $H$.
2. $V$ has polynomially many conjugates under $H$.
3. There exists $N\trianglelefteq H$ with $N\le V$ and $H/N\in\mathcal B_a$.

In the third case neither $N$ nor a permutation representation of $H/N$ need be supplied. Moreover if a chain using only steps 1 and 3 exists, the algorithm can find one. This includes subnormal $P$ with no fixed bound on its defect.

**Proof.** We maintain the current coset $hJ\subseteq H$ explicitly. It suffices to decide whether a coset $gB\subseteq H$ meets $V$, for arbitrary $B\le H$. Indeed, order the points and take the standard chain $B_i$ fixing the first $i$ points. The child cosets of $gB_i$ are $gtB_{i+1}$ with $t$ running over a transversal of $B_i/B_{i+1}$. There are at most as many as points. Follow successful children to recover a witness. To generate $J\cap V$, perform this search for every child of each $J_i$ along the identity branch. Successful witnesses are transversals in the point chain of $J\cap V$. With one witness $w\in hJ\cap V$ the next coset is $w(J\cap V)$. Thus every stage does polynomial work on the *current* generators and need never call earlier stages again.

In the normal case,

$$
 gB\cap V\ne\varnothing
 \quad\Longleftrightarrow\quad g\in VB=\langle V,B\rangle .
$$

This is ordinary membership. In the second case enumerate the conjugates by traversal under the generators of $H$, checking equality of generated groups by membership in both directions. The stabilizer of $V$ in this action is $N_H(V)$, available by the usual orbit representatives. First restrict to this normalizer by testing transporter of the one point $V$ in the conjugation action. Then restrict to $V$ by the normal case.

In the third case we show how to find and use $N$ in Sections 5.1 and 5.2. We give the chain algorithm in Section 5.3.

### 5.1. Finding the smallest kernel

Define $R_a(H)$ to be the smallest normal subgroup with quotient in $\mathcal B_a$. It exists since the intersection of such kernels gives a quotient embedded in the product of the quotients. Thus step 3 is possible exactly when $R_a(H)\le V$.

For a permutation group $T$ put

$$
 D_a(T)=T'\cap
 \bigcap_{\psi:T\twoheadrightarrow S}\ker\psi ,
$$

where the intersection uses all nonabelian simple groups $S$ of order at most $a$. This is characteristic and $T/D_a(T)$ embeds in the product of an abelian group and the indicated simple images. Starting at $H$, iterate $D_a$ until stable. The final group $R$ is normal in $H$ with $H/R\in\mathcal B_a$ by extension closure. It has no nontrivial quotient in that class, since such a quotient would map onto a cyclic simple group or one of the indicated $S$. Its image in $H/R_a(H)$ must therefore be trivial. This proves $R=R_a(H)$. For $a=1$ this is just the terminal group of the derived series.

Here are polynomial-time details for fixed $a$. Compute $T'$ by the normal closure of commutators of generators. Normal closure uses repeated adjunction of conjugates by generators and inverse generators until closed, testing membership to detect growth. Every strict enlargement at least doubles the order. Use [Luks, *Computing the Composition Factors of a Permutation Group in Polynomial Time*](https://ix.cs.uoregon.edu/~luks/compfac.pdf) to obtain generators along a composition series. The target multiplication tables $S$ can be fixed in advance, since $a$ is constant.

For a fixed $S$, list all epimorphisms to $S$ along the series, from the trivial group upwards. At $U\trianglelefteq Y$ with $Y/U$ simple, the restriction of an epimorphism $Y\to S$ to $U$ is either trivial or onto. In the trivial case the map factors through an isomorphism $Y/U\to S$. Only when the orders match do we need to enumerate this quotient and the constant number of bijections to test. In the other case let $\psi:U\to S$ be the known restriction. An extension must send each generator $y$ of $Y$ to an element $s_y$ satisfying

$$
 \psi(yuy^{-1})=s_y\psi(u)s_y^{-1}
$$

on the generators $u$ of $U$. At most one choice works since $\psi$ is onto and $S$ has trivial centre. If all choices exist they give an extension. Indeed the same conjugation equation then holds for all $u$ and for words in the $y$. A word giving the identity in $Y$ has image centralizing $S$, hence trivial. On $U$ the assigned map agrees with $\psi$ by the same uniqueness. Evaluation on arbitrary elements uses products retained along a stabilizer chain.

Consequently each step adds at most a constant number of maps and each old map has at most one continuation. The series length is at most $\log_2 |T|$, polynomial in the permutation degree. For each resulting map restrict the current subgroup of $T'$ to its kernel by enumerating the constant-size image and using the representative products of Section 1. This computes $D_a(T)$ in polynomial time. Its iteration has at most $\log_2 |H|$ strict decreases.

### 5.2. Lifting a quotient without representing it faithfully

Take $N=R_a(H)\le V$. We construct $C\le H$ with $CN=H$ and $C\cap N$ nilpotent. This gives $C\in\mathcal B_a$ because $C/(C\cap N)\cong H/N$. The group $C$ acts on the original points.

Start with $C=H$. At a current step compute $T=C\cap N$ by the normal-case procedure, since $N\trianglelefteq H$. For each prime dividing $|T|$ find a Sylow subgroup of $T$ and test whether it is normal there. The primes are at most the permutation degree. We use the deterministic algorithms for constructing and conjugating Sylow subgroups in [Kantor, *Sylow’s theorem in polynomial time*](https://www.sciencedirect.com/science/article/pii/0022000085900522). If all tests pass, $T$ is a direct product of its Sylow subgroups and we are done.

Otherwise choose a nonnormal Sylow subgroup $S$ of $T$. For every generator $g$ of $C$ the group $gSg^{-1}$ is also Sylow in $T$, since $T\trianglelefteq C$. Find $t_g\in T$ carrying it back to $S$ by conjugation. Replace $C$ by the group generated by the $t_g g$. Its image in $H/N$ is unchanged. It lies in $N_C(S)$ for the old $C$, a proper subgroup since even $T$ fails to normalize $S$. Thus the process takes at most $\log_2 |H|$ strict decreases. This is a constructive use of the Frattini argument.

Write $Z=C\cap N$. To find a lift $c_x\in C$ of $xN$ for $x\in H$, take the group generated by $(n,1)$ for generators of $N$ and $(c,c)$ for generators of $C$. Its projection onto the first component is all of $H$, and every element $(x,y)$ in it satisfies $xN=yN$. Retain the second components in a point stabilizer chain on the first component to get $c_x$. For $B\le H$ use

$$
 \widehat B=\langle Z,c_b:b\text{ a generator of } B\rangle ,
$$

the full preimage of $BN/N$ in $C$. Define $\widehat V$ similarly. Now

$$
 gB\cap V\ne\varnothing
 \quad\Longleftrightarrow\quad
 c_g\widehat B\cap\widehat V\ne\varnothing .
$$

Both sides test intersection in the same quotient and $V$ contains $N$. The right side is a diagonal colour comparison as in Theorem 1, entirely inside $\mathcal B_a$. This proves the required decision test.

### 5.3. Finding a chain

Start with $H=W$. Until $H=P$, replace $H$ by either of

$$
 \langle P^H\rangle,\qquad \langle P,R_a(H)\rangle
$$

whenever that choice gives a proper subgroup. The first is the normal closure of $P$ and the second gives step 3. If neither is proper, no chain of these two kinds can start. Indeed any proper first step containing $P$ must contain one of the indicated groups. Conversely any witnessing chain restricts to every intermediate subgroup containing $P$ by intersection. Normality is preserved, and for a quotient step the restricted quotient by the intersected kernel embeds in the old quotient. Delete repetitions. Hence either strict choice preserves the existence of a chain. The number of strict steps is at most $\log_2|W|$. This completes the proof of Theorem 3. $\square$

The test can also use the group returned by the GI oracle. For $hJ\cap P$ first check $h\in\langle P,J\rangle$, which is necessary. In this smaller ambient group either $P$ or $J$ may be subnormal. In the latter case solve $h^{-1}P\cap J$ and multiply the result by $h$ on the left. More generally, if the normal closure of either subgroup is proper, restrict the opposite coset to that normal closure and continue inside it. Interchanging the roles uses exactly the same left multiplication. Every such strict decrease reduces the ambient order by a factor of at least two.

For example the relation partitioning $2m$ points into $m$ pairs induces the group $\mathbb F_2^m\rtimes S_m$. Fix temporary orientations of the pairs on the common coordinate set. Require the parity of the number of flipped pairs to agree with the sign of the permutation of the pairs. This is a normal restriction, since the sum of the flip bits and the sign bit are both homomorphisms. It still projects onto $S_m$, even for arbitrarily large $m$. The same method permits several successive global parity or alternating-group restrictions.

These tests do not justify an arbitrary intersection of two generated permutation groups. In particular a local subgroup requirement at every one of many interchangeable sites need not give a subnormal subgroup of the ambient wreath product. For Theorem 2, arbitrary nonabelian factors in the action on the difficult blocks would also leave the preliminary multiset comparison in Section 3 to be solved.
