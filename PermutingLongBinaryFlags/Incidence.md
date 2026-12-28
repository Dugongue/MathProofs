# A graph at every block

We give a many-one reduction that puts no restriction on the permutations of the original blocks. It uses the binary trees of [Binary forests with unrestricted permutations of copies](Local.md) inside individual blocks. We first obtain the leaves on which to use that result. This step retains the joint relation of each piece, even when its three projected sets of choices determine very little.

## 1. The two group tests

Work with binary trilinear forms and completely flagged blocks. The nonzero pieces $T_e$ are indexed by triples of blocks in mode order. Let $N$ be total dimension. Start with the original block colours and full unitriangular groups $U_v$, or the colours, frames and remaining groups after any fixed refinement of *Local refinement and a graph reduction for binary complete flags*, Section 3. True comparisons must respect the colours and use matrices in $U_v$ in the indicated frames. Conversely, matching the support and all the pieces by these matrices must suffice. Groups and coordinate conventions are common within each colour.

Take the least form $F_\tau$ in the orbit of each piece under its ordered product of three groups. Its type $\tau$ includes that form and the ordered colours. Write

$$
 T_e=r_e F_\tau,\qquad H_\tau=\operatorname{Stab}(F_\tau).
$$

Use the left action by inverse substitution. At role $i$ put

$$
 M_i=\operatorname{pr}_i H_\tau,\qquad
 N_i=\{u\mid (1,\ldots,u,\ldots,1)\in H_\tau\}.
$$

Both depend on the type. We have $N_i\trianglelefteq M_i$ by conjugation and $\prod_i N_i\le H_\tau$. The first test, for fixed $b$, is

$$
 [M_i:N_i]\le(N+2)^b\qquad\text{for every type and role}. \tag{1}
$$

This bounds how many choices at this argument must be distinguished to check the relation with the other arguments, once its projected coset is known. It leaves both $U_v$ and $N_i$ unrestricted.

At each $v$ collect the multiset of incident labels

$$
 (\tau,i,r_{e,i}M_i).
$$

Normalize this multiset by simultaneous left translation in $U_v$. Include the normalized multiset in the block colour, apply the normalizing changes at all blocks to the pieces, and multiply the corresponding entries of $r_e$ on the left. All choices from now on refer to these new frames. Let $W_v\le U_v$ be the stabilizer of the normalized multiset.

For each distinct label $(\tau,i,X)$ make the following leaves, shared by every occurrence of that label at $v$,

$$
 (\tau,i,X,Y),\qquad Y=yN_i,\quad Y\subseteq X .
$$

Write $\Omega_v$ for their union. The group $W_v$ acts by left translation on $X,Y$. Let $P_v$ be its image on $\Omega_v$. Use the same ordered description for each block of the same new colour. No incident edge name has been used in defining this description.

The second test requires a polynomial-size graph inducing precisely $P_v$ on the leaves, uniformly constructible from the new colour. Specifically, one may use the following sufficient condition.

* Take a binary forest preserved by $P_v$ with its roots individually marked. At every subtree take the action of its setwise stabilizer on that subtree, modulo the actions realizable while fixing everything outside. Each quotient must have an available subgroup of polynomial index and bounded nilpotency class, with uniform fixed bounds. The rule for choosing the forest and these subgroups is polynomial time on the colour.

This is [the cut criterion](Local.md), Theorem 1. Polynomial order or bounded class of those quotients suffices. One may use the orbit extension of Lemma 3 there as well. A preserved binary forest always exists for this $2$-group by the construction of [Permutation restrictions](Groups.md), Section 2. Its primitive actions have degree two, since a central involution in a nontrivial faithful primitive $2$-group must be transitive. The bounds on the cut quotients are extra conditions. Empty leaf sets require no test.

## 2. The graph and its exactness

**Theorem 1.** Under (1) and the second test, comparison reduces by a deterministic polynomial-time many-one reduction to ordinary GI. A permutation of the original blocks lifts to a graph isomorphism precisely when it lifts to a tensor comparison. No bound on the class of the $P_v$ is needed.

**Proof.** Use the coloured support structure with a vertex for every block and every nonzero piece, attached in mode order. Attach one copy of the prescribed graph to each block, marking the leaves and keeping the local auxiliary vertices associated to that block. At a piece $e$ of type $\tau$ add the ternary relation on the three incident leaf sets given by

$$
 R_e=\{(r_{e,1}h_1 N_1,\ r_{e,2}h_2 N_2,\ r_{e,3}h_3 N_3)
                      \mid (h_1,h_2,h_3)\in H_\tau\}. \tag{2}
$$

Each entry denotes the leaf of the indicated type and role, with $X=r_{e,i}M_i$. Attach every tuple to its piece. These are bounded-arity relations and can use ordinary coloured incidence graphs.

