# Reading one moving projective frame for all three tensor determinants

Fix a finite field $k=\mathbf F_q$. For a tensor
$$
 T:X\times Y\longrightarrow Z
$$
use the convention $T'(P x,Q y)=R T(x,y)$. Invert the first two determinant requirements if passing from a covariant tensor. Assume one **spanning list of lines in $X$**, with line labels, and a corresponding target list. Label bijections must carry lines to their images under $P$, and may be subject to arbitrary explicit bounded-arity relations on the labels. Repetitions are allowed. There is no list or other auxiliary structure on $Y,Z$.

**Theorem.** Suppose the projection of the ordinary source automorphism group onto the labels has a base of bounded size. That is, fixing some bounded tuple of labels pointwise forces the identity permutation on all labels. Then comparison with all three prescribed determinants reduces deterministically in polynomial time to one ordinary explicit three-tensor comparison over $k$.

The base and all group information may be unknown. No connectedness assumption is made on the matroid of the lines. In particular, the kernel on the labels can project to a diagonal subgroup with arbitrarily many independent scalars, and there is no restriction on the residual linear actions on $Y,Z$.

The statement also applies directly to raw inputs when these lists and relations can be attached in deterministic polynomial time, with each ordinary comparison and each source automorphism extending to the attachments. Arbitrary tensors have no such assumed presentation in the unrestricted question. Over $\mathbf F_4$ this gives a sufficient condition for special-linear comparison and therefore for the corresponding special-unitary instances obtained by the Hermitian double construction of *Classical tensor actions and the remaining determinant question*.

## 1. Recording scalars over unknown label matches

We first prove a comparison construction independent of the tensor theorem. Let $\mathcal A,\mathcal B$ be ordinary objects with permutation labels and a one-dimensional space at each label, with chosen bases for describing maps. Assume the usual finite sets, relations and bounded-order tensor system model. All spaces and data are of explicit polynomial size. For the line lists above use the direct sum of the lines as a module over the label coordinate algebra, and its map to $X$ sending the chosen basis elements to the representatives of the lines. An isomorphism on labels is a permutation of primitive idempotents. The module map must carry the corresponding summands to one another, acting by scalars $\lambda_x\in k^\times$ in the displayed bases, and the map to $X$ ties them to $P$.

For each desired source label $i$, attach a **named scalar** $d_i\in k^\times$ acting on a private line. Write $\operatorname{Orb}(x)$ for the orbit of a label under ordinary source automorphisms, before these attachments.

**Recording lemma.** There are polynomial-size ordinary attachments with the following exact rule above every fixed ordinary comparison of the original objects.
$$
 d_i=\lambda_i\ \text{ if }\operatorname{Orb}(i)=\{i\},\qquad
 d_i\ \text{arbitrary otherwise}.
 \tag{1}
$$
All choices allowed by (1) occur jointly. The attachment needs neither the orbits nor the images of the labels.

**Proof.** Put $C=k^\times$. For each $i$ and each source index $h\ne i$, attach a family of $C$-torsors over the moving labels. Thus at each label $x$ the positions are indexed by $C$, with all right translations specified. Over the match $x\mapsto y$ the torsor map is multiplication by some $u_{i,h,x}\in C$.

At the identity position above $x$ place a copy of $\mathcal A$ pointed at $x$. At the identity position above $y$ on the target place a copy of $\mathcal B$ pointed at $y$. At all other positions on **both** sides place a copy of $\mathcal A$ pointed at $h$. These decorations are independent copies attached only by incidence to their position. Their original label sets are internal, with the additional point mark. They are taken before adding this construction. A trivial shift lifts since the given original comparison matches $x$ with $y$. A nontrivial shift lifts precisely when $x$ and $h$ belong to the same orbit. Indeed it sends a copy pointed at $x$ to one pointed at $h$, and a copy pointed at $h$ to one pointed at $y$. The latter comparison is available from the former and the fixed original comparison. All other pairs match identical copies.

At each moving label impose
$$
 \lambda_x=d_i\prod_{h\ne i}u_{i,h,x}.
 \tag{2}
