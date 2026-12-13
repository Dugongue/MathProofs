# Exact field-size threshold for rank preservation in a rank-one basis

## Theorem

Put $k=\mathbb F_q$ with $q>2$, $K=\mathbb F_{q^h}$ and $t=(q^{h+1}-1)/(q-1)$. Suppose a linear map on an $N$-dimensional matrix code over $k$ scales the elements of some rank-one basis by nonzero scalars, possibly after fixed left and right multiplications. If the map preserves rank after extension to $K$ and $N<t$, it extends over $k$ by left and right multiplication.

This bound is sharp. For $h=1$ the exact minimum dimension of a nonextendable diagonal rank isometry is $q+1$. For general $h$ the exact minimum is $t$. This is the diagonal condition on the basis alone. Requiring fixed transport of both supports of **every** word over $K$ instead gives the different sharp threshold $2t$ in the support theorem below.

## Sharp examples

Let $p_i$ represent all $t$ points of projective $h$-space over $k$, and take $v_i$ a circuit of length $t$ and rank $t-1$. Form $A_i=p_iv_i^{\mathsf T}$ in rectangular format $(h+1)\times(t-1)$. These are independent. Indeed for a relation with coefficients $a_i$, the vector entries of $a_i p_i$ must be the corresponding coefficients of the unique relation on the $v_i$ times a common vector. The $p_i$ lie on distinct lines, so this vector is zero.

On any proper subset of the indices with nonzero coefficients, the rank of the word is exactly the rank of the chosen $p_i$ since the corresponding $v_i$ are independent. A word with every coefficient nonzero has full row rank over $K$. Indeed any left evaluation kills some $p_i$ since a $k$-linear map from dimension $h+1$ to $K$ has nontrivial kernel. If the evaluation killed the word, the resulting relation on the $v_i$ would omit an index and be zero. This forces the evaluation itself to vanish. Thus arbitrary diagonal scalings preserve all ranks over $K$.

Any ambient extension would act by a scalar on the projective configuration and by a scalar on the circuit, so the scalings must all coincide. There is no transpose option in these dimensions. Choosing two different scalars attains the bound.

## Strengthening the avoidance step

Use the graph, circuits and notation of the large-field rank test below. All bases, circuit coefficients and extensions of functionals there can be chosen with respect to $k$-bases. The only use of field size was to avoid zero evaluations of a family of at most $|E|+1$ linear forms. For the longer cycle case, homogenize the affine parameters with one additional variable $s$. Replace each sum constraint $\sum\beta_e=1$ by $\sum\beta_e=s$, and include $s$ among the forms required nonzero. A successful assignment can then be divided by $s$. Choose the active matrix entries in $k$ as in the cyclic shift construction there.

