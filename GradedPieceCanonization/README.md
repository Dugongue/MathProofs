# Local graded images in partially cut tensor networks

A large bond can stay inside a compressed piece. An external group of enormous order can act through a small image on each graded part of that piece. We show that both simplifications can be used at once. The main parameter charges only the bonds **between** pieces and the size of **one** graded image at a time, even when all the actions are coupled.

We work over an explicitly coordinatized finite field $F$ of order $q$ and characteristic $p$. A family of mixed tensors is ordered, with fixed labeled slots. Each tensor is supplied on a prescribed binary tree of its slots with ordinary local arrays and paired bond indices. One-slot tensors are allowed. Their coordinates need not be expanded. The total explicit bit length is $N$.

There are two kinds of ambient spaces.

- Free spaces carry independent full general linear groups, with the same movement at every occurrence of a space and inverse transpose on its dual.
- Constrained spaces carry fixed flags and a common generator-given subgroup $H$ of the product of flag stabilizers. The subgroup can have arbitrary dependencies. Use the reversed annihilator flags for dual slots.

The group and all flag conventions are fixed across comparisons. Let $M\ge1$ bound the order of the image of $H$ on each individual successive flag quotient. Flag lengths and grade dimensions are unrestricted.

## 1. The cut parameter and result

Select any common set of edges to cut in each layout. Every free slot must be detached as a single leaf. For a one-slot free vector use a fixed root line and no other piece. Omit zero tensors after recording their status. For each cut edge $e$ let $r_e$ be the actual matrix rank across that cut, independent of the supplied bond dimension.

For each connected piece $P$ other than a detached free leaf put
$$
w(P)=\sum_{e\in\partial P} r_e^2.
$$
Here $\partial P$ consists of the cut edges incident with the piece. Let $w$ be the maximum of these numbers and the squares of the free leaf cut ranks. Count a nonzero free one-slot tensor as a leaf of rank one. The maximum of an empty collection is zero. Round $w$ up to at least one whenever there is any free ambient space, including one appearing only in zero tensors.

At each constrained slot of $P$ choose one of its nonzero flag quotients, dualized with the specified convention. Form their tensor product. Let $L$ be the maximum **order of the image** of $H$ on any such tensor product within any one piece, taking one for an empty product. This parameter need not be supplied. For example with complete flags every such image acts on a line, so $L\le q-1$ regardless of the number of slots, even if the joint action on all the individual lines has order $(q-1)^m$ for large $m$.

**Theorem 1.** Canonical compressed representatives, witnessing movements and generators of the full stabilizer are obtainable in deterministic bit time
$$
q^{O(w)}(MLN)^{O(1)}.
$$
The exponent on $N$ is absolute. There is no bound on ranks at uncut edges. For an uncut network involving only constrained spaces the time is polynomial in $M,L,N$ even when the field size is large.

The ingredients are the local action principle for [subspace projections](../LocalOrbitSubspaces/README.md), the earliest-discrepancy method for [compressed tensors](../UnipotentTensorBehaviors/README.md) and the shared primal and dual supports in [canonical minimum realizations](../RecursiveTensorRealizations/README.md). We give the details where the three interact.

## 2. Group calculations with arbitrarily many grades

Consider a subgroup of a product of flag stabilizers with image order at most $T$ on each grade. Use explicit adapted bases. We need polynomial-time subgroup operations in $T$ and the written size, even for unbounded upper off-diagonal blocks.

First test identity of the diagonal blocks, one at a time. Each test on the subgroup passing preceding tests is a homomorphism into a group of order at most $T$. Next test prime-field coordinates of the strict upper blocks, ordering blocks by increasing distance from the diagonal. These tests are additive on their respective preceding kernels, by the triangular product rule. One-step flags are allowed.

Here is a generator compression and membership procedure. At a diagonal test keep one lift of each encountered image, starting with identity. At an additive test keep at most one pivot normalized to value one. Sift on the left by inverse lifts or inverse powers of pivots, installing a lift or pivot on encountering a missing image or direction. Repeatedly sift the given generators, products of two lifts at one diagonal test, $p$th powers of additive pivots and conjugates of every later stored element by every earlier one. Restart checks after an insertion.

