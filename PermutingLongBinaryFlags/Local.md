# Binary forests with unrestricted permutations of copies

Let $T$ be a rooted binary forest whose roots are individually distinguished. Put $W=\operatorname{Aut}(T)$, respecting any given vertex colours, and let $P\le W$ be specified by generators. We regard the leaves as distinguished points. The group $W$ is a $2$-group by successive child interchanges. To make a single tree we can join the roots by a fixed binary tree of individually distinguished vertices. This does not change either group. We use this convention when taking cuts.

Given $m$ identical copies, the desired group on their leaves is

$$
 P\wr S_m\ \le\ W\wr S_m .
$$

An ambient graph may have arbitrary relations involving leaves of different copies and additional vertices. We want to impose the displayed restriction on an isomorphism of ambient graphs without guessing the copy permutation. Throughout, $n$ is the total explicit input length, counting the copies and including the ambient graphs when present.

## 1. The groups at the cuts

For a vertex $v$ write $T_v$ for its descendant subtree including $v$, and write $P_{(S)}$ for pointwise fixation of $S$. Define

$$
 \begin{aligned}
 A_v&=\operatorname{Stab}_P(v)|_{T_v},\\
 K_v&=P_{(T\setminus T_v)}|_{T_v},\\
 Q_v&=A_v/K_v .
 \end{aligned}
$$

An element supported in $T_v$ fixes $v$. Conjugating such an element by the stabilizer of $v$ preserves its support condition, so $K_v\trianglelefteq A_v$. Equivalently

$$
 Q_v\simeq
 \operatorname{Stab}_P(v)\big/
 \big(P_{(T_v)}P_{(T\setminus T_v)}\big).
$$

The root and leaf quotients are trivial. The purpose of the other quotients is to record how much of a subtree action is prescribed by the action outside.

**Theorem 1.** Fix positive integers $b,c$. Suppose that in each vertex orbit one representative $v$ has a subgroup $B_v\le Q_v$, supplied by generators or by a deterministic polynomial-time rule, such that

$$
 [Q_v:B_v]\le(n+2)^b,\qquad \operatorname{class}(B_v)\le c.
$$

Then one can construct in deterministic polynomial time a graph with distinguished leaves on which its automorphism group induces exactly $P$. The analogous graph for $m$ copies induces exactly $P\wr S_m$. In particular the ambient comparison with this restriction reduces to a single ordinary GI comparison. There is no bound on the nilpotency class of $P$ itself. One may take $B_v=1$ for a quotient of polynomial order, and $B_v=Q_v$ for one of bounded class.

The generators for $B_v$ can be lifts in $A_v$. A common template is used for the copies on both sides, so all choices made while constructing the template can be shared. The construction needs no normality of $B_v$.

Starting with an arbitrary permutation $2$-group, one can first choose a preserved binary forest as in Lemma 3 of *Unbounded triangular groups with restricted block permutations*. On each nonsingleton orbit choose a maximal proper invariant equivalence, obtained by successive invariant merges. Its primitive quotient has degree two by the central involution argument. Recurse on one part under the index-two subgroup fixing the parts and transport that tree to the other part. The hypothesis of Theorem 1 refers to the chosen forest.

## 2. A local description with exact gluing

For each vertex orbit choose a representative $\bar v$. Choose $t_v\in P$ taking $\bar v$ to $v$. Let $q_{\bar v}$ denote the map from $\operatorname{Stab}_P(\bar v)$ to $Q_{\bar v}$. If $p\in P$ takes $v$ to $w$, its coordinate at $v$ is

$$
 d(p,v)=q_{\bar v}(t_w^{-1}p t_v).
$$

These coordinates multiply along successive maps. In particular if $p,p'$ both take $v$ to $w$, then

