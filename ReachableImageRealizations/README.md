# Canonical recursive tensors through the images on reachable spaces

Work over a fixed coordinatized finite field $F$ of size $q$ and characteristic $\ell$. We consider multilinear recursive systems with a common generator-given external group. A single external movement must carry the answers on **all** finite trees. We give a canonization whose group cost is measured on compressed spaces built from actual reachable states and transition supports. No representation of the group on a full tree of external arguments needs to be written.

A consequence is deterministic polynomial time for groups of bounded exponent and class at most two modulo a normal $\ell$-subgroup, regardless of state dimensions, tensor ranks, arities or recursion depth. For larger fixed class the bound is quasipolynomial. We use [optimal factor images](../OptimalFactorImages/README.md) to rebuild flags during the construction.

## 1. Data and statements

Fix finitely many state sorts and an ordered signature. A label has an output state sort and ordered arguments. Each argument is either a child state of a specified sort or an external vector in a specified space $V_i$ or $V_i^*$. Its operation is multilinear and may be nullary. There is a finite ordered list of linear observations, each on one state sort. A behavior consists of every scalar answer obtained by applying a specified observation to a well-typed finite ground tree with independently assigned external arguments.

A group $G\le\prod_i\mathrm{GL}(V_i)$ is given by generators. It moves all occurrences simultaneously, using inverse transpose on duals. Write $(gX)(t)=X(g^{-1}t)$ for the induced action on behaviors. Operation arrays may be supplied by binary tree networks on the slots, including the output slot, with explicit local arrays. Layouts are common to the comparison. Use $N$ for the total explicit bit length.

For a group $H$ acting on a finite space $W$ write $\mu_H(W)$ for the largest order of its image on a simple composition factor, taking one on zero spaces. The [optimal flag theorem](../OptimalFactorImages/README.md) constructs an invariant flag attaining this bound on all successive factors deterministically in polynomial time in $q$ and the input length. The flag depends only on the based matrix group.

**Theorem 1.** Suppose $\gamma_{c+1}(G)$ is an $\ell$-group, where $\gamma_j$ is the lower central series, and the prime-to-$\ell$ part of each element order divides $e$. Put $n$ equal to the maximum of one, all external dimensions, all reduced state dimensions and all minimal bond dimensions on the prescribed operation layouts after semantic reduction. For $m=\lfloor\log_2 n\rfloor$ put $P_j(m)=1+m+\cdots+m^j$ and $P_{-1}=0$. A canonical minimum realization in the external orbit, a witness and generators of the full external stabilizer are obtainable in time
$$
 (qNM)^{O(1)},\qquad
 M=e^{P_{c-1}(m)}\,n^{P_{c-2}(m)}.
$$
One may use $M=e n^2$ for $c=2$. The output attains minimum state dimensions and all minimum bond dimensions on the chosen layouts simultaneously. The algorithm requires no values of $c,e,M$.

**Theorem 2.** For arbitrary $G$ the same time bound holds with $M$ the maximum of the following image parameters in the construction.

- Take $\mu_G(V_i)$ for each external space.
- When a transition support is normalized, take $\mu$ on that support for the residual subgroup immediately after its normalization.
- When a reachable space is enlarged or presented afresh, take $\mu$ on the new based space for the residual subgroup at that step.

All steps, including the intermediate subgroups and modules in this list, are specified below. The bound does not use the image order on a formal tensor power. Comparing two canonical forms and composing the recorded witnesses gives the full coset of successful movements in the sum of the two bounds.

## 2. Preliminaries

Use the reachability and context quotient of [canonical minimum realizations, Theorem 1](../RecursiveTensorRealizations/README.md). Briefly, close zero subspaces under the operations with all external arguments available. This takes at most the sum of state dimensions in strict growth rounds. On the reachable spaces close the observations under one-hole operations with arbitrary reachable siblings. Quotient by the common annihilators of these context spans. Multilinearity gives well-defined descended operations, since any input in the annihilator gives output annihilated by every context.

The resulting spaces $X_s$ are intrinsically spanned by ground terms modulo all context identities. In particular two reduced realizations of the same behavior have a unique identifying tuple of state maps. Each reduced operation is obtained from any realization by applying linear maps independently on the slots, using sections on the children and the reachable quotient extended to the whole output. Thus the reduced ranks across all cuts are minimal. All span steps use contractions and linear spans of local arrays. Reroot the undirected network at the output leaf and suppress redundant degree-two nodes. Every remaining subtree cut corresponds to an original edge cut. Explicit minimum networks can be obtained by the contraction support construction below.