For correctness, induct backward through the tests after no new entries occur. The later tail is already a subgroup. Each present lift normalizes that tail by the conjugate tests and finiteness, since conjugating an element of the next kernel by a member of the present domain keeps it in the next kernel. At a diagonal test the recorded images are closed under products and the corresponding products of lifts differ from their recorded lifts by elements of the tail. At an additive test the pivot power belongs to the tail. Thus the stored normal forms give a subgroup containing every original generator. All lifts belong to the original group. This proves exactness. The number of insertions is at most the number of tests times $T+1$. Powering uses binary exponents. The argument uses no enumeration of the additive field.

The same bounds apply to subgroups obtained by orbit or image calculations. In particular a homomorphism with image order at most $T'$ can be handled by listing its image with lifts and using Schreier generators for its kernel, then compressing. The work is polynomial in $T,T'$ and the explicit length.

## 3. Canonizing one piece without expanding a grade

Suppose for the moment that each cut bond is a separate coordinate space of dimension $r_e$ with its own general linear group, acting dually at the opposite end. Take any current subgroup $J$ of the product with $H$, including restrictions imposed by earlier pieces. It has the group procedure of Section 2 with $T\le\max(M,q^w)$.

Contracting the internal edges of $P$ conceptually gives a tensor on its constrained and boundary slots. Keep the actual internal network. Give each boundary slot a single grade. Order the grades of each slot from last to first in the adapted flag and then order grade tuples lexicographically. The action on the resulting blocks is lower triangular. On the block for a tuple $\gamma$ the diagonal action is the tensor product of the grade actions, with image order at most
$$
L\prod_{e\in\partial P}|\mathrm{GL}_{r_e}(F)|\le Lq^{w(P)}.
$$

Do not list the blocks. For each generator find the first block in which the moved tensor differs. A test with some grades fixed and other slots unrestricted asks whether a difference network has a nonzero entry under those restrictions. The sum of two networks on the same layout uses direct sums on bonds, with nonzero arrays only for matching summands. At each leaf allow the span of the coordinate contractions in its specified grade or in the whole slot. Contract spans toward the root using every pair of child basis elements and retaining a basis. This is exact by bilinearity and independence of the two subtrees. Thus prefix searches determine the first differing grade tuple in polynomial time. A piece reduced to a single local array is treated directly. A tree cut in many places still has bounded local degree, with open edges at the cuts.

Take the earliest such tuple among generators. Earlier blocks are fixed throughout the orbit, so the action on this next block is affine:
$$
x\longmapsto D_\gamma(g)x+c_g .
$$
Here $c_g$ uses only the fixed prefix. This tuple is intrinsic to the orbit under $J$.

### The linear part

Enumerate the image of $D_\gamma$ with lifts and compute its kernel $P_0$. Use the actual image order bound above. Equality of tensor products of invertible matrices requires no dense Kronecker product. Divide each factor by its first nonzero entry, recording the product of the removed scalars. The normalized factors and this scalar classify the tensor product exactly, since equal nonzero simple tensors have proportional corresponding factors. One can also recover each normalized factor by fixing the other factors at their first nonzero positions. An empty product acts trivially.

### The translation part

On $P_0$ displacement is an additive homomorphism into the selected block. That block can have exponential dimension. Compute each generator displacement as the selected restriction of the moved network minus the original. A prime-field linear combination of these displacements can be tested for zero and its first nonzero scalar position found by the span search above, now fixing individual slot indices inside their grades. Within a field element use the fixed prime-field coordinates. Each trial is a sum of only polynomially many networks in the size of the generator list. Store combinations by coefficients relative to the original list, avoiding growth under repeated elimination.

Use these tests to build an echelon basis of the translation image over $\mathbb F_p$. For example find the earliest nonzero position among the current nonzero list, normalize one vector there, clear it in all others and repeat on the remaining list. This gives pivot positions for the entire image without listing its coordinates. Keep lifts by products of generator powers. Any additive coset has a unique residue zero on all the pivot positions, found by the same elimination.

To generate the displacement kernel, take the normal closure in $P_0$ of the following elements. For each generator take its quotient by a product of basis lifts giving the same displacement. Include the commutators and $p$th powers of the basis lifts. The quotient by this closure is elementary abelian of rank at most the image dimension and maps onto that image, proving equality. The closure uses membership tests and successive conjugations by generators and their inverses. There are at most $\log_2|P_0|$ strict enlargements.

