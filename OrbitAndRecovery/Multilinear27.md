# Canonization of mixed tensors by local flattening ranks

Fix a finite field $F$ of order $q$ with ordered coordinates. The same large vector space can occur in many primal and dual positions. The parameter here measures each constituent tensor separately. The total dimension spanned by the supports at any one space is unrestricted.

We use the idea of retaining the full coset at each projection from [Curticapean, Section 3.2](https://hexagonmath.org/pdf/2612.07401v1). A map defined only on an earlier subspace is represented by an arbitrary extension, with its ambiguity absorbed as an additive subgroup acting separately on small blocks. This lets us synchronize arbitrarily many small support spaces inside one large space. We obtain actual canonical representatives, a distinction discussed in [Ganz, Invariants versus Canonical Forms](https://hexagonmath.org/pdf/2612.00981v1). For background on tensor network ranks see [Ye and Lim](https://arxiv.org/abs/1801.02662).

All ranks below are ordinary matrix ranks. The proofs are independent of any graph rank-width canonization assumption. We use standard polynomial-time permutation group operations on explicit finite domains, including orbit transversals, point stabilizers and generator reduction by stabilizer chains. Object indices, slots and ambient spaces are ordered. Permutations of these indices are outside the theorem.

## 1. Subspaces under correlated block actions

**Theorem 1.** Let $E=\bigoplus_{j=1}^m E_j$ with $\dim E_j\le b$, and let $H\le\prod_j {\rm GL}(E_j)$ be given by generators. A subspace $W\le E$ given by a basis has a canonical orbit representative under $H$, with a transporter to it and generators of the stabilizer, in deterministic time $q^{O(b^2)}N^{O(1)}$, where $N$ is the written length and $b\ge1$. The same holds for ordered lists of subspaces on different subcollections of the blocks, with one common movement.

*Proof.* Use the faithful action on the disjoint union of the vector sets. A canonization step moves the current datum to a chosen representative and keeps its full target stabilizer inside the previously allowed group. Two choices of a successful movement give remaining data related by that stabilizer. Thus successive equivariant pieces can be processed in order. Keep movements on all blocks, even those invisible to the current test.

Process the projections of $W$ to successive prefixes. Write $A$ for the sum of the earlier blocks, $B$ for the next block and $U\le A$ for the already normalized projection. The new projection $P\le A\oplus B$ determines
$$
 K=\{y:(0,y)\in P\},\qquad
 f:U\longrightarrow B/K,\qquad f(x)=y+K\quad ((x,y)\in P).
$$
These data determine $P$ exactly. First normalize $K$ by taking the least reduced basis in its orbit, of size at most $q^{b^2}$, and restrict to the full stabilizer. Use the resulting fixed quotient coordinates. For the remaining group $J$, write $a_h$ for the action on $A$ and $c_h$ for that on $B/K$. It acts on $f$ by $f\mapsto c_h f a_h^{-1}|_U$.

Extend $f$ linearly to $L:A\to B/K$. Every extension differs by an element of
$$
 Z=\{z:A\to B/K\mid z|_U=0\}.
$$
This space is invariant under $J$. Act on extensions by $L\mapsto c_h L a_h^{-1}+z$, using the semidirect product of $Z$ by $J$. The extensions reached are precisely all extensions of maps in the orbit of $f$. A generator set uses the given linear generators and translations by a prime-field basis of $Z$.

Represent this group on the earlier faithful domain for $H$ together with the disjoint union of the sets $\operatorname{Hom}(E_j,B/K)$ for the earlier blocks. On the latter sets use the displayed affine action restricted to the corresponding block. Each set has at most $q^{b^2}$ points. The first domain remembers $h$ even if it acts trivially on extensions. Normalize the tuple of restrictions of $L$ by always selecting the least feasible next point and passing to its stabilizer. Project the final stabilizer back to $J$. This gives exactly the stabilizer of the normalized map on $U$, since any $h$ fixing that restriction can be corrected on the chosen extension by a translation vanishing on $U$. The same projection of a winning movement gives a transporter. Apply it to the entire current input and continue.

At the last prefix the projection is the whole subspace. Previously normalized prefixes are determined by it. Each step uses only polynomially many operations on the stated domains, and the group on the original domain can be reduced to polynomially many generators after each step. Inactive blocks remain in that domain throughout. This proves the time bound and the ordered-list assertion. $\square$

## 2. Mixed tensors with unbounded reuse

Let the ambient spaces be $V_i=F^{n_i}$, $n_i\ge1$, with explicit bases. An input is an ordered family of dense tensors. Each slot is specified as $V_i$ or $V_i^*$, with any repetitions. One movement $g_i$ acts by $g_i$ on vector slots and $g_i^{-{\mathsf T}}$ on covector slots throughout the family.

For a nonzero tensor choose a rooted full binary tree whose leaves are its labeled slots. At each nonroot node take the flattening rank between its descendant slots and the other slots. Give the root rank one. The width of a tensor is the minimum over these trees of the largest rank. Zero tensors and scalars need no tree. Write $r$ for the maximum of one and the widths of the individual tensors.

**Theorem 2.** Canonical representatives, maps to them and generators of the full stabilizer under $\prod_i{\rm GL}(V_i)$ can be found in deterministic time
$$
 q^{O(r^2)}N^{O(1)}.
$$
Neither trees nor a bound on the number of slots are needed. There is no parameter for the dimension spanned by the supports of different tensors at one site.

*Proof.* Retain zero flags and scalars literally. For each nonzero nonscalar tensor choose an invariant optimum tree. All subset flattening ranks are unchanged by the allowed transformations. On $d$ slots of dimension at least two, a subset recurrence minimizes the largest rank by trying all binary splits and taking the maximum of the current rank and the two child optima. Break ties by fixed slot order. This takes $3^d$ times a polynomial in the dense length, hence polynomial since $2^d$ does not exceed that length. Temporarily omit dimension-one slots, then attach them singly above the chosen root in slot order, retaining them in the final tree. Removing those leaves and suppressing unary nodes cannot increase the optimum, and reattaching them adds only ranks one. If all slots are one-dimensional use any fixed binary tree.

At a node $v$ let $S_v$ be the image in its descendant tensor product obtained by contracting against all complementary linear functionals. At the root use the span of the tensor with the tensor itself as distinguished basis vector. For children $a,b$,
$$
 S_v\subseteq S_a\otimes S_b .
$$
Indeed the original tensor lies in the product with the $a$ factor restricted to $S_a$ and also with the $b$ factor restricted to $S_b$. In bases adapted to these subspaces both restrictions hold simultaneously, and contracting the remaining factors gives the inclusion.

Use coordinate spaces $E_v$ of the corresponding dimensions and choose isomorphisms $j_v:E_v\to S_v$. Use the distinguished basis at the root. The inclusion gives a core $C_v:E_v\to E_a\otimes E_b$ with $j_v=(j_a\otimes j_b)C_v$. Leaf maps are injections into the indicated ambient spaces or their duals. For a one-slot tensor its sole leaf is the root, with its distinguished basis. All data so far follow by ordinary linear algebra of polynomial size.

For each site $i$ combine its primal and dual leaf maps by direct sums on their sources, obtaining
$$
 P_i:E_i^+\to V_i,\qquad Q_i:E_i^-\to V_i^*.
$$
Use the following data instead of the ambient maps:
$$
 \ker P_i,\qquad \ker Q_i,\qquad M_i=Q_i^{\mathsf T}P_i .
$$

**Extension claim.** For fixed leaf coordinates these three data and $n_i$ classify the pair under the ambient general linear group, with reconstruction by ordinary linear algebra.

Drop the index $i$. Let $U,W$ be the quotient spaces specified by the two kernels, with the first independent images of coordinate vectors as ordered bases. The pairing induces $m:U\to W^*$ of rank $t$. Write $a=\dim U,b=\dim W$. A realization gives an injection $p:U\to V$ and a surjection $l:V\to W^*$ with $lp=m$. Split $U$ into $\ker m$ and a complement. Take a basis of $pU$ in this order. Append lifts through $l$ of a basis of a complement to $mU$ in $W^*$. Finish by completing $p(\ker m)$ to a basis of $\ker l$ with $n-a-b+t$ extra vectors. Applying $l$ shows that we have a basis of $V$. In it both maps have prescribed matrices using deterministic choices on $U,W^*$, independently of the lifts. The dual injection is the transpose of $l$. This proves the claim.

Allow the product of the groups $\mathrm{GL}(E_v)$ with root actions trivial. Replacing $j_v$ by $j_v h_v^{-1}$ changes each core by
$$
 C_v\longmapsto (h_a\otimes h_b)C_v h_v^{-1}.
$$
Each kernel moves by the corresponding direct sum of the $h_v$, and the pairing changes by inverse transpose on the left and inverse on the right. First normalize the ordered cores, then the kernel list by Theorem 1, then the ordered individual leaf-pair blocks of every pairing matrix. Each core uses at most three node groups and each pairing block at most two, so its orbit has at most $q^{3r^2}$ elements. Use orbit search on these data while retaining the full group on the disjoint union of all node vector sets. At every step apply the successful movement also to the pending data. The resulting tuple is canonical under the node group and all winning movements are available as a coset.

Reconstruct canonical leaf maps by the extension claim, then contract the normalized cores with them. This gives an actual canonical family. Indeed the support spaces are intrinsic, so equivalent inputs give coordinate data in the same node orbit. Conversely coordinate changes cancel along every contraction, and the final leaf normalization is realized by the same ambient maps on all occurrences. Lifting the winning coordinate changes through the extension claim supplies the required ambient transporter.

For the stabilizer, use the node stabilizer of the input data, obtained by conjugation. For each generator $h$, lift it at each site to $g$ satisfying $gP=P h_+$ and $g^{-{\mathsf T}}Q=Q h_-$, where $h_+,h_-$ are the sums of the leaf movements. The extension claim ensures these lifts exist. The core equalities imply by induction that the lifted maps fix the tensors. Conversely every ambient stabilizer induces such node maps on the intrinsic support spaces, with the root fixed. The remaining kernel fixes $pU$ pointwise and satisfies $lg=l$. In a splitting
$$
 V=p(\ker m)\oplus R\oplus Y,
$$
take $R$ to complete the kernel of $l$ and $Y$ spanned by the lifts of the complementary basis in $W^*$ together with the chosen complement of $p(\ker m)$ in $pU$. The kernel acts by arbitrary invertible maps on $R$ modulo $p(\ker m)$, by arbitrary shears from $R$ into $p(\ker m)$, and by adding any vector of $\ker l$ to each lifted complementary basis vector in $Y$. It fixes the other basis vectors in $Y$. These operations generate by successive elimination, with elementary general linear generators and additive prime-field bases for the shears. They supply polynomially many generators even when the ambient dimensions are large. This proves the theorem. $\square$

## 3. Arbitrary joint determinant constraints

**Theorem 3.** Under the same bound we can require $(\det g_i)_i$ to lie in any fixed generator-given subgroup $D\le(F^\times)^I$, including simultaneous special-linear equivalence. Both canonical representatives and witnessing maps are obtained. For two inputs we can also specify an arbitrary coset of allowed determinant vectors and decide whether some equivalence realizes it, returning a witness.

*Proof.* Write $\delta$ for the determinant vector and $G$ for the original product. Let $c=gX$ be the canonical form from Theorem 2. Compute $A=\delta(G_c)$ from its generators. Canonize the coset $\delta(g)^{-1}AD$ by taking its least element $t$. A different $g$ changes nothing. For $Y=hX$ with $\delta(h)\in D$ use $gh^{-1}$ to see that $t$ remains unchanged. Let $s(t)$ scale the first axis in each ambient space by the specified component. The restricted canonical representative is $s(t)c$. Indeed $t\delta(g)$ belongs to $AD$, so there exists $k\in G_c$ with $t\delta(g)\delta(k)\in D$. Then $s(t)kg$ realizes the canonical form by an allowed movement. For two inputs with the same unrestricted form, determinants of equivalences are exactly the source-to-form transporter determinant divided by the target-to-form transporter determinant times $A$, so intersection with a prescribed coset gives the last assertion.

The determinant groups act faithfully by componentwise multiplication on a disjoint union of copies of $F^\times$. Greedy coordinate minimization and subgroup membership use ordinary stabilizer chains. For a decomposition into factors in $A$ and $D$, keep the two component actions alongside their product action, then lift the desired product through a stabilizer chain. To avoid large matrix-group lift tables, use the fact that the determinant group is abelian. Track each generated permutation by its exponent vector modulo $q-1$ in the input generators. Lift such an expression by fixed-order products of the given matrix lifts using binary powering. Coset intersection likewise amounts to expressing the quotient of the two representatives as a product of subgroup elements. $\square$

## 4. Configurations of small dimension or small codimension

**Theorem 4.** In the same ambient spaces allow any ordered list of additional marked subspaces, each of dimension at most $s$ or codimension at most $s$, mixed arbitrarily at every site. Under joint determinant constraints the resulting canonization and witness bound is $q^{O(\max(1,r,s)^2)}N^{O(1)}$. This includes arbitrary ordered configurations of points, lines and hyperplanes with the ambient dimension unbounded.

*Proof.* For a small subspace use a primal leaf injection having this image. For a small codimension use a dual injection onto its annihilator. Choose the smaller dimension, preferring primal at equality. Allow a fresh full general linear group on each of these source blocks. There is no parent core. Their coordinate ambiguity is exactly the allowed basis choice, so the extension claim, kernel canonization and stabilizer lifting apply verbatim. Recover a dual mark by taking its annihilator. Determinants are taken only on the original spaces. $\square$

For instance, an arbitrary ordered list of rank-one endomorphisms of one space and arbitrary selected subspaces of small dimension or codimension is covered. The sum of the endomorphisms can have full rank. None of the bounds use a simultaneous low-dimensional quotient for the whole family.


## 5. Simultaneous permutations of tensor occurrences

**Theorem 5.** Allow a generator-given permutation group $\Pi$ on the tensor occurrences, each orbit having size at most $p$. Assume that it preserves the ordered list of slot types within each occurrence. Different orbits can be coupled arbitrarily. With the same local width $r$, canonization and witnesses, including the determinant restrictions of Theorem 3, take
$$q^{O((pr)^2)}N^{O(1)}.$$
There is no factor exponential in the number of orbits. In particular one may prescribe that several lists use the very same unknown matching of their entries inside corresponding batches.

*Proof.* First canonize the tuple of discrete shape data under $\Pi$. The shape includes scalar or zero status, any scalar value, and for every remaining tensor its chosen tree and ranks. Work on one orbit of occurrences at a time, retaining the full stabilizer of all previous data. An orbit of tuples on one such block has size at most $p!$. Move the remaining input along with the chosen permutation. After this step every permitted permutation moves only occurrences with identical normalized shapes.

Form the node groups of Theorem 2 and extend their product by the remaining permutation group, permuting corresponding tree nodes. Keep the faithful permutation action on occurrences as a separate part of the domain. For each orbit of corresponding nodes take the direct sum of its coordinate spaces as **one** block of dimension at most $pr$. The combined action on these blocks is linear, including when the components are permuted. To retain any permutation kernel in Theorem 1 one can append the permutation modules of the occurrence orbits as unused blocks, of dimensions at most $p$.

For the ordered processing of cores, take one whole orbit of corresponding core positions as one datum. Its orbit has size at most $p!q^{3pr^2}$ by the local change-of-basis formula. The kernel subspaces are still on direct sums of whole blocks, since slot types are preserved. Apply Theorem 1 to them. Process each pairing between two whole leaf blocks as one matrix, with orbit size at most $q^{2(pr)^2}$. Orders on these batches are fixed by the least indexed position in each orbit of the normalized shape stabilizer, before imposing the later restrictions. At every step keep the full acting group on all domains.

The reconstruction is unchanged after transporting leaf indices by the chosen permutation. For stabilizers, a generator permuting occurrences is lifted using the correspondingly permuted leaf maps in the extension claim. The remaining kernel fixes all occurrence indices and node coordinates, so is exactly the ambient kernel already described. Equivalently any symmetry carries the intrinsic support spaces to the corresponding spaces in the permuted family and induces one of the allowed node movements. The determinant homomorphism ignores the permutation component because ambient spaces themselves stay fixed. Theorem 3 therefore applies. $\square$
