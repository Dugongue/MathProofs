# Near comparisons and hidden rank-one reversals

Throughout $k=\mathbb F_3$. The sign of a linear isomorphism of based spaces is its determinant in $\{1,-1\}$. Ordinary tensor isomorphism (TI) uses independent general linear maps in the three slots. On named diagrams one may require a vector image or a subspace image by adjoining a pin or the domain of a subspace inclusion. Subquotients use inclusions and quotient projections. All named tensors have at most three legs. Such queries reduce in polynomial time to ordinary TI by the packing in the following description and [Chen et al., Theorem 4.1](https://arxiv.org/pdf/2306.03135). In brief, identify named spaces inside a direct sum by their projections, encode named operators with an index space fixed by a shift and first vector, and place bilinear arrows on separate ports tied to their domains by identities. This gives a bounded signature.

Recovering a single near comparison and detecting a hidden reversal have different query costs even for rank-one displacements. We give positive results using actual comparison queries, then a limitation for algorithms restricted to querying auxiliary constraints on the hidden matrices. The limitation gives no lower bound on ordinary reductions reading the input tensors.

## 1. Recovering near actions

**Proposition 1.** Suppose that, on a designated vertex, every comparison $g$ satisfies $\operatorname{rank}(g-R)\le r$ for a given invertible reference $R$. With $3^{O(r)}\operatorname{poly}(N)$ work including ordinary TI decisions one can reject an empty comparison or recover a feasible matrix on this vertex. The procedure can be repeated on arbitrarily many designated vertices under the same bounds. It gives the sign on any determinant product fixed across comparisons.

Test ordinary feasibility first. Maintain simultaneous pins $g(v)=R(v)$ on a subspace $U$, initially zero, always preserving feasibility. While $\operatorname{codim}U>r$, take any $(r+1)$-space disjoint from $U$. Each remaining comparison agrees with $R$ on at least one nonzero vector there. Try all such pins and keep a success. At termination all remaining actions induce invertible maps between the two quotients by $U$ and $R(U)$. Determine their values on successive basis vectors by trying at most $3^r$ images each, keeping a feasible pin. This gives the determinant after the two changes of frame.

For actual matrices choose splittings and pull the target back by one extension of this quotient map and of $R|_U$. All remaining matrices on this vertex have form $I+D$ with $D$ a map from the quotient into $U$. To test a scalar entry of $D$ at quotient vector $v$ and nonzero covector $\lambda$ of $U$, pin the image of a lift of $v$ modulo $\ker\lambda$. This quotient pin is legitimate because $U$ is fixed pointwise. The image is specified by the original lift plus a vector of $U$ with the requested scalar. Keep feasible answers for all entries. $\square$

In particular a hidden singleton of displacement rank one admits polynomial recovery. The promise on **all** comparisons is important for preserving a good continuation.

### A test using the two input tables

Here the following weaker existence promise suffices. Use a list of candidate reference triples and pull back the target separately for each triple. Write $T,T'$ in the common bases and $g=(g_A,g_B,g_C)$ for an actual transporter after this pullback. For each slot $A$ mark integers $r_A,s_A$ and subspaces $W,W'\subseteq A^*$ of dimension at most $w$, referring respectively to the source and target. The notation is repeated cyclically. For a triple intended to cover $g$, require in each slot

* $\operatorname{rank}(g_A-I)\le r_A$ and $\operatorname{rank}(g_B-I)+\operatorname{rank}(g_C-I)\le s_A$,
* $g_A^tW'=W$ and $W$ contains all labels $\xi$ with $\operatorname{rank}T(\xi)\le 2s_A$, where $T(\xi)$ contracts the $A$ slot.

One can take $W=W'=0$ if the nonzero contraction ranks exceed the threshold. The rank condition may be a promise.

**Proposition 2.** With $3^{O(w+\max r_A)}\operatorname{poly}(N)$ work per reference and ordinary TI, one can return a subset of the true sign triples containing the sign of every covered comparison. Thus if every attainable triple has even **one** covered representative, one recovers the full sign set. For the fixed-sign problem a single covered comparison suffices. Uncovered comparisons with other signs are permitted in the first conclusion.

Indeed put $D=T'-T$. For every $\alpha\in A^*$,
$$
 \operatorname{rank}\big(D(\alpha)-T((g_A^t-I)\alpha)\big)\le s_A
$$
by telescoping the changes in the other two slots. Thus the set of labels with $\operatorname{rank}D(\alpha)\le s_A$ contains $\ker(g_A^t-I)$ and is contained in $(g_A^t-I)^{-1}W$. The latter is linear, even if the tested set is not. Build a space $J$ of codimension at most $r_A$ spanned by passing labels by searching successive disjoint $(r_A+1)$-spaces as above. A failure discards this reference. All covered maps obey
$$
        g_A^tW'=W,\qquad g_A^t\alpha\equiv\alpha\pmod W\quad(\alpha\in J).
$$
These constraints are expressed on dual spaces with the comparison direction reversed. Pin the subspaces and the indicated images on quotients. For any solution $J\cap W'=J\cap W$, and the map from $(W'+J)/W'$ to $(W+J)/W$ is fully determined. The two remaining steps of this flag have dimensions at most $w$ and $r_A$. On each step add the exterior powers with the wedge maps from a vector times the previous power. Surjectivity on spanning products forces the induced maps, and the last power gives the determinant on a line. Dimension zero contributes one. Try the bounded number of signs on these lines, using all three flags simultaneously. Multiply by the known middle determinants, frame corrections and reference signs. Every successful assignment is genuine and every covered comparison survives. $\square$