A true comparison sends $r_e H_\tau$ to $r'_{e'}H_\tau$ by left translation by its three matrices. It therefore matches the projected multisets and, in the normalized frames, has a matrix in $W_v$ at each block. Its action extends over the local graphs and respects (2).

Conversely an isomorphism chooses at each block a permutation in $P_v$. Lift it to **one** $x_v\in W_v$, independently at each block. Write $x_e$ for the resulting ordered triple. The inverse image of $R_e$ under the three coset maps on the product of the matrix groups is exactly $r_e H_\tau$, because

$$
 r_e H_\tau\left(\prod_i N_i\right)=r_e H_\tau.
$$

Thus matching the relations implies $x_e r_e H_\tau=r'_{e'}H_\tau$. In fact membership of the image of the tuple for $h=1$ already suffices. This proves that the same lifts work on all pieces. Undo the frame changes.

For the size and construction, the least form, its transporter and the stabilizer are obtained by successive triangular bit kernels, as in [Layers](Layers.md), Section 1. Intersecting with a single factor uses the same kernel operations on the other matrix entries. Multiset normalization uses Section 2 of *Local refinement and a graph reduction for binary complete flags*. Briefly, for the descending normal chain $J_j$ defined by vanishing of the first $j$ matrix bits, take the coset trees for $J_jM_i$. The branching is at most two. At each level canonize the counts on children of occupied parents under the stabilizer of the preceding counts. That domain has size at most twice the input multiplicity. Canonical colours under a $2$-group use the intransitive split into successive orbits, or in a transitive action the two cosets of the kernel on two equal parts. For each coset canonize both parts successively, restricting to the first stabilizer for the second part. Take the least output, adjoining the ratio of transporters when both outputs coincide. All splits are deterministic on the common ordered domain and group. This takes polynomial time by the four calls on half-sized sets in the transitive case. The matrix kernel on each domain is kept throughout.

Only the cosets within an occupied $X$ need be listed. Generate $M_i/N_i$ by traversal, with equality decided by membership. Stop at the bound in (1) if testing the hypothesis. Traverse the orbit of the identity triple in $\prod_i M_i/N_i$ under the generators of $H_\tau$ to obtain (2), of size at most $(N+2)^{3b}$. Leaf images are computed by the same coset operations. Canonical names for subgroup and coset data can use the least matrices for each possible leading position and the least representative of each coset, obtained by triangular bit tests. These choices order the template construction but never individually colour its leaves. All graph additions are polynomial. $\square$

## 3. Small pieces and a large local action

Let $r_i$ be the rank of the flattening of a piece in its $i$th argument. The group $M_i$ preserves the radical in that argument, since its elements are the components of stabilizers of the piece in canonical coordinates. The kernel of its action on the quotient by that radical is exactly $N_i$. Indeed, acting alone fixes the form precisely when every vector changes by a radical vector. The induced group is a $2$-group of linear maps on $r_i$ dimensions and hence has an invariant complete flag by successive fixed vectors over $\mathbb F_2$. Consequently

$$
 [M_i:N_i]\le 2^{r_i(r_i-1)/2}.
$$

Thus ranks $O(\sqrt{\log(2+N)})$ suffice for (1), regardless of the rank of all pieces together at a block. With only line blocks in the other two modes, every quotient in (1) is trivial. The leaves at a long block then correspond exactly to the distinct nonzero covectors occurring there. The local group on them is the action preserving the flag and the multiset of covectors. Any number of these long blocks may be freely permuted. The remaining hypothesis is on these local actions.

**Example.** Let $n=2^h\ge4$. Give each long block dimension $n-1$ and identify its dual space with

$$
 \mathbb F_2^n/\langle\mathbf 1\rangle .
$$

Use the $n$ images of the coordinate vectors as the distinct nonzero incident covectors, each with the same positive multiplicity at that block. They span, and the only nonzero dependency is their full sum. Use two sets of lines in the other modes. These data can be arranged on arbitrary positions among pairs of lines subject to the multiplicities, with zeros elsewhere. Different long blocks use the same sets of lines.

Let $W_h$ be the group of a complete rooted binary tree of height $h$ acting on the $n$ coordinates. Choose the flag of the long block to be invariant under the induced contragredient action of $W_h$. This is possible by the fixed-vector argument. In particular all these permutations occur locally. The local image preserving the covector multiset is a $2$-subgroup of $S_n$ containing $W_h$. The tree has $n-1$ internal vertices and $|W_h|=2^{n-1}$ by recursion. The power of two in $n!$ is also $2^{n-1}$ by counting multiples of $2,4,\ldots,n$. Hence the local image is exactly $W_h$. Normalization merely transports this action. Even an arbitrarily chosen preserved binary tree on this transitive set works, since its full group is a $2$-group containing the local image and therefore equal to it. All cut quotients are trivial.