The group operations we use are the ones in [small-image matrix actions](../LocalAlgebrasWithoutIndex/README.md) and [the subspace extension](../MovingAlgebraModules/README.md). With a faithful group representation having invariant flags of factor image orders at most $M$, one can normalize vectors and subspaces in such representations with witnesses and full stabilizers in time polynomial in $M$ and written length. A direct sum uses concatenated flags, a dual the reversed annihilator flag and a two-factor tensor product the lexicographic flag with image bound $M^2$. Always keep the faithful representation on the external spaces, including subgroups invisible on the space currently being processed. The auxiliary representations are attached to these generators. The operations are independent of generating lists for fixed group, coordinates and flags. They use affine normalization by the translation image and the full linear image on successive blocks.

## 3. Presenting a new reachable space

Keep one based space $W_s$ for the part of each $X_s$ reached so far. Initially $W_s=0$. Keep embeddings $i_s:W_s\to X_s$ as witnesses, and let $g\in G$ record the movement so far. At any time the residual subgroup $H\le G$ acts on the $W_s$ by forced maps $h_s$ preserving the normalized evaluation data up to this point. Initially $H=G$.

Visit the next label with target sort $t$. In its operation after applying $g$ on the external slots, restrict each child by $i_s$ into the actual reduced states. This gives
$$
 f:D=\bigotimes_{j=1}^a B_j\longrightarrow X_t,
$$
where $B_j$ is a current child model $W_s$ or an external argument space. The empty tensor product is $F$. Denote the simultaneous movement on $D$ by $h_D$. Form the map
$$
 u:W_t\oplus D\longrightarrow X_t,\qquad
          (w,z)\longmapsto i_t w+f(z).
$$
Its new information, up to a free basis on its image, is exactly
$$
 R=\operatorname{im}u^*\ \subseteq\ W_t^*\oplus D^* .
$$
Indeed the map into $R^*$ given by evaluation of functionals has kernel $R^\perp=\ker u$ and induces an isomorphism $R^*\simeq\operatorname{im}u$. In particular the old $W_t$ embeds in $R^*$.

For $h\in H$ update $g$ to $hg$ and every embedding to $i_s h_s^{-1}$. The new map $u$ is the previous one precomposed with $h_t^{-1}\oplus h_D^{-1}$. This proves that the row space $R$ moves by the usual dual action. **The old target summand is essential.** It records all identifications between newly evaluated terms and previous ones, including coincidences between different labels.

### Normalizing the row space in compressed form

For a node $v$ of the rooted argument tree let $U_v$ be the span of contractions of the projection of $R$ to $D^*$ against all complementary argument vectors. Thus the root space is $\operatorname{im} f^*$, and the supports at two children satisfy
$$
 U_v\ \subseteq\ U_{v_1}\otimes U_{v_2}.
$$
This inclusion follows by expanding in bases adapted to the two supports. A leaf support lies in $B_j^*$. Equivalently $U_v$ is the flattening image of $f$ on those slots, treating the output as a complementary slot. Its dimension is at most the corresponding reduced transition rank, because the child restrictions are slotwise linear maps.

Here are explicit compressed operations for these spaces. Across an edge, contract from the complementary side, taking the span of all boundary vectors. At a leaf take the image of its linear map, and at a branching node take the span of the local array applied to pairs of basis vectors of the incoming spans. This computes the boundary spans in both orientations by independence of choices on the branches. For the subtree side the map from incoming edge vectors to subtree tensors has a kernel equal to the annihilator of the opposing span produced by that subtree. Hence a basis of the actual support is obtained by retaining boundary vectors from the complement modulo this kernel. To express a retained vector in child coordinates, expand the local array on it and project each outgoing edge to its subtree tensor image by the same kernel quotient. Within these small quotient coordinates the result lies in the tensor product of the two child supports by the displayed inclusion, so solve there in their retained bases. This also gives the coordinates of $f^*$ on a basis of $X_t^*$ at the root. Every array used is local or acts on a pair of explicit edge spaces. Zero supports are allowed.

Process supports from leaves upward in a fixed traversal. Normalize each as a subspace of its leaf ambient space or of the product of the two already normalized children. Apply the winning movement to all pending data, including the witness updates above, and restrict to the full target stabilizer. Give the normalized support reduced basis coordinates in this small ambient space. The residual group now has a forced representation on it. Build a fresh optimal flag there by Theorem 1 of [optimal factor images](../OptimalFactorImages/README.md). Pending inclusions into higher products are updated by the actual basis changes on the child supports. In detail, the movement between an old support and its new model is obtained by applying the two child movements to its inclusion matrix and solving in the new inclusion matrix. Leaves use the external or state action directly. Propagating such changes through the tree updates root coordinates and hence $R$, without expanding $D$.

Finally normalize $R$ in $W_t^*\oplus U_{\rm root}$. For a nullary operation use a fixed copy of $F$ as the root ambient factor and skip the support steps. After moving to the target, replace $W_t$ by the based space $R^*$ and use the evaluation maps from the old $W_t$ and from $D$. Record these maps and the inclusion of the old space. The evaluation on $D$ is given by dualizing the local support inclusions and the root projection of the basis of $R$. It is therefore compressed. Recover the embedding of $R^*$ into $X_t$ by the coordinates of $u^*$ in the normalized basis of $R$, followed by duality. Rebuild an optimal flag on $R^*$ for the residual group using its forced dual action. Other current reachable models remain unchanged.