$$
If $x\ne i$ the factor indexed by $h=x$ is unrestricted. For $x=i$ there is an unrestricted factor exactly when another point of its orbit exists. This proves (1), since all the shifts are independent except for the displayed products.

To implement (2), use the set of nonzero vectors in each one-dimensional space with scalar translations marked. Its labels are tied to the actual vectors by a map from the coordinate algebra sending idempotents to those vectors. Use analogous nonzero vectors on the named line. Successive multiplication relations in the chosen coordinates, separately over each moving label with the named line common to them, impose (2). Concretely, a ternary relation $ab=c$ in $C$ on three torsors is preserved by shifts $u,v,w$ exactly when $uv=w$. Intermediate products use fresh torsors over the moving labels. For an empty product simply identify the two shifts by equality. This uses fixed-arity relations. Decorations of moving positions use direct sums of the spaces with projections given by the position algebra, and sums of all required tensors supported on equal positions. Hence the permutations and the independent comparisons of decorations are exact. This proves the lemma. $\square$

## 2. Fixed-source diagonal information

Assume $q>2$, as otherwise all determinants are one. Choose a generator of $C$ and write $S=\mathbb Z/(q-1)$ for the exponent group. Choose basis representatives $v_1,\ldots,v_n$ from the source lines in $X$. Use these to index the basis labels as well, and put $V=(v_1,\ldots,v_n)$ in input coordinates. Fix representatives of all target lines too.

Let $\mathcal J$ be the group of ordinary source automorphisms fixing **every** label. The $X$ action is diagonal in the chosen basis. Write
$$
 J\le S^n,\qquad D\le S^3
$$
for the image of $\mathcal J$ on its diagonal exponents and its full triple of determinant exponents, respectively. These are images of the same group.

We use *Transport with arbitrary upper triangular labels*, Theorem and Section 6, only in its split diagonal source self-comparison case. Its hypotheses apply as follows. A diagonal label map preserves each extra listed line individually if and only if its entries coincide on the support of that line in the chosen basis. Thus the allowed diagonal group has immediate generators, one simultaneous scaling per equivalence class generated by these coincidences. The label relations are preserved automatically by fixing all labels. There are no further restrictions on $Q,R$ besides the tensor equations. Applying the cited generating description to this source self-comparison gives generators for $J$ and $D$, including the full fixed-label-map kernel contributions to $D$. This is deterministic polynomial preprocessing on the fixed source. No image sequence at the target will be supplied to that algorithm.

Choose invertible coordinates $L$ over $S$ with
$$
 LJ=\prod_{i=1}^n c_i S,\qquad c_i\mid(q-1).
$$
For example, use Smith reduction on the integer columns lifting the generators of $J$ together with $(q-1)I$, and reduce the unimodular row change modulo $q-1$. The coset of any $a\in S^n$ modulo $J$ is specified by the individual residues of $(La)_i$ modulo $c_i$. Lifting each residue to its least nonnegative integer, then applying $L^{-1}$, gives a representative of that coset.

## 3. Branches with a forced permutation

Take a conjunction over all source anchor tuples through the promised constant size, including the empty tuple, and within each a disjunction over all candidate images. In the branch require an ordinary comparison taking the anchor to those images. Include the same anchor matches in all further comparisons for the branch. A source tuple constituting a base will be called good. In that case on any nonempty branch the permutation $\pi$ of the line labels is unique, since any two comparisons differ by a source automorphism fixing the anchor.

For any **actual** $\pi$ in a branch, the set of exponents $a$ in the equations
$$
 P v_i=\gamma^{a_i}v'_{\pi i}
$$
is one coset of $J$, where $\gamma$ is the fixed generator. The determinant triple set on this same permutation is one coset of $D$. Indeed ordinary comparisons with permutation $\pi$ are a torsor under $\mathcal J$ by right composition. This statement does not assert that exponent and determinant choices are independent.

Use the following lists of ordinary guards as inputs to the arithmetic in Section 4.