The references are an explicit hypothesis. No general construction of a short covering list is asserted.

## 2. A sharp exponential rate even for a hidden reflection

Let $V=k^n$. A reflection is an involution with a one-dimensional negative eigenspace. The hidden group is either trivial or $\{I,h\}$ for one unknown reflection. A query gives two diagrams of width at most $W$ (maximum vertex dimension, including $n$), with $b$ or fewer distinguished copies of $V$. It asks whether a comparison exists in which each distinguished map independently belongs to the hidden group. Auxiliary vertices and relations are unrestricted in number. Assume $b\ge1$.

**Theorem 3.** Worst-case success at least $2/3$ for deciding whether the hidden group has a negative element requires
$$
                 \Omega\left(\frac{3^n}{bn W^3}\right)
$$
adaptive queries. Conversely $O(3^n)$ queries suffice. For polynomial $b,W$ this determines the exponential rate. An identity comparison is known in either case, and a singleton consisting of either matrix is easy by Proposition 1.

For background see [single coset probes](../IntermediateProblemsInTensorOrientation/fourteen-probes.md) and [coupled probes](../FixedSignsAndDescentInTensorComparison/fifteen-probes.md). The balanced involution estimate there does not apply here. In fact an arbitrary coset missing the identity can hit a constant fraction of reflections by imposing a negative sign on a preserved hyperplane. The proof uses bounded width on **subquotients**.

We use the [finite-field width theorem](../ArithmeticObstructionsAndDeterminantConstraints/next-geometry.md). For sufficiently large $m$, if $W<\binom m{\lceil m/3\rceil}$ an automorphism projection containing $\mathrm{SL}_m(3)$ is all of $\mathrm{GL}_m(3)$. This applies also after additional pins, intersections, subquotient vertices and identifications by named linear maps, as long as none raises the width. Specifically an intersection of two projections is represented by disjoint auxiliary data sharing the distinguished vertices. Conjugation is achieved by rebasing those vertices.

### Reflection groups in one irreducible factor

Let an irreducible group $J\le \mathrm{GL}_m(3)$ be generated by reflections. We show that either $J$ contains $\mathrm{SL}_m(3)$ or it contains at most $3^{m+1}$ reflections.

For $v\ne0$ set
$$
 F_v=\{f:f(v)=0,\ I+vf\in J\},\qquad K_v=F_v^\perp.
$$
These are vector spaces equivariant under $J$. All reflections with the same negative vector $v$ have form $I+vf$ with $f(v)=1$. Taking products of two such reflections shows their functionals differ by a member of $F_v$. If all $\dim F_v\le1$, the bound follows.

Otherwise let $S$ consist of the vectors maximizing $\dim F_v=t\ge2$. This set spans by irreducibility. Put $d=m-t$. For $v,w\in S$ with $w\notin K_v$, conjugate the transvections of direction $w$ whose functionals kill $v$ by a transvection sending $w$ to $w+v$ along $v$. Dividing by the original transvections gives
$$
             F_w\cap v^\perp\subseteq F_v,\qquad K_v\subseteq K_w+kv.
$$
If $v\in K_w$, equality of $K_v,K_w$ follows, a contradiction. Thus the outside relation is symmetric, and adjacent vectors in this graph satisfy $K_v+kw=K_w+kv$ with intersection $K_v\cap K_w$ of dimension $d-1$.