$$
 d(p,v)=d(p',v)
 \quad\Longleftrightarrow\quad
 (p^{-1}p')|_{T_v}\in K_v .
 \tag{1}
$$

Keep the tree, giving every vertex its orbit colour. At each nonleaf take the tuple of that vertex followed by **all** its children, including both orders for two children. Give these tuples their $P$-orbit colours too. All tuples of the same orbit have the same list of vertex orbits. Introduce one variable with group $Q_{\bar v}$ at $v$.

Consider a proposed orbit-colour-preserving tree automorphism $\pi$ and values $x_v\in Q_{\bar v}$. Require for every ordered tuple $s=(v_0,\ldots,v_j)$ that some $p_s\in P$ carries $s$ to $\pi s$ and satisfies $d(p_s,v_i)=x_{v_i}$ at all its positions. This has an ordinary left coset description. In each tuple orbit fix $s^*$ and for each $s$ choose $l_s\in P$ carrying $s^*$ to $s$. Write

$$
 D=\{(d(h,v_i^*))_i:h\in\operatorname{Stab}_P(s^*)\},
 \qquad r_s=(d(l_s,v_i^*))_i .
$$

Here $\operatorname{Stab}_P(s^*)$ fixes the ordered entries. The map on this stabilizer is a homomorphism, so $D$ is a subgroup of the ordered product of the relevant quotients. The requirement on $s$ is exactly

$$
 (x_{v_i})_i\,r_s D=r_{\pi s}D.
 \tag{2}
$$

Indeed the maps carrying $s$ to $\pi s$ are precisely $l_{\pi s} h l_s^{-1}$ as $h$ runs over that stabilizer.

**Gluing lemma.** A tree automorphism preserving these colours admits a simultaneous solution of (2) if and only if it lies in $P$.

**Proof.** A member of $P$ supplies its own coordinates everywhere. Conversely start with a witness for a root tuple. It agrees with $\pi$ on the children and has the prescribed coordinates there. Process nonleaves downwards. At an exposed vertex $v$ the current element $p\in P$ and a witness $p'$ for a tuple at $v$ both send $v$ to $\pi v$ with coordinate $x_v$. By (1) there exists $k\in P$ supported in $T_v$ agreeing on $T_v$ with $p^{-1}p'$. Replace $p$ by $pk$. This gives the restriction of $p'$ on $T_v$, hence the prescribed images and coordinates of the children.

To see explicitly why earlier coordinates persist, the coordinate at a vertex depends on the restriction to its subtree by (1). It is unchanged on disjoint subtrees. At each ancestor of $v$, the correction $k$ is itself supported in that ancestor's subtree, so (1) also leaves the ancestor coordinate unchanged. The images of all vertices outside $T_v$ are fixed by the correction on the source side. At the end one element of $P$ realizes $\pi$ throughout. A tree with no nonleaf is immediate. $\square$

## 3. Converting the quotient constraints to graphs

We give details because a quotient of a small permutation group in the sense of degree need not come with a small faithful permutation action of its own.

**Group operations.** All the stabilizers defining $A_v,K_v,D$ are obtained by fixing explicit vertices one at a time. Orbit transversals give generators for a point stabilizer by telescoping words. Restrictions to a subtree give the required images. To keep generator lists polynomial, a permutation $2$-group can be made upper unitriangular over $\mathbb F_2$ in its permutation representation. In each nonzero quotient of the vector space there is a nonzero common fixed vector by orbit parity. Solve for one and continue to obtain a complete invariant flag. Use common ordered bases for each type.

We use the elementary bit operations in Section 1 of *Local refinement and a graph reduction for binary complete flags*. In a unitriangular group, strictly upper entries in increasing distance from the diagonal give a sequence of binary kernels when preceding entries are zero. Lists are shortened by cancelling first nonzero positions and keeping one generator per new position. These operations also give membership, generators of a projection kernel and lifts through a projection by clearing the projected positions first. For two subgroups $U,V$ of a common unitriangular group, solving $uv^{-1}=a$ with $u\in U,v\in V$ is transport from $1$ under left and inverse right multiplication. Each next entry of the acted-on matrix is changed by a function of earlier entries and the acting pair. Thus the binary kernels solve this test and give the stabilizer at $1$, which projects to $U\cap V$. These methods apply in products, carrying lifts by the same multiplications throughout.

**Passing to the indicated subgroups.** For a variable of group $Q=A/K$ and chosen $B\le Q$, let $L\le A$ be the full inverse image of $B$. For each left coset $X=p_X B$ in $Q$ make one cell attached to the variable, with a variable of group $B$ at the cell. Enumerate the cells using the cosets of $L$ in $A$. Use no individual colours on the cells. Relative to a matching $X\mapsto X'$ of cells, a value $u_X\in B$ represents the bijection

$$
 p_X a\longmapsto p_{X'}u_X a\qquad (a\in B).
$$

This describes the effect on $Q$ without listing its elements. As in Section 4 of *Local refinement and a graph reduction for binary complete flags*, impose the graph of right multiplication by every ordered generator $s$ of $Q$. On cells $X,Y$ the relation is

$$
 a s b^{-1}=p_X^{-1}p_Y,\qquad (a,b)\in B^2 .
$$

Preservation makes the indicated bijection commute with these right multiplications, hence it is left translation by its value at $1$. Every left translation is allowed by these relations. Likewise for (2) restrict the subset $r_sD$ to every tuple of cells of the tuple's variables. In local cell coordinates this means

$$
 a\in \left(\prod_i B_i\right)\cap p^{-1}r_sD,\qquad
 p=(p_{X_i})_i .
$$

Carry every nonempty restriction as a coset constraint attached to its parent tuple or right multiplication test and the ordered cells. Empty restrictions match by absence. Matching all these restrictions by the cell translations is exactly matching the original subsets by the resulting left translations of the $Q$'s. A repeated cell uses the same translation.

Here are the computations with quotient representatives. In the second test lift $D$ to its full inverse image $\widetilde D$ in $\prod_i A_i$, using its lifted generators and all individual kernels. With any lifts of the remaining data the intersection upstairs is computed by the two-subgroup operation above for $\prod_i L_i$ and $\widetilde D$. If nonempty it is a left coset of $(\prod_i L_i)\cap\widetilde D$. This subgroup depends only on the type and contains $\prod_i K_i$. In the first test solve the exact equation with lifted $s,p_X,p_Y$ and $a,b\in L$. A solution modulo $K$ can always be made exact by changing $a$ on the left by an element of $K$. The full solution set modulo the kernel is therefore obtained by taking the exact solution coset and adjoining $K\times K$ to the exact stabilizer of $s$. That stabilizer is computed by the same triangular transport. In both tests we have lifts of the labels and generators of the subgroup independent of the label, using the same ordered choices within a type. The number of cells per variable is at most $(n+2)^b$ and each tuple involves at most three cells.

**Using bounded class in a quotient.** We now have only variables of group $B=L/K$ of class at most $c$. We use Theorem 1 of *Representing coset constraints by graphs in bounded nilpotency class*, with the quotient step of Section 4 of *Invertible pairings and closed walks*. We spell out how that step works here for arbitrary constraint subgroups.

For each ordered list of generators of $B$ take all subgroups on sets of at most $c$ of those generators. They are of polynomial order. Indeed the exponent divides a power of two at most twice the unitriangular dimension and a class-$c$ group on $c$ generators has at most $\sum_{i=1}^c c^i$ generators across all its lower central factors. Tabulate each small group by multiplying lifts and identifying equal elements modulo $K$. In the product of the tables form the group $R$ on the masked generators, each generator acting only in the coordinates whose sets contain its index. The corner lemma of the bounded-class construction gives a surjection $R\to B$ on these generators.

Represent $R$ by the separate regular actions of the small groups and triangularize as above. In $L\times R$ take the paired generators of the two presentations of $B$ and add $(k,1)$ on generators of $K$. This gives precisely the pairs with equal image in $B$, by generation in the second coordinate and the available first kernel. Clearing the first coordinate gives generators of $\ker(R\to B)$ in the second coordinate and lifts to $R$ of arbitrary specified elements of $B$. Lift every generator of a constraint subgroup separately in each coordinate, then add all individual kernels. These generate its full inverse image. Lift the label too. The test for translating the lifted label cosets is now equivalent to the original test in the quotients, for **any** lifts of the translating elements. Thus a single choice of lift per cell works at every incident constraint. The construction on products of small groups in Sections 4–5 of the bounded-class proof gives polynomial-size graphs enforcing exactly these constraints. All ordered descriptions used there are shared by matching types.

This gives a graph on the template inducing exactly $P$ on the original leaves by Section 2. Include a distinguished marker for the template and link all its parts to it by their local roles. With $m$ copies use $m$ exchangeable such markers. Every permitted map on each copy extends independently, and each isomorphism of the resulting graphs sends one whole copy to another. Keeping the ambient structure in its own sort and identifying the designated leaves imposes precisely $P\wr S_m$ on ambient isomorphisms. As usual bounded-arity relations use tuple vertices and position-coloured ports. Colours can be removed by attaching three pendant paths of lengths one, two and a colour-specific length at least three to each vertex. This completes the proof of Theorem 1.

## 4. Two group criteria

**Corollary 2.** Theorem 1 applies if $[W:P]$ is polynomially bounded, or if $P$ has bounded subnormal defect in $W$.

**Proof.** For a subtree $T_v$ let $W_v$ be its colour-preserving automorphism group, embedded in $W$ by the identity elsewhere. Then $A_v\le W_v$ and $K_v$ identifies with $P\cap W_v$. Hence

$$
 |Q_v|\le [W_v:P\cap W_v]\le [W:P].
$$

For the second assertion suppose

$$
 W=H_0\trianglerighteq H_1\trianglerighteq\cdots
 \trianglerighteq H_c=P ,
$$

with each subgroup normal in the preceding one. Take any $a_0,\ldots,a_c\in A_v$. Extend $a_0$ by the identity to $w\in W_v$, and for $i\ge1$ lift $a_i$ to $p_i\in\operatorname{Stab}_P(v)$. The successive left-nested commutators starting at $w$ and using $p_1,\ldots,p_c$ stay supported in $T_v$, since each $p_i$ stabilizes that subtree. At step $i$ the commutator is in $H_i$ by normality, since its previous value is in $H_{i-1}$ and $p_i\in H_i$. Thus the final value is supported in $T_v$ and belongs to $P$. Restriction gives

$$
 [a_0,a_1,\ldots,a_c]\in K_v .
$$

So each $Q_v$ has class at most $c$. No chain needs to be computed if one tests the resulting quotient class directly. It suffices to check length-$(c+1)$ simple commutators on the generators modulo $K_v$. Their vanishing puts length-$c$ generator commutators in the centre, and induction applies modulo the centre. $\square$

The two criteria combine. Let $P\le D\le W$ with $[W:D]$ polynomially bounded and $P$ of bounded subnormal defect in $D$. Identify $A_v$ with the corresponding subgroup of $W_v$ by extension by the identity. Then

$$
 B_v=(A_v\cap D)/K_v
$$

has index at most $[W:D]$ in $Q_v$. For elements of $A_v\cap D$ the commutator argument starts inside $D$ and proceeds along its subnormal chain to $P$. Thus $B_v$ has bounded class, as required. Intersections with the given $D$ are computed by the group operations in Section 3.

The hypotheses in Corollary 2 can differ considerably. In the full binary tree of height $h$, a leaf stabilizer has index $2^h$, the number of leaves, and subnormal defect at least $h$. Indeed for any such chain to the leaf stabilizer, $H_i$ contains the full group supported in the subtree of the depth-$i$ ancestor of that leaf. For the induction, $H_{i+1}$ contains the full group on the sibling subtree off the leaf path, since the leaf stabilizer contains it. Conjugating by the child interchange available in $H_i$ gives the full group on the next subtree of the path. For $i<h$ this full group can still move the leaf. Conversely the stabilizer in $W$ of every vertex at depth $\lfloor h/2\rfloor$ is normal and has superpolynomial index as $h$ grows. Both examples allow arbitrarily large classes within the local groups.

## 5. Recognizing extra orbits and handling the copy permutation

The cut test depends on the chosen tree. There is also a way to omit some leaf orbits from the test.

**Lemma 3.** Let $\Lambda$ be a union of $P$-orbits on the leaves, and suppose a graph inducing $P|_\Lambda$ has been obtained. Fix $k$. For an additional orbit $O$, colour $O\times\Lambda^k$ by its $P$-orbits under the simultaneous action. If the rows indexed by $O$ in this colouring are distinct, one can extend the graph to induce exactly $P|_{\Lambda\cup O}$ in polynomial time. The rule can be iterated.

**Proof.** Add the points of $O$ in their own sort and all the coloured tuples. Every $p\in P$ still extends. Conversely any graph automorphism acts on $\Lambda$ as some $p\in P$. Composing with an extension of $p^{-1}$ leaves $\Lambda$ fixed pointwise. Distinct rows force every point of $O$ to be fixed as well. There are polynomially many tuples for fixed $k$ and the row condition is tested by orbit enumeration. Each new round adds a nonempty orbit, so even repeated use costs polynomial size. $\square$

For example put two distinguished full binary trees of height $h$ side by side, with $P$ acting diagonally by the same tree automorphism on both. At either root the quotient in the original forest is the full tree group $W_h$. For any fixed $c$, subgroups of $W_h$ of class at most $c$ have superpolynomial index in the number of leaves. To see this, the derived subgroup of $W_j$ fixes its two children and projects onto $W_{j-1}$ on either child, by commutators with the child interchange. Induction gives derived length at least $j$, so take a fixed $j>c$. Intersect the proposed subgroup with the product of the $2^{h-j}$ independent groups $W_j$ on the bottom subtrees. Its projection to each is proper, hence the index in $W_h$ is at least $2^{2^{h-j}}$. Still, the first tree alone has unrestricted automorphisms, and matching corresponding leaves of the second tree gives distinct rows in Lemma 3 with $k=1$. Thus the apparent obstruction at this cut can be removed.

## 6. Why a restriction on each copy differs from a global one

Attaching only the binary forests and computing the projected ambient isomorphism coset leaves a separate intersection with $P\wr S_m$. The ambient projection can have the full $S_m$ quotient, so a transporter algorithm for $2$-groups alone does not justify this step. In fact even the more general subgroup chains in Theorem 3 of *Permutation restrictions on graphs and binary flag tensors* can fail for this particular starting group.

**Proposition 4.** Let $P<W$ and $m\ge3$. The subgroup $P\wr S_m$ is never subnormal in $W\wr S_m$. More precisely, fix a bound $a$ on nonabelian composition factor orders and take $m\ge5$ with $m!/2>a$. In every descending chain from $W\wr S_m$ to $P\wr S_m$ some step $F\le H$ has both of the following properties.

* The subgroup $F$ has at least $2^{m-2}$ conjugates in $H$.
* There is no homomorphism from $H$ to a group with nonabelian composition factor orders bounded by $a$ whose kernel is contained in $F$.

**Proof.** There is a surjection $W\to C_2$ killing $P$. Indeed put $P$ inside a maximal proper subgroup of the finite $2$-group $W$. That subgroup is normal since its action on its own left cosets in $W$ has an even number of fixed cosets and at least one, so its normalizer is larger. The simple quotient has order two.

Apply this surjection in each copy to map the whole wreath product onto

$$
 V\rtimes S_m,\qquad V=\mathbb F_2^m.
$$

Write $V_0$ for the even-sum subspace. The target subgroup maps onto the pure $S_m$ and every intermediate group contains the pure $S_m$. Take a step $F\le H$ at which the image first ceases to contain $V_0$, and denote the images by $\bar F,\bar H$. We have $[V_0,S_m]=V_0$. Indeed moving one endpoint of a pair while fixing the other gives the difference of two pair vectors and these differences span $V_0$. Thus $\bar F$ cannot be normal in $\bar H$, proving the assertion on subnormality.

The subgroup $\bar F\cap V_0$ consists only of constant vectors. Otherwise subtracting the translate of a nonconstant vector by a transposition would give a pair vector, and all its conjugates generate $V_0$. If $u\in V_0$ normalizes $\bar F$, then $u+\sigma u\in\bar F\cap V_0$ for each transposition $\sigma$, by conjugating the pure permutation. The same pair-vector argument forces $u$ to be constant. Thus at most two elements of $V_0$ normalize $\bar F$, giving the stated bound on conjugates downstairs and hence upstairs.

Finally any homomorphism as in the second assertion kills the pure $\operatorname{Alt}(m)$ in $H$. This simple group is too large to embed in the target, as seen by intersecting a composition series with a proposed embedded copy. But $[V_0,\operatorname{Alt}(m)]=V_0$ as well, by moving one endpoint with a three-cycle while fixing the other. Taking commutators of lifts in $H$ with the pure alternating group shows the kernel image contains $V_0$. It cannot be contained in $\bar F$. $\square$

For example one may keep $W,P$ fixed and let $m$ grow, with total input length polynomial in $m$. This excludes the stated chain criteria for this starting group. A particular ambient comparison could still yield a smaller initial group. Theorem 1 imposes the local conditions on the graph itself. An ambient isomorphism must preserve the copy markers, the ordered tuples and their shared variables together. No residual intersection is needed, even when copies interact through arbitrary ambient edges.

The same proof permits several types of templates with separate unrestricted permutations of the copies of each type. It also permits replacing an ordered set of copies by any explicitly supplied base incidence structure, with template markers attached to its vertices. A specified coset of the wreath action is handled by changing the coordinates on one side. The argument gives no general method for local groups whose cut quotients resist both the size and the class bounds and whose extra orbits cannot be recovered by the row test.