* For each basis index $i$ and possible target label $j$, require the extra match $i\mapsto j$. The associated data are the coordinates of $v'_j$.
* For each row $i$ of $L$ and each residue $t$ modulo $c_i$, take an ordinary comparison extended by Section 1 on all basis labels, using the anchored objects. Require that
$$
 \left(\prod_l d_l^{L_{il}}\right)^{(q-1)/c_i}=\gamma^{t(q-1)/c_i}.
$$
This is a single scalar equation on the named lines, implemented by successive line products or the torsor multiplication relations. Its associated data are the powers $\gamma^{(L^{-1})_{ji}t}$ for each $j$, using the least nonnegative lift of $t$. Exponents are reduced modulo $q-1$.

On a good branch with a comparison exactly one choice in each list is possible. For the second type this follows from the recording lemma for singleton orbits and the coset statement. On any branch each actual comparison supplies a consistent set of successful choices, even if the lists have other successes. Indeed $d_i=\lambda_i$ is always allowed for all $i$ simultaneously.

## 4. From one representative to the full determinant coset

On a good nonempty branch take the product of the second-list values over all rows to obtain $\gamma^{a^*_j}$ for each $j$, where $a^*$ is the representative in Section 2. Then
$$
 P_*=(\gamma^{a^*_1} v'_{\pi 1},\ldots,\gamma^{a^*_n} v'_{\pi n})V^{-1}
$$
is the $X$ component of a genuine ordinary comparison inducing $\pi$. This follows because $a^*$ is in the actual exponent coset. Moreover **every** lift of $P_*$ through the raw tensor equation works with this same $\pi$. The list and label restrictions involve only $P_*$ and $\pi$.

Use *Variable targets in quiver isomorphism by arithmetic branching programs* to find one such lift $(P_*,Q_*,R_*)$ and read its determinant triple $v$ in exponent coordinates. In detail, use the arrows $T(v_i,-)$ on the source and $T'(P_*v_i,-)$ on the target. Quiver isomorphism is precisely the condition on $(Q_*,R_*)$ by bilinearity. Require its success bit and require
$$
 \tau\in v+D
$$
for the prescribed exponent triple $\tau$. This test has fixed size since $S^3$ has fixed order. The coset statement proves necessity and sufficiency. We do not insist on simultaneously realizing the particular exponent choice $a^*$ and the prescribed determinants. A final precomposition in $\mathcal J$ changes the determinants to the required values and may change the chosen diagonal entries.

For clarity, these arithmetic steps take place inside ordinary comparisons. Determinants, entry products and the variable-target calculations have polynomial-size arithmetic branching programs with only a bounded number of program substitution layers. Discrete values over a fixed field use fixed tables by equality indicators. As in Section 2 of *Two projective frames with bounded point stabilizers on the lists*, multiply $x$ by an input with possible values $c_j$ by imposing
$$
 x=\sum_j x_j,\qquad y=\sum_j c_j x_j,\qquad
 x_j=0\text{ unless guard }j\text{ succeeds}.
$$
The result $y$ is forced on good nonempty branches. The equations use additive groups of the field as translation variables. A guarded zero restriction is implemented by decorating zero with the source of the guard and all other positions with its target, identically on both sides. Add the incoming contributions along paths from the unit start value, requiring the final success bit to equal one. No guard is decided in advance.

If a prescribed comparison exists, for every source anchor take its actual images and route every split according to the compatible choices from that comparison. The coset argument then works exactly as before for this chosen $\pi$, regardless of other choices available on this branch. Conversely the anchor conjunction contains a good tuple. Its successful branch forces the true arithmetic, yielding a prescribed comparison.

All systems have polynomial size. Use separate names for conjunctions and a family of binary translation variables summing to one for each disjunction, each forced zero unless the corresponding comparison succeeds. The number of successive decoration layers is bounded, and all constructions have bounded tensor order. Packing by *One three-tensor carrying three arbitrary determinant characters* with zero character weights gives the claimed same-field output.

The role of the recorders is to read monomials in the scalars without prescribing the full target permutation in advance. The local pointed tests alone would only read marginals, which need not expose the equations of a diagonal subgroup of unbounded codimension.