For fixed $v$ and a neighbor $w$ choose $z\in S$ outside $K_v+kw$, possible since $d+1<m$. The vectors $w,z$ are adjacent, and
$$
 K_w\cap K_z\subseteq (K_v+kw)\cap(K_v+kz)=K_v .
$$
By dimensions all three pairwise intersections agree. The same argument using $z$ as the auxiliary neighbor covers every neighbor in $K_v+kw$. Hence the intersection is constant on each connected component.

The component spans form a direct sum. Indeed every $F_v$ annihilates all other component spans. Any vector in one span and in the sum of the others is therefore killed by all $F_v$, $v\in S$. Their common annihilator is zero by irreducibility. Each component has a neighbor pair by spanning and hence spans at least two dimensions. The components are permuted by $J$, but a reflection cannot move such a summand to a distinct one since its difference from identity has rank one. The generators thus preserve every component span. Irreducibility leaves one component. The common intersection is now invariant and proper, so zero. Thus $d=1$ and $J$ contains every transvection in the directions of a basis from $S$, proving the assertion by elementary elimination.

### Peeling small factors

Fix a test rejecting the all-identity tuple. Its unrestricted projection is empty or a coset of some $H\le \mathrm{GL}(V)^b$. For each reflection $h$ that hits the test, choose one accepted tuple $x_h$ with entries $I$ or $h$. Write $\mathcal X$ for this collection. We prove
$$
           |\mathcal X|\le Cbn W^3\,3^n
$$
for an absolute constant $C$.

Start with trivial flags in each coordinate. For the current collection refine each flag to a composition series under its projected generated group. Each $x_h$ in a coordinate acts trivially on all factors or as a reflection on exactly one, because a flag preserved by a reflection decomposes into its two eigenspaces at every step. Call the latter factor active for that tuple. The induced groups are irreducible and generated by reflections on any factor ever active.

Call an active factor of dimension $m$ bad if below the fixed dimension threshold for the width and group arguments, if $W\ge\binom m{\lceil m/3\rceil}$, or if the induced group does not contain $\mathrm{SL}_m(3)$. For a fixed bad factor $U'/U$ the number of tuples activating it is at most $C W^3 3^n$. Indeed a given induced reflection lifts to at most $3^{n-m}$ reflections of $V$. Fix its representation $I+\bar v\bar f$. The negative vector lifts into $U'$ with prescribed class, and the functional vanishes on $U$ with prescribed restriction to $U'/U$. This gives $3^{\dim U}$ and $3^{n-\dim U'}$ choices respectively. Use the irreducible estimate above, or at most $3^{2m}$ induced reflections when the dimension is small or the width is large. In the latter cases $3^m\le C W^3$ by $\binom m{\lceil m/3\rceil}\ge3^{\lfloor m/3\rfloor}$ (choose one point from each disjoint triple and a fixed leftover point when necessary).

Remove all tuples activating a chosen bad factor and refine again. That factor thereafter has trivial action by every remaining tuple, also on all its refinements. Hence at most $bn$ such removals are needed, by counting dimensions of the intervals rendered trivial in the flags. It remains to rule out a nonempty collection with only good active factors.

### Separating linked factors

Suppose such a collection remains and choose $x$ in it. Replace $H$ by $H\cap xHx^{-1}$ and intersect also with the flag stabilizers, calling the result $K$. Then $x$ normalizes $K$, $x\notin K$, and $K$ contains $xy$ for every remaining tuple $y$. Indeed the original coset is $xH$, and $yx=(xy)^{-1}$. Consequently $K$ contains the subgroup of even words in the remaining tuples and in particular the derived group of the group $J$ that they generate. The group $K$ is itself a diagram projection of the same width.

Index active factors by $i$. Their projections $\pi_i(J)$ are full general linear groups, by goodness and the presence of a reflection. On the other factors the group acts trivially. For two active factors, $\pi_i(\ker\pi_j)$ either contains the special linear group or is central. To recall the normal-subgroup argument, a noncentral element has a nontrivial commutator with some transvection, since the centralizer of elementary matrices consists of scalars. This commutator differs from the identity by rank at most two and hence fixes a nonzero $v$ in dimension at least three. If the difference image lies in $kv$ it is a transvection. Otherwise commuting once more with a suitable transvection along $v$ gives a nontrivial transvection. Its conjugates generate the special linear group.