### Choosing one value

For each lift of the linear image move the whole current tensor by that lift. Reduce its selected block modulo the translation image and retain the correcting movement. The resulting value is represented by applying the combined movement to the whole tensor and restricting. Compare candidate blocks by the first nonzero position of their difference and evaluation of the two entries there, in fixed field order. Take the least candidate. All movements reaching it are a union of translates of the displacement kernel, one per winning linear trial. This union is exactly the transporter on the block. Translate it to contain the identity and retain all component representatives and subgroup generators to obtain the full stabilizer.

Move the entire input by one winner and continue in this subgroup. Each step fixes at least one previously moved block, strictly shrinking the group. The selected block and its residue rule are orbit-invariant, so different winning movements leave the pending data in one orbit of the retained subgroup. After at most $\log_2|J|$ steps there is no discrepancy. No enumeration of the grade tuples or of the coordinates within a block was used. All preparations are polynomial in the explicit size, $T$ and $Lq^w$.

## 4. Interfaces at cut edges and free spaces

The selected cut edges can be reduced to their actual dimensions independently of the size of an uncut piece. On any edge the two halves give a factorization $P Q^{\mathsf T}$ of the cut matrix. Compute row bases $C,D$ for $P,Q$ by span contraction toward the edge on each half. If $P=P_0 C$ and $Q=Q_0 D$, the two outer maps are injective. Factor $C D^{\mathsf T}=A B^{\mathsf T}$ through its rank. Compose the incident arrays with right inverses of $C,D$ followed by $A,B$ to replace the halves by $P_0 A,Q_0 B$. This shortens the edge to its exact rank without changing the tensor. Repeat at each selected edge. Two descriptions of the same tensor reduced on the selected edges have identical piece tensors up to the selected bond groups. Indeed root the tree of pieces. Every downward map at a selected bond is an injection onto the cut support, hence two such maps differ only by basis choice. The child injections then determine the parent piece tensor from the map at that piece. At the root the whole tensor is given. This proof uses no injectivity on edges internal to a piece.

Start with the product of $H$ and all selected bond groups, and process the nondetached pieces in fixed order by Section 3. For detached free leaves at one free space $V$, collect the injections from their bond spaces into two maps $P:E^+\to V$ and $Q:E^-\to V^*$ by direct sums of sources. Use the distinguished lines for one-slot tensors. With the bond coordinates fixed, the complete data modulo the free ambient movement are
$$
\ker P,\quad \ker Q,\quad Q^{\mathsf T}P.
$$

To recall the proof, factor out the kernels to obtain an injection $p:U\to V$, a surjection $l:V\to W^*$ and a prescribed product $m=lp$. Take the images under $p$ of a basis of $U$ adapted to $\ker m$. Append lifts under $l$ of a basis complementary to $mU$ in $W^*$. Then extend $p(\ker m)$ to a basis of $\ker l$. The concatenated lists, using only the extra vectors in this last step, form a basis by applying $l$. Fixed choices on the quotient data make the matrices of $p,l$ in this basis intrinsic, giving a canonical reconstruction and witnesses.

For precision about the running time, the kernel subspaces in $E^\pm$ live on sums of bond blocks of dimension at most $\sqrt w$. Use the subspace procedure of [canonical minimum realizations, Theorem 2](../RecursiveTensorRealizations/README.md) with the following implementation detail. Project to successive prefixes of the sum. For a new block $B$ fix the intersection $K$ with it by orbit search. The new projection modulo $K$ is the graph of a map $U'\to B/K$ where $U'$ is the preceding normalized projection. Intersect $U'$ with the earlier block prefixes. Once a restriction has been fixed, the possible extensions to the next subspace form an affine space of dimension at most $w$, since each increment embeds in one earlier block. Its orbit can be listed directly in $q^{O(w)}$ operations. Keep the full remaining group using Section 2, including the constrained ambient part. Each pairing matrix between two leaf blocks also has at most $q^w$ possible values. Thus all free data are normalized in the same bound. If there are no free leaves, these operations are unnecessary.