By the [Bose–Burton theorem](https://backoffice.biblio.ugent.be/download/2140226/2140246#page=1), as explained in the support theorem below, fewer than $t$ nonzero $k$-linear forms can always be simultaneously nonzero at a point over $K$. At exactly $t$ the only failure occurs when the forms represent every point of a projective $h$-flat exactly once. We only need to exclude or directly handle that possibility when $|E|=N=t-1$.

### Longer cycles

If any active bundle has a single shared index, its weight form is proportional to $s$. This repetition excludes the exceptional list. Otherwise every active bundle has at least two shared indices. Choose two disjoint bundles on the original cycle. In each one, vary a pair of its shared parameters by opposite increments, preserving their sum and fixing all free functional-extension coordinates. This gives two independent directions. The form $s$ vanishes on both. Each weight form vanishes on at least one of the two directions. Indeed the only shared parameters it may use are those on one bundle or on bundles incident at a single vertex, by the three local rules of the construction. Choose the extensions of functionals by independent extra coordinates locally. A shared weight form on one selected bundle changes along its corresponding direction but not the other. Adding two such forms, one from each bundle, gives a vector in the span changing along both directions. Its projective point is missing. This rules out the exceptional list.

### An incomparable pair of circuits

In the parallel case with neither chosen circuit contained in the other, group the weight forms by the labels on their edges. The additional form to be avoided is $L=\sum_{e\in I}t_e/c_e$. The weight forms in a label group lie in the span of the shared $t_e$ for that group together with the free functional-extension coordinates for that group. Those extra coordinates are independent between groups. Each outside bundle is monochromatic and may be included in the corresponding group by giving it its own free coordinates. The only relation on the shared parameters is $\sum_I t_e=0$.

If each group spans a proper subspace of the full parameter dual, these at most $q-1$ subspaces together with the line of $L$ cannot cover the dual over $k$. Indeed each has at most a $1/q$ fraction of the points and all contain zero. The weight forms span the dual since the shared weights recover the $t_e$ and the others recover the functional values on a spanning list in each group. Here we take free extensions only to the span of the vectors actually tested. The dimension is at least two in the exceptional case. Hence the projective points cannot be complete.

If one group spans the full dual, at most one shared index lies outside it, by the single relation on the shared parameters. There must be one, by unequal labels. Now $L$ is a multiple of that single outside weight form, another forbidden repetition.

### A nested pair of circuits

The larger circuit covers $E$. The $t-1$ weight forms on the opposite side are nonzero multiples of evaluation on its local vectors $u_e$. Suppose these forms, together with the one additional form in the nested-case proof, represent the points of a full projective $h$-flat. The $u_e$ therefore represent every line of an $(h+1)$-dimensional vector space except one line $P$. The larger circuit, with relation coefficients $w_e$, gives just one column in the relation pairing. We can now use the entire column instead of a single entry.

Identify the quotient by $P$ with $k^h$. Every $k$-linear isomorphism of this quotient onto $K$ gives an evaluation $f$ on the local vectors, zero on $P$ and nonzero at every $u_e$. Put $z_e=f(u_e)/w_e$. The pairing vanishes. If it also vanishes after dividing by the $c_e$, the values $f(u_e)/c_e$ arise from another functional on the original $(h+1)$-space over $K$. Since those values are nonzero, its restriction to the rational points has kernel precisely $P$, by dimension and the missing-line description. It thus also factors through the quotient.

Consequently, if rank preservation holds, coordinate scaling by $1/c_e$ preserves the evaluation space of all linear functionals on the quotient. Indeed the $k$-linear isomorphisms $k^h\to K$ span all such $k$-linear maps. In bases this follows by subtracting the identity from elementary shears and single-coordinate nonidentity diagonal scalings. These evaluations describe exactly the extended row space of the projected vector list. Hence a linear endomorphism of the quotient over $K$ sends each projected $u_e$ to $u_e$ modulo $P$ scaled by $1/c_e$, by duality. The projected list contains every rational direction of the quotient. Preserving those lines forces a scalar, by using a basis and its pairwise sums, including the immediate one-dimensional case. All $c_e$ would coincide, contradicting the unbalanced parallel pair.

This completes the proof for every extension degree.


---

# A large-field rank test for extending rank-one generated isometries

## Theorem

Let $k=\mathbb F_q$ and let $C$ be an $N$-dimensional matrix code over $k$ with a basis of rank-one matrices. Suppose a linear isometry $\phi$ satisfies [Gorla and Salizzoni's Property 1](https://arxiv.org/pdf/2304.13341#page=4) over $k$, so two fixed invertible maps transport the individual row and column spaces.

If the scalar extension of $\phi$ **preserves rank** on all words over one field $K\supseteq k$ with $|K|>N+1$, then $\phi$ extends over $k$ by fixed left and right multiplication. The converse is immediate. The test over $K$ imposes no separate kernel or support conditions there.

For $q>2$ this field-size bound is within a constant factor of optimal in general. For each $h\ge1$ the projective-space examples in the support theorem below have $N=2(1+q+\cdots+q^h)$ and pass even the individual support tests over $\mathbb F_{q^h}$ without extending. In particular a fixed extension degree cannot suffice as $N$ grows.

In fact the proof only requires that, after fixed left and right multiplications, each member of a rank-one basis goes to a nonzero multiple of itself. No condition on the supports of the other words over the original field is needed under this weaker hypothesis. We use circuits of vector lists and the ranks of weighted pairings of their relation spaces.

## 1. Reductions

Undo the given support transformations over $k$. On a basis $u_i v_i^{\mathsf T}$ the map now acts by nonzero scalars $c_i$, since a nonzero rank-one matrix is determined up to scalar by its two factor lines. Equivalently one may start directly with a map diagonal on such a basis. If all scalars are one there is nothing to prove.

For a list of nonzero vectors, form its components by joining indices of each circuit, meaning each minimal dependent sublist. Different components have independent spans, since a union of their separate bases cannot contain a circuit. Two different indices in a component lie together in some circuit. For an elementary proof, choose a basis of the list and join each remaining index to the basis indices in its expansion. These are the same components since each star is a circuit and the different graph components span independently. Along a shortest path between two indices combine the fundamental relations of the nonbasis vertices on the path, with nonzero coefficients chosen successively to cancel all internal basis vertices. Each internal basis vertex meets exactly the consecutive pair on the path among those nonbasis vertices. A basis endpoint meets just its nearest nonbasis vertex, so both endpoints survive. Any relation supported inside this support has coefficients on the nonbasis vertices forced up to one common scalar by the internal cancellations. Thus the resulting relation is a circuit through both endpoints.

Form a bipartite multigraph whose left and right vertices are the components of the $u$ and $v$ lists respectively, and whose edges are the indices $i$, labeled $c_i$. Fixed left and right multiplication realizing the map exists exactly when $c_i=a_L b_R$ at every edge between vertices $L,R$. Indeed a linear transformation preserving all factor lines acts by one scalar throughout each component by the uniqueness of a circuit relation. Conversely those scalars can be implemented on the independent spans and extended on complements. The product factorization exists precisely when the products on alternate edges of every cycle agree, by propagation along a spanning forest. Two parallel edges count as a cycle.

Suppose the factorization fails. Restrict to an inclusion-minimal set $E$ of indices on which it fails, recalculating both component systems. Write $G$ for this new graph, and call a cycle unbalanced when its alternate products differ. For each vertex $a$ let $R_a$ be the space of linear relations on the factors in that component, with coordinates on its incident edges.

For nonzero $z_e\in K$ define a pairing matrix $M(z)$ between the direct sums of left and right relation spaces by
$$
 (r,s)\longmapsto\sum_{e\in E} z_e r_e s_e .
$$
Writing $U,V$ for the matrices of the two lists and $D=\operatorname{diag}(z_e^{-1})$, we have
$$
 \operatorname{rank}(UDV^{\mathsf T})
 =\operatorname{rank} U+\operatorname{rank} V-|E|+\operatorname{rank} M(z).
$$
Indeed the kernel dimension lost on applying $U$ to $D\operatorname{im} V^{\mathsf T}$ is the dimension of the left radical of this pairing, since $(\ker V)^\perp=\operatorname{im} V^{\mathsf T}$. Consequently we need only construct nonzero weights such that
$$
 \operatorname{rank} M(z)\ne\operatorname{rank} M((z_e/c_e)_e). \tag{1}
$$

## 2. A shortest unbalanced cycle

Choose a shortest unbalanced cycle. At each cycle vertex $a$ choose a circuit $H_a$ through its two designated cycle indices and fix a relation $w_a$ with this support. Their union covers $E$. Otherwise restriction to the union still connects the designated indices at every vertex and retains the unbalanced cycle, contrary to minimality. In particular no edge has both ends off the cycle.

At a cycle vertex $a$ let $P_a$ be those incident edges which belong only to $H_a$ among the chosen circuits. All other incident edges belong to a chosen circuit at the opposite endpoint, by coverage.

If the cycle has length at least four, all labels on each parallel bundle are equal, and no edge joins nonconsecutive cycle vertices. Indeed an unbalanced parallel pair is shorter, and a chord splits a cycle into two shorter cycles at least one of which must be unbalanced. At $a$ group the incident edges outside $P_a$ by the two neighboring cycle vertices. Both groups meet $H_a$.

For a cycle of length two every vertex outside the pair is adjacent only to one member of the pair, by coverage and bipartiteness. At either cycle vertex group the incident edges outside $P_a$ by their labels. At least two groups meet $H_a$ since both designated indices lie in both circuits with different labels.

### Splitting at a vertex with $P_a\ne\varnothing$

At every such vertex
$$
 R_a=K w_a\oplus R'_a ,
$$
where $R'_a$ is a direct sum of relation spaces each supported inside one of the groups just defined. In particular its entries on $P_a$ vanish.

Here is the proof. For any $p\in P_a$ a circuit avoiding $p$ can meet at most one group. Otherwise deleting $p$ still leaves the opposite chosen circuits intact, and one can use two indices in different groups of the new circuit as the incident cycle edges at $a$. They keep their old bundle labels in length at least four, or yield unequal labels in length two. Either way an unbalanced cycle survives.

Extend $H_a\setminus\{p\}$ to a basis by adding a list $J$ outside $H_a$. Replacing $p$ in this description by any $p'\in P_a$ gives another basis with the same $J$. For each nonbasis index $e$ outside $H_a$, its fundamental relation normalized at $e$ meets just the group of $e$ among the grouped edges. The relations obtained for different omissions $p,p'$ differ by a multiple of $w_a$, since they are supported inside $H_a\cup J\cup\{e\}$ with the same coefficient at $e$. This multiple is zero because both relations vanish on another group met by $H_a$. Hence these fundamental relations avoid every element of $P_a$. Together with $w_a$ they form a basis of $R_a$, proving the splitting.

## 3. The parallel pair case

Write $a,b$ for the two vertices and $I=H_a\cap H_b$. First suppose $H_a\subseteq H_b$, swapping the names if necessary. Then $H_b=E$, so $R_b$ has dimension one. Choose a functional on the entire list on the side of $a$, including all components on that side, and set each $z_e$ equal to its value there divided by $w_{b,e}$. Thus $M(z)=0$. After dividing by $c_e$ the pairing on $w_a,w_b$ evaluates that functional at
$$
 \sum_{e\in H_a} (w_{a,e}/c_e)u_e ,
$$
where $u_e$ denotes the local factor at $a$. This vector is nonzero by the unique circuit relation and unequal multipliers on the two designated edges. Avoiding at most $|E|+1$ proper hyperplanes makes this evaluation and every $z_e$ nonzero, proving (1).

Otherwise both $P_a,P_b$ are nonempty and we use the splitting at both vertices. Every bundle to an outside vertex has a single label. Indeed if two of its edges had unequal labels, their cycle-endpoint circuit already contains both by coverage. Joining them at the outside endpoint by any circuit gives an unbalanced pair supported entirely on that cycle-endpoint circuit, a proper subset of $E$. Choose variables $t_e$ on $I$ with $\sum_I t_e=0$. Set $z_e=t_e/(w_{a,e}w_{b,e})$ there. For each label group at $a$, prescribe a linear functional on its left vectors with values $z_e w_{b,e}$ at the indices of $I$ in this group. These indices are a proper subset of $H_a$, hence independent. Extend the functional to the remaining vectors in that group and define $z_e$ there by dividing its value by $w_{b,e}$. These new indices lie in $H_b\setminus H_a$. Do the symmetric construction at $b$ on its incident edges of $H_a\setminus H_b$. At each outside vertex use an arbitrary functional on its local vectors and divide the values by the coefficients of the unique opposite chosen circuit to assign the remaining weights. Thus all the relations there annihilate the opposite chosen circuit, even after dividing weights by the labels, since their bundle is monochromatic. Those relations pair trivially with the residual relations on the opposite side by the splitting.

The choices can be made with every weight nonzero and $\sum_I t_e/c_e\ne0$. Indeed these choices range over a linear parameter space, with arbitrary extensions off the prescribed spans. Every group on $I$ is a proper subset, so its $t_e$ vary freely. Every nonzero vector tested by a functional can therefore receive a nonzero value. The last sum is a nonzero linear form on the parameter space by unequal labels. Avoid at most $|E|+1$ proper hyperplanes, possible since $|K|>N+1$. The same avoidance works over infinite fields.

By construction $w_b$ pairs trivially with $R'_a$ separately on each label group, and symmetrically $w_a$ with $R'_b$. These vanishings persist on dividing by the labels. The pairing between $R'_a,R'_b$ keeps its rank since each group of rows is simply scaled and all complementary entries at outside vertices vanish. But the separate one by one block on $w_a,w_b$ changes from zero to nonzero. This proves (1).

## 4. The longer cycle case

Let the chosen cycle have length $2l\ge4$.

### Vertices outside the cycle

Each outside vertex touches at most two distinct cycle vertices. For length four this is automatic. For greater length, a two-edge path through the outside vertex between two neighbors must have endpoints at cycle distance two. If both arcs were longer than two, the path would split the original cycle into two shorter cycles whose balance implies balance of the original. Three pairwise distance-two vertices on the same side are possible only on a six-cycle. In that case the three four-cycles through the outside vertex would all be balanced by shortest length, forcing the six-cycle balanced by multiplying the three equalities of label ratios.

If an outside vertex $b$ has two neighbors, those neighbors are also precisely the neighbors of a cycle vertex $a$ with $P_a=\varnothing$. Indeed substitute the path through $b$ for a length-two arc of the original cycle. For length above four the four-cycle formed with that arc is balanced, so the substituted cycle is unbalanced. For length four at least one substitution gives an unbalanced cycle, since the two original paths give distinct ratios. Denote the replaced vertex by $a$. Use a circuit at $b$ through the two new path indices. The original circuits at its neighbors already contain those indices, since each edge to an outside vertex is covered only at its cycle endpoint. Thus these circuits and the other unchanged ones, together with the circuit at $b$, cover $E$ by minimality. No edge of $P_a$ could be covered this way, since $a,b$ are on the same side and $P_a$ occurred only in the old circuit at $a$. This proves the assertion. In particular $a$ has no neighbors off the original cycle.

Call the cycle vertices and the outside vertices with two neighbors active. Give every active outside vertex a chosen circuit through its two bundles and a corresponding vector $w_a$. For an active pair $a,b$ joined by edges, write $I_{ab}=H_a\cap H_b$. This set is nonempty, by the designated cycle edges or by coverage at the cycle neighbor. An active vertex with two neighbors and no originally exclusive edges will be treated as follows. This includes every cycle vertex with $P_a=\varnothing$ and every active outside vertex. At such a vertex every edge of its chosen circuit belongs also to the opposite chosen circuit.

### Realizing an arbitrary matrix on the active graph

Assign a nonzero weight $d_{ab}$ to each active adjacent pair, one per bundle. We construct $z$ and complementary spaces $R'_a$ at active vertices such that the pairing has a separate block on the $w_a$ with these entries and zeros at nonedges. The other block is on the $R'_a$ together with the full relation spaces at inactive vertices. Separation holds bundle by bundle, hence persists on dividing $z$ by the edge labels.

For each active bundle choose parameters $\beta_e$ on $I_{ab}$ summing to one, and set
$$
 z_e=\frac{d_{ab}\beta_e}{w_{a,e}w_{b,e}}\qquad(e\in I_{ab}).
$$
Thus the required entry is already realized. Any remaining edge between active vertices is in exactly one endpoint's circuit. The instructions at $a$ below determine only those remaining weights for which $e\in H_b\setminus H_a$.

1. At a cycle vertex with $P_a\ne\varnothing$ use the splitting in Section 2. For each of its cycle neighbors $b$, assign functional values $\beta_e/w_{a,e}$ on the local vectors indexed by $I_{ab}$. These are independent since the intersection is a proper subset of $H_a$. Extend the functional to the whole local span. For the remaining indices of $H_b$ in this bundle set $z_e$ equal to the functional value times $d_{ab}/w_{b,e}$. This makes $w_b$ annihilate all relations in the corresponding group of $R'_a$. No relation of $R'_a$ has entries on outside bundles, and all edges of those bundles are in $H_a$.

2. At any other active vertex $a$ there are two neighbors $b,b'$. Assign signs $\epsilon_b=1,\epsilon_{b'}=-1$. Prescribe a *single* functional on the local vectors of $H_a$ with values $\epsilon_b\beta_e/w_{a,e}$ on $I_{ab}$ and the corresponding signed values on $I_{ab'}$. This respects the unique circuit relation because the two sums are one and minus one. Extend the functional to the remaining local vectors. For $e\in H_b\setminus H_a$ in the bundle to $b$, put $z_e$ equal to its functional value times $\epsilon_b d_{ab}/w_{b,e}$, and likewise at $b'$. It follows that the two functionals on $R_a$ obtained by pairing with $w_b$ and $w_{b'}$ and dividing by $d_{ab},d_{ab'}$ respectively are equal. Their difference evaluates the local linear relations against the single chosen functional. Their common value on $w_a$ is one. Take their common kernel as $R'_a$.

3. At an inactive vertex take any functional on its local vectors and let $z_e$ be the value divided by the opposite circuit coefficient. That coefficient is nonzero by coverage. This makes all its relations orthogonal to the opposite $w$.

All weights can be chosen nonzero. Indeed in step 1 the prescribed values vary over an affine hyperplane whose linear span is the full space of assignments on $I_{ab}$. In step 2 they vary over the affine slice of the circuit-compatible assignments on $H_a$ obtained by normalizing one signed partial sum to one. The linear span is again the full space of compatible assignments. The bundles in step 2 use independent parameters. With arbitrary extensions, the local functionals in either case span the full dual, so no nonzero vector is forced to have value zero. Although parameters are shared across endpoints, each individual exclusion is therefore proper in the full affine parameter space. Avoiding at most $|E|$ hyperplanes suffices. This proves the block construction.

### The complementary block

On dividing by the edge labels, the complementary block keeps its rank. Indeed relations at a cycle vertex with $P_a\ne\varnothing$ split into groups supported on separate cycle bundles. Such a vertex has no complementary entries on its outside bundles, so all outside vertices contribute zero to the complementary block. Replace each split cycle vertex in this block by separate vertices of degree at most one for its groups. If at least one vertex splits, the remaining graph of bundles is a forest. Since label factors are constant on bundles, division by them is realized on the complementary block by scalar changes on row and column groups, propagating along that forest. If no cycle vertex splits, every edge belongs to both endpoint circuits, there are no outside vertices, and the incident list at each vertex is a circuit. The complementary spaces are then zero.

### Forcing the rank change

On the original cycle choose the nonzero entries $d_{ab}$ so the square cycle matrix is singular. Up to ordering rows and columns take the identity minus the cyclic shift. It has rank $l-1$. Every active outside vertex duplicates the neighbors of a cycle vertex with no outside neighbors, by the substitution argument. Copy that row or column into the active matrix. These duplications are compatible even on both sides since the copied vertices have no outside neighbors. The active rank remains $l-1$.

After division by the labels the original cycle minor becomes nonzero. Its determinant has just the two alternating products with signs, previously canceling and now divided by different nonzero products. This works also in characteristic two. The active rank has therefore increased and the complementary rank is unchanged. This proves (1) and the theorem.


---

# The exact support threshold under scalar extension

## Statement

Let $k=\mathbb F_q$, $q>2$, let $K=\mathbb F_{q^h}$ with $h\ge1$, and put
$$
 t=1+q+\cdots+q^h .
$$
Suppose a $k$-linear map between matrix codes in $k^{m\times n}$ is an isomorphism of vector spaces, the source has a rank-one basis of size $N$, and after extending to $K$ the map has [Gorla and Salizzoni's Property 1](https://arxiv.org/pdf/2304.13341#page=4). This means there are fixed invertible transformations over $K$ carrying the individual column and row spaces of every word over $K$ to those of its image.

**Theorem.** Unless the map extends over $k$ to an ambient linear rank isometry, one has
$$
 N\ge2t,\qquad m,n\ge t+h.
$$
All three bounds are sharp together. At $N=2t$ there is just one source up to left and right multiplication on its supports. Its two support dimensions are $t+h$. In particular, testing the stronger support condition over a single extension with $2t>N$ guarantees extension over the original field. The extremal examples pass the support test in every degree up to $h$.

The larger extension is important here. Applying just the degree-one bound over $K$ would give the smaller numbers $2(q^h+1)$ and $q^h+2$.

## The construction

Use two spaces of dimension $t+h$ with bases $e_i$ and $f_i$. In the first space choose one representative $p_i$ of each of the $t$ projective points of
$$
 P=\langle e_1+\cdots+e_t,e_{t+1},\ldots,e_{t+h}\rangle.
$$
Choose $z_i$ similarly in the corresponding space $Q$ on the other side. Take the $2t$ generators
$$
 e_i z_i^{\mathsf T},\qquad p_i f_i^{\mathsf T},\qquad 1\le i\le t .
$$
They are independent by the same intersection argument as in the degree-one construction. Namely, the two spans can meet only in multiples of the outer product of the sum vectors, and a nonzero such multiple has its first $t$ rows proportional where the first family requires distinct lines.

Scale the first family by a fixed nonidentity element of $k^\times$, fixing the second. Any functional over an extension of degree at most $h$ restricts on $Q$ to a $k$-linear map from dimension $h+1$ to at most $h$, so kills some $z_i$. Upon right evaluation, the first family's output therefore lies in a proper coordinate subspace on the first $t$ vectors, disjoint from $P$. This preserves the right kernel. The symmetric argument preserves the left kernel. An ambient extension without transpose would preserve every point of $P,Q$ individually, hence act by scalars on these spaces. Preserving the coordinate lines and the sum lines then makes both transformations scalar everywhere, impossible. Transposition would send a space of dimension $h+1$ onto one of dimension $t$, again impossible. These are all possible ambient linear isometries by the standard classification in Gorla and Salizzoni, Theorem 1.3.

## Descent and circuits

If an extension by left and right multiplication exists over $K$, one exists over $k$. Write the indicated images of the rank-one basis as $u_iv_i^{\mathsf T}\mapsto u'_i(v'_i)^{\mathsf T}$ with all factors rational over $k$. An extension has $L u_i=a_i u'_i$ and $R v_i=a_i^{-1}v'_i$. For a $k$-basis selected from the left list express each remaining vector in that basis and its image factor in the corresponding target basis. The equations on $a_i$ require matching coefficient supports and prescribe ratios $a_i/a_j$ in $k^\times$ on nonzero entries. The right list does the same. A consistent solution over $K$ yields one over $k$ by setting one vertex value per connected component of the ratio constraints to one and propagating. This gives isomorphisms on the spans, extended freely on complements. The argument works also after transposition.

Undo the given support transformations over $K$. The resulting map scales each generator by some $c_i\in K^\times$. Group the indices by equal $c_i$. The left and right factors themselves still lie over $k$. Call a circuit mixed if it meets different groups. Say a list over $k$ is blocking if every $K$-linear functional on the extended space kills at least one entry.

We recall the circuit argument explicitly.

* Each mixed left circuit has blocking right factors. Otherwise divide its relation coefficients by the nonzero right evaluations. Scaling by $c_i$ then destroys a right kernel vector since the circuit relation is unique up to scalar.
* In such a circuit every contained right circuit is monochromatic. Indeed a mixed one would require blocking left factors, impossible on an independent list or a circuit by the nullity bound below. Hence the right spans of the groups in a mixed left circuit are in direct sum. Some one group within the circuit must already block, since otherwise nowhere-zero functionals on the separate lists could be combined.
* There are mixed circuits on both sides. If one side had none, its group spans would be in direct sum, giving an ambient extension over $K$ and hence over $k$ by descent.
* Some group $A$ has blocking right factors on **every** left basis chosen in that group. Otherwise take a left basis per group failing this condition. Their union contains a mixed left circuit, contradicting the second point. There is likewise a group $B$ with sides reversed.

## Small blocking sets

A blocking list of length $b$ and rank $r$ satisfies $r\ge h+1$ and
$$
 b-r\ge q^h-1.
$$
Indeed the first bound follows by mapping a basis to $k$-independent elements of $K$. For the second, prescribe nonzero evaluations on a basis in $(q^h-1)^r$ ways. Each extra vector excludes at most $(q^h-1)^{r-1}$ such choices.

Equivalently the projective points of a blocking list meet all codimension-$h$ projective flats over $k$, by identifying evaluation in $K$ with $h$ scalar equations. The Bose–Burton theorem gives $b\ge t$. We will also use the following consequence of the Beutelspacher–Heim theorem:
$$
 b\le t+w,\qquad w=1+q+\cdots+q^{h-1}
 \quad\Longrightarrow\quad
 \text{the list contains every point of a projective }h\text{-flat}.
$$
Here and below, containing a point allows any nonzero representative. Indeed a set containing no such flat has size at least $t+r(q)q^{h-1}$, where $q+1+r(q)$ is the smallest size of a nontrivial planar blocking set. See [Aggarwal, Klein and Storme, Theorems 1 and 2](https://backoffice.biblio.ugent.be/download/2140226/2140246#page=1). In dimension $h$ itself the assertion is immediate. The elementary inequality $r(q)\ge2$ suffices since $w<2q^{h-1}$. To see the inequality, a planar blocking set of size at most $q+2$ without a line would meet every line in at most two points. Through a missing point on a line, the other $q$ lines each need an outside point. But from a point in the blocking set the remaining at most $q+1$ points then give at most $q+1$ secants, and a set of size $q+2$ with no three collinear has no tangent at any point. Counting its secants gives $(q+2)(q+1)/2<q^2+q+1$ lines met. Smaller sets are excluded by Bose–Burton.

Two different $h$-flats have at most $w$ common points. Since $t+w+1<2t-w$ for $q>2$, even a list of length $t+w+1$ cannot contain two. Consequently if the left rank of $A$ is at most $t+w$, there is a **fixed** right $h$-flat $F$ fully represented on every left basis of $A$. Each basis contains one by the preceding bound. A single basis exchange cannot change it because the union is too small. All bases are connected by exchanges, as one sees by adding an element of the desired basis and removing an element outside it from the resulting circuit.

## Counting indices

If $A\ne B$ they each have at least $t$ indices. Suppose $A=B$ and $N\le2t$. Another group exists, so $|A|\le2t-1$. A right basis of $A$ supports a blocking left list, giving left nullity at least $q^h-1$ in $A$. Its left rank is at most $2t-q^h=t+w$. Hence every left basis must represent the fixed right flat $F$.

Take an inclusion-minimal blocking left sublist $T$ of a right basis of $A$. It has at least $t$ indices. No element is indispensable to its left span, since otherwise a functional avoiding the others could be extended to avoid that element as well. For each point $p\in F$ there is a right representative outside $T$ in $A$. If all were in $T$, right independence would leave just one. That index would belong to every left basis of $A$ despite being dispensable already in $T$. This is impossible. Thus $|A|\ge |T|+t\ge2t$, a contradiction.

## Counting support dimensions

Suppose the total left rank were less than $t+h$. Once more every left basis of $A$ must represent the same flat $F$, since $h-1\le w$.

If $A=B$ use $T$ as above. For each $p\in F$ the left span of the indices of $A$ whose right point differs from $p$ is proper in the full left span of $A$, since it cannot supply a basis. Choose a nonzero functional on the latter span vanishing on the former. The $t$ resulting functionals are independent by disjoint nonempty supports on the generating list. Each vanishes on the left span of $T$ because it can be nonzero on at most one entry there and that entry is dispensable. This forces left rank at least $t+h+1$ since $T$ blocks.

If $A\ne B$ take any left basis $S$ of $A$ and any right basis $T$ of $B$. The left span on $T$ has dimension at least $h+1$ since it blocks. Thus it intersects the left span on $S$ in dimension at least two. Some point of $F$ occurs exactly once on $S$ since $|S|<t+h<2t$. Delete that index from $S$ to get $S'$. Its right list cannot block, since any blocking list of this size contains a full $h$-flat and the only possible one has lost a point. The left spans on $S'$ and $T$ still intersect nontrivially, so there is a mixed left circuit in their union, by choosing bases on both sides of the intersection. Neither group there has a blocking right list. This is impossible. The right support bound follows by symmetry.

## Equality

At $N=2t$ the two groups are distinct of size $t$. The left list on $A$ is independent and the right list represents all points of an $h$-flat once. The roles reverse for $B$. A mixed left circuit forces the left spans of $A,B$ to meet. Every nonzero vector of the intersection represents one of the points on $B$. Expressing it in the basis on $A$ gives a mixed circuit which must use all $t$ indices of $A$. Thus every coordinate is nonzero and the intersection has dimension one. The same holds on the right. The two configurations can now be identified with the stated model by mapping the flats first and then matching the opposite bases in the induced orders. Rescale each basis so its sum is the chosen generator on the intersection line, so the chosen maps on the flats and the spans of the independent lists agree on their intersection lines. All source configurations and these identifications are over $k$.