In the central case every tuple active on $i$ is active on $j$. The reverse kernel image must also be central. Otherwise the subgroup fixing $i$ surjects onto at least the special linear group on $j$, so every element of the derived group can be corrected to fix $j$ without changing its action on $i$, a contradiction. Thus the two factors have identical sets of activating tuples.

Whenever the activating sets agree, the two representations of $J$ are isomorphic. In fact restrict the two coordinate representations to the subgroup generated by these common tuples. On the underlying copies of $V$ the generators then act by exactly the same matrices $h$. Each of the two chosen factors remains irreducible because all other generators act trivially there. In either composition series these common generators act trivially on every other factor, so the chosen factor is the unique nontrivial constituent. Jordan–Hölder gives an intertwiner which then works on all of $J$. This reasoning requires the same matrix $h$ on the active copies.

Group the factors by activating set. For a representative $i$ of one class, the derived group of $J$ projects onto $\mathrm{SL}$ there. Successively replace this subgroup by the group of its commutators with $\ker\pi_j$ for one $j$ from each other class. The result still projects onto $\mathrm{SL}$ at $i$ by perfectness and the kernel alternative above. It fixes all treated factors, since each kernel is normal. Thus $K$ contains lifts acting on this class by the same arbitrary special linear matrix through the intertwiners, and identically on all other factors.

In the diagram for $K$ pin every other factor pointwise and identify the chosen class by the intertwiners. The width theorem upgrades this isolated special linear image to the full general linear image. Multiplying over classes yields $z\in K$ agreeing with $x$ on every graded factor. Then $xz^{-1}$ is block unitriangular in every coordinate, of odd order. But it lies in the nontrivial coset of $K$ in $\langle K,x\rangle$ of index two, an impossibility. This proves the bound.

### Query consequence

There are $(3^n-1)3^{n-1}/2$ reflections by counting the negative line and complementary hyperplane. Follow the trivial-group transcript for any fixed random coins. Each query on that transcript that rejects the trivial group changes answer for at most the number bounded above. A query accepting the trivial group never changes. The probability of deviation on a uniform reflection is therefore at most $O(qbn W^3 3^{-n})$ for $q$ queries. Put half the prior on the trivial group and half on a uniform reflection. Absent deviations the fixed answer contributes at most half the mass. Averaging over the algorithm's coins proves the stated lower bound. Testing each line for a vector carried to its negative supplies the upper bound. $\square$

Thus an argument reducing the unrestricted problem through near alignments would still have to exploit information beyond auxiliary tests on a hidden reversal group. This obstruction is compatible with successful adaptive reductions on explicit structured tensors.

## 3. The square-root dependence for auxiliary tests

In the model of Section 2, the exponent in [the index bound](counting.md) has the right order even if the index loss is a small fraction of the ambient dimension squared. Let $2\le r\le n$, take $V=P\oplus Q$ with $\dim Q=r$, and let $H$ on $Q$ be the hidden group of Section 2. Give the procedure the decomposition and a complete based flag on $P$. On $V$ use the hidden group
$$
 \left\{\begin{pmatrix}A&B\\0&C\end{pmatrix}:
       A\in U_{\dim P}(3),\quad B\in\operatorname{Hom}(Q,P),\quad C\in H\right\},
$$
where $U$ denotes the upper unitriangular group. It has a negative element exactly when $H$ does. Its index in $\mathrm{GL}(V)$ has three-valuation
$$
             d=\binom n2-\binom{n-r}2-r(n-r)=\binom r2
$$
in either case. Every auxiliary query on this enlarged hidden group can be made with a single query on $H$. In each distinguished copy mark the flag in $P$, fix a generator of each successive line quotient and add the quotient map $V\to Q$, designating the map on $Q$ for the hidden constraint. These conditions give exactly the displayed group, with independent choices on the different copies. They raise neither the number of hidden copies nor the width.

The lower bound is therefore $\Omega(3^r/(brW^3))$. In particular with $n$ polynomial in $r$ and polynomial copy and width bounds, a $3^{o(\sqrt d)}\operatorname{poly}(n)$ query bound is impossible. The upper algorithm for one projection in [Section 3 of the index proof](counting.md) uses precisely allowed vector and quotient tests and so gives $3^{O(\sqrt{d+1})}\operatorname{poly}(n)$ here. Even with the displayed block information a method seeing only the answers to auxiliary tests cannot remove the exponential dependence on $\sqrt d$ in this model. The construction does not present explicit input tables for the unknown group.