Reconstruct the free maps and serialize the selected piece tensors by their own canonical networks on their fixed internal layouts. For the latter take the first independent complementary coordinate contractions at each inner edge as a basis of the subtree support. To test independence query the bond values modulo the kernel of the subtree map. That kernel is the annihilator of its row span, computed by the preceding contraction procedure. Prefix tests find the first independent choices. Select independent evaluation rows in each such basis. Since a parent support lies in the product of its child supports, evaluation on the product of those selected rows and inversion of the two evaluation matrices recover each local array. This is the serialization argument of [compressed tensor canonization](../UnipotentTensorBehaviors/README.md). Boundary indices remain fixed while serializing. It eliminates all dependence on the uncut internal coordinates. Contraction cancels the selected bond movements, so the representative is realized by ambient transformations alone.

For stabilizers, conjugate the final subgroup back to the original coordinates. Each generator contains the constrained component and bond motions. Lift its free-site motions $h_+,h_-$ on the leaf sources by solving $gP=P h_+$ and $g^{-{\mathsf T}}Q=Qh_-$ with the basis construction above. These lifts stabilize the family. Conversely every ambient stabilizer induces the required bond motions by the intrinsic cut supports. The kernel of this correspondence at the free sites fixes $pU$ pointwise and satisfies $lg=l$. As in the cited theorem, it is generated by general linear maps on a complement of $p(\ker m)$ in $\ker l$, additions from that complement to $p(\ker m)$ and additions of arbitrary kernel vectors to individual complementary lifts. These generate by first correcting the restriction to $\ker l$ and then the free lifts. Prime-field bases for shears, elementary operations and all nonzero scalings suffice within $q^{O(w)}$ when $w\ge1$.

At $w=0$ there are no free spaces and the explicit-generator assertion follows directly from Section 2. This completes the proof. $\square$

## 5. Choosing cuts for complete flags

**Theorem 2.** Suppose every constrained flag is complete. Then one may choose the cut set canonically so as to minimize $w$ on the prescribed layouts. With this minimum the cost is $q^{O(w+1)}N^{O(1)}$, including explicit stabilizer generators. The same bound holds for simultaneous minimization and canonization of scalar recursive multilinear behaviors, with state sorts counted as free spaces and $w$ measured after minimization.

*Proof.* All grade actions are scalar, giving $M,L\le q-1$ with one as a lower convention. Compute actual cut ranks on every edge by contraction. For a proposed budget $b$ place cost $r_e^2$ on each end of every selected edge. Root the tree. At each node retain the minimum cost of the unfinished component containing that node inside its subtree, requiring that all completed components respect $b$. If impossible report failure. A child may stay attached at the cost of its stored value, or be separated at cost $r_e^2$ if its stored value plus $r_e^2$ fits within $b$. For a required separation omit the attached option. Add the least feasible child costs, rejecting sums exceeding $b$. Leaves start at zero. A detached free leaf incurs exactly its edge cost. These rules follow since all future costs are nonnegative and only the total on the unfinished component can affect later tests. Resolve ties by the fixed layout order. One-slot tensors are handled directly. Search for the least feasible integer budget up to the sum of all edge costs and the required one-slot allowance. This bound is polynomial in written size. The resulting decisions depend only on ranks and the fixed signature.

For recursive systems first use the reachable state spans modulo the annihilator of context functionals as in [canonical minimum realizations, Theorems 1 and 3](../RecursiveTensorRealizations/README.md). An allowed movement of external arguments preserving scalar answers induces a unique state isomorphism between the reduced realizations by substitution into formal terms. Thus the problem is exactly simultaneous equivalence of all reduced operations and observations, with independent unrestricted state groups. Apply the cut optimization and Theorem 1. Projection supplies all external witnesses and symmetries. The reduced realizations have minimum dimensions and minimize all cut ranks by the slotwise quotient and section maps, so the optimal budget cannot increase relative to any realization of the same behavior on the prescribed layouts. $\square$

For example, one operation may use an arbitrarily large compressed tensor on external arguments coupled to just a constant number of state slots of small individual ranks. Cutting only the state leaves pays the sum of their squared ranks, however large the internal ranks on the external side. Conversely, a high-arity state operation can use further cuts to keep this sum small on every piece. Neither case requires enumeration of all external coordinate changes.