The action has unbounded class. The derived subgroup of $W_h$ projects onto $W_{h-1}$ on either child by commuting a one-child element with the interchange of children. The derived length is therefore at least $h$, which precludes bounded nilpotency class. The graph uses neither a bound on this class nor short dependencies among the given covectors. There can be unboundedly many such blocks and all their common line incidences are retained.

The hypothesis on the actions at cuts has content even in the line case. General position sets need not have full binary tree groups, and (1) alone gives no estimate on those cuts. For general pieces the projected groups can also be large compared with their one-argument kernels. The proof does not remove both tests in general.

## 4. Large groups at the incidences

One can also replace (1) by a condition on bounded-class subgroups. This changes the permutation action to which the cut criterion is applied. In particular the new test is an alternative to the explicit leaves of Section 1.

**Theorem 2.** Suppose each $C_i=M_i/N_i$ has a polynomial-time available subgroup of polynomial index and bounded nilpotency class, with fixed bounds and choices common to the type. Use the permutation groups $\widehat P_v$ specified below in the second test. If they pass it, the conclusion of Theorem 1 holds. Neither the original block groups nor the $C_i$ need have bounded class or polynomial order.

**Proof.** Keep the multiset normalization in Section 1. Call each distinct label $s=(\tau,i,X)$ a site. Choose representatives $t_s\in X$ by taking the least matrix in each coset. At each site use a variable of group $C_i$. In the coordinates given by $t_s$, the joint constraint at a piece is a left coset in the product of its three variable groups. Its subgroup and label are

$$
 \overline H_\tau=H_\tau/\prod_i N_i\ \le\ \prod_i C_i,\qquad
 \left(t_{s_i}^{-1}r_{e,i}N_i\right)_{i=1}^3\overline H_\tau .
$$

For $x\in W_v$ the movement from $s$ to $xs$ is left translation by

$$
 c(x,s)=t_{xs}^{-1} x t_s N_i\in C_i .
$$

These movements satisfy $c(yx,s)=c(y,xs)c(x,s)$. Matching the indicated cosets by the movements at all three sites is exactly the piece comparison, by the full inverse image argument for (2). Include all piece-to-site incidences in the base.

Apply Section 3 of [Binary forests](Local.md) to the site variables and the constraints, with $A=M_i$ and $K=N_i$ in its quotient construction. We detail which points of its graph to retain. For the chosen subgroup $B\le C_i$ use cells $p_X B$ in $C_i$ with chosen representatives $p_X$, now indexing cells within one site. Each cell has a variable of group $B$ with a cover $\rho:\widetilde B\to B$ acting on designated points by the separate regular translations in that construction. Include the right multiplication constraints of that section. Thus a left translation by $c$ sends cell $X$ to $X'=cX$ with cell movement

$$
 u_X=p_{X'}^{-1} c p_X\in B .
$$

On the designated points the movement may be any lift of $u_X$ to $\widetilde B$. Conversely the graph requires the cell movements to be consistent with a single site translation. The kernel of $\rho$ is available by the paired-generator procedure in the same section. Pullback of the constraint subgroups by the full quotient maps ensures every choice of these lifts extends whenever the coset comparisons hold.

For the block $v$ mark its sites, all their cells and all the designated points at those cells. This set has polynomial size. To form $\widehat P_v$ on it, take for each generator $x$ of $W_v$ the following simultaneous permutation.

* Send all sites by $x$ and use the cell permutations above with $c=c(x,s)$.
* On the designated points in every source cell use any lift of the prescribed $u_X$ to the cover, going to the corresponding destination cell.

Add generators for translations by $\ker\rho$ independently at every cell. The composition identity for $c$ and cancellation of the intermediate cell representative show every word has exactly the movements prescribed by its element of $W_v$, up to the indicated kernels. Conversely, for a given $x$ any word representing it gives one such choice of lifts, and the independent kernels give all choices. The image on sites and cells is a quotient of $W_v$. The kernel of that action is a subgroup of a product of the cell covers, so $\widehat P_v$ is a $2$-group. Its description depends only on the normalized block colour. In particular computing it does not require matching any incident pieces to the pieces of another input.

Attach the local graph of the second test on this marked set, identifying its leaves with the corresponding marked points of the coset construction. Every tensor comparison therefore extends over all the local graphs as well as all the constraints. Conversely an isomorphism supplies one element $x_v$ per block explaining its entire marked permutation. The designated actions are faithful on the covers and the cells register their destinations, so the induced coset comparisons use exactly the site movements of those elements. They give every piece equation. All templates have polynomial size with the specified bounds. $\square$