## 4. Completeness of the normalization

We verify inductively that the residual group on external spaces is exactly the set of movements compatible with the evaluation data processed so far, with unique actions on all reached spaces. The assertion is empty at the start. For one visit the new space is generated by the old target and the image of the operation on the current arguments. Hence a movement compatible with the old record extends precisely when $h_t\oplus h_D$ carries $\ker u$ to the target kernel. Equivalently its dual action carries $R$ to the target row space. The induced map on the new space is unique. Every support used in processing $R$ is intrinsic to it, so all support stabilizations retain every possible comparison between the respective normalized values. Conversely matching $R$ after matching its supports gives exactly the required extension. This proves the induction.

At each normalization two choices of transporting movement differ by a member of the full target stabilizer. The updated pending maps therefore remain in a single orbit under that group. The actual reduced state bases do not affect the procedure, since postcomposing $u$ by a state isomorphism preserves its row space, and the updated embeddings then differ by that same state isomorphism. Thus the normalized record and stopping dimensions are canonical for the behavior orbit.

Cycle through the labels in fixed order until a complete pass causes no increase of dimension. All embeddings of old into new models are injective. Each strict growth therefore contributes to the sum of the reduced state dimensions. In the final pass the actual reached spaces are unchanged throughout, since each contains its predecessor and has the same dimension. They are closed under the operations, so reachability gives the full $X_s$. Each label was visited on the full spaces during that pass. The recorded inclusion maps during the pass are now isomorphisms. Use them to transport the label maps to the final based models on all their slots. This yields the complete normalized transitions. In particular the residual group preserves these transitions with the forced state maps. Conversely every movement preserving the full transitions preserves the preceding reachability records, by induction from zero using the images at each visit.

Transport the ordered observations by the final embeddings and normalize them as vectors on the dual models under this residual group. The transitions remain fixed during these movements because the state actions preserve them jointly with the external movements. The final group thus consists of precisely the external stabilizer of the reduced behavior by uniqueness of the reduced state isomorphisms. Conjugate back by the recorded witness when returning the stabilizer on the input. Two inputs in the same orbit give identical normalized transitions and observations, and any two inputs giving identical final models are equivalent by the witnesses. Network coordinates can be put back on the original layouts by the same minimum support procedure in fixed traversal order. Starting with the canonical final-pass inclusions gives deterministic arrays. Contracting and resplitting redundant degree-two nodes uses the same flattening rank on the repeated cut. This attains all stated minima.

## 5. Cost

The number of visits, local support steps and recorded maps is polynomial in $N$. For subgroup operations retain the faithful action on the direct sum of external spaces with the initial optimal flags. On every already normalized reachable or support space use the flag obtained when it was constructed. Restrictions to smaller subgroups do not increase any factor order. The next subspace operation needs at most a two-factor tensor flag of image bound $M^2$ or a direct sum flag. New flags depend only on the current based subgroup images and are computed in polynomial time in $qN$. Generator lists can be reduced after each step by the faithful membership operations. This proves Theorem 2.

For Theorem 1, all residual groups are subgroups of $G$, so the lower central and order hypotheses hold for them and their images. All reachable and support dimensions are at most $n$. Apply [optimal factor images, Theorem 2](../OptimalFactorImages/README.md) to each such representation. This proves the given bound. $\square$

## 6. A separation from the action on whole answers

Over $\mathbb F_3$ take $r$ independent two-dimensional external spaces $V_i$, each with its signed monomial group of order eight, and another external space $W=F^r$ fixed pointwise. Use one state space $F^r$ with the operation
$$
 (x_1,y_1,\ldots,x_r,y_r,w)\longmapsto
          \left(\prod_{i=1}^r x_i^{\mathsf T}y_i\right)w,
$$
where $x_i,y_i\in V_i$, together with a unary cyclic shift on states and first-coordinate observation. Use a layout that pairs the two vectors of each $V_i$ first. The full state space is reachable and observable by shifting. The output cut of the displayed operation has rank $r$. Thus both state dimension and a minimum bond dimension grow.

The external group has class two and exponent four. Each $V_i$ is irreducible since the two diagonal sign changes distinguish its coordinate lines and the swap exchanges them. The tensor representation on the paired argument slots of one response already has image order $4^r$. In fact each $g_i\otimes g_i$ is scalar only for $g_i=\pm1$, in which case it is the identity, and a tensor product of invertibles is scalar only if every factor is scalar. Dualizing does not change this count. The response itself is invariant. The argument in Theorem 1 uses only polynomial image bounds on actual spaces even though the simultaneous action on the full array of argument coordinates has exponential order.
