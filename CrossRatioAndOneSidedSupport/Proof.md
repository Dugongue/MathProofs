# A cross ratio invisible to rank over every field

**Status.** Research note. The construction is proved directly. The matching lower bound below is a proof sketch pending independent review, using Parts I and III of *Three thresholds for rank isometries on a rank-one basis*. Compare the row-space partition studied by [Gluesing-Luerssen and Ravagnani, Section 8](https://arxiv.org/pdf/1811.01282#page=29). We ask for an ambient rank isometry, allowing transpose.

## Construction

Let $k=\mathbb F_q$, $q\ge4$, and $a\ge1$. Write $t_j=1+q+\cdots+q^j$. There are two matrix codes of dimension $t_a+3$ with rank-one bases and a linear map between them preserving row spaces word by word over the degree-$a$ extension and preserving rank over **every** extension, without an ambient rank extension.

Index the basis by a set $A$ of size $t_a$ and three singletons $B,C,D$. On both sides of the map use the same right factors $v_i$. On $A$ represent all projective points of a space of dimension $a+1$ once each. The three remaining vectors are independent modulo that space.

The left factors are the images of the coordinate vectors in the quotient by the relation space
$$
 R_\lambda=\{(s\mathbf1_A,t,t+s,t+\lambda s):s,t\in k\}.
$$
Take distinct parameters $\lambda,\lambda'\in k\setminus\{0,1\}$ on the source and target and identify their quotient spaces with a common coordinate space. The outer products are independent since the three singleton coefficients in any relation vanish by right evaluation, and the left list on $A$ is independent. Send each indexed outer product to its counterpart.

Over degree $a$, every right evaluation kills some entry on $A$. The coefficient vector after evaluation can therefore be a left relation only with $s=0$, giving a condition independent of the parameter. Thus the right kernels agree word by word.

Over any extension, for coefficients $x_i$ let $L_x$ consist of all vectors $(x_i f(v_i))_i$ as $f$ runs over covectors. The rank of the word is
$$
 \dim L_x-\dim(L_x\cap R_\lambda).
$$
The space $L_x$ splits as its part on $A$ and the singleton coordinate lines with nonzero $x_i$. Membership of a relation imposes $s=0$ if the part on $A$ misses $\mathbf1_A$, and one vanishing equation for each missing singleton. Any two of the four possible equations are independent. Thus the intersection dimension is independent of the parameter.

An ordinary extension would identify the labeled projective left lists, hence map their relation spaces to one another by diagonal coordinate scaling. This would identify the four labeled projective covector directions of the two parameter planes. The first three fix the projectivity, contradicting the distinct fourth directions. A transposed extension is impossible by the unequal support dimensions $t_a+1>a+4$. These exhaust the possibilities by [Gorla and Salizzoni, Theorem 1.3](https://arxiv.org/pdf/2304.13341#page=2).

## Lower-bound sketch

Suppose the source has a rank-one basis, row spaces agree over degree $a$, and rank agrees over degree $h\ge a$. Write left lists $U,U'$ and shared right list $V$, possible by equality of the row lines. The proposed exact minimum is $t_h$ if $q\le3$ or $h=a$, and $t_a+3$ otherwise.

There is always an example at $t_h$ by taking $V$ the full projective $h$-space, $U$ independent and $U'$ a circuit. Every evaluation in either tested degree misses an index, so the active left lists are independent and the row spaces agree. The unordered support dimensions differ. Independence of the target outer products follows since a relation would make all coefficient-weighted right factors proportional.

Below $t_h$ the left matroids agree. Otherwise take a circuit in one independent in the other and choose a degree-$h$ evaluation nonzero on all its right vectors by Bose–Burton. Divide the circuit coefficients by those evaluations. The rank formula above gives a contradiction. If $h=a$ a nonzero evaluation on the whole list similarly gives equality of all left relations. If the left representations are projectively equivalent, normalize to diagonal basis scaling and apply Part III, with the binary case immediate.

Projective inequivalence gives a restriction with two-dimensional relation spaces and four distinct coordinate directions of changed cross ratio. Indeed normalize on a basis and take a shortest unbalanced cycle of entry ratios on the common nonzero pattern over all bases. Such a cycle exists by failure of row and column scaling. It is chordless. If longer than four, pivot on an edge. The new shortcut ratio is the product of adjacent ratios divided by the pivot ratio, contradicting shortest length. The two nonbasis columns of the four-cycle with their basis supports give the required restriction, the two cycle rows giving the changed slope ratio. See also [Baker and Lorscheid](https://arxiv.org/abs/2008.00014). Over the ternary field a fourth projective direction is fixed by the first three, excluding inequivalence.

Now assume $q\ge4$, $h>a$ and dimension $N\le t_a+2$. Coordinate direction classes coincide in the two relation spaces by matroid equality. Omitting any one class gives a circuit. On that circuit put $\mu_i=w'_i/w_i$ for its relation vectors. These ratios are constant on every right matroid component. Indeed for every everywhere-nonzero right evaluation $f$ over degree $h$, using $x_i=w_i/f(v_i)$ forces $\mu_i f(v_i)$ to be evaluation values too. If multiplication by the ratios failed to preserve a right relation $z$, adjoin the nonzero vector $\sum z_i\mu_i v_i$ to the right list and choose $f$ avoiding it as well, possible since $N+1<t_h$. This is a contradiction.

A nonconstant ratio list requires a right blocking list over degree $a$ by equality of kernels. Its length is at most $t_a+1$, so by the small blocking bound in Part I it contains a full projective $a$-space. All such full spaces coincide since $2t_a-t_{a-1}>N$. At least one ratio list omitting one of the four witnessing classes is nonconstant. Indeed comparing ratios on representatives of two classes for the two circuits omitting the other two gives precisely the change in cross ratio by the two-by-two determinant formula.

At least two witnessing classes meet the common full space since only two indices can lie outside. Compare those representatives on the circuits omitting the other two classes. Both ratio lists are constant on the two representatives, by full constancy or by right-component constancy on the connected projective configuration. This contradicts the cross-ratio change, giving the claimed bound.


---

# Three thresholds for rank isometries on a rank-one basis

Let $k=\mathbb F_q$ with $q>2$, $K=\mathbb F_{q^h}$ and $t=1+q+\cdots+q^h$. A matrix code is a linear space of matrices over $k$. The source has a basis of rank-one matrices. Consider a $k$-linear isomorphism from the source to another code of the same matrix format. Ask whether it extends to a linear rank isometry of the entire matrix space.

We require rank preservation on all words after scalar extension to $K$. In addition, two fixed invertible transformations must transport individual row and column spaces on a specified test set, as in [Gorla and Salizzoni, Property 1](https://arxiv.org/pdf/2304.13341#page=4). In the first two rows below those transformations are over $k$. In the last row they may be over $K$.

**Status.** This is a written research proof pending independent review. The entries are the least code dimensions admitting a negative answer.

| Support test | $h=1$ | $h\ge2$ |
|---|---|---|
| Only on the indicated basis | $q+1$ | $t$ |
| On all words over $k$ | $2q+2$ | $t+q$ |
| On all words over $K$ | $2q+2$ | $2t$ |

The first condition means that each basis element is multiplied by a scalar once the fixed transformations are undone. The second at degree one is precisely the setting of [Gorla and Salizzoni, Question 2.10](https://arxiv.org/pdf/2304.13341#page=6). The middle answer in higher degree comes from removing a single point in just one of two projective configurations.

Part I treats the support test on all extension words. Parts II and III give the rank test for diagonal maps, first by a circuit construction and then by an exact finite-field count. Part IV combines the two tests. Each part uses the same notation for the ground field and extension degree.

---

## Part I. The exact support threshold under scalar extension

### Statement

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

### The construction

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

### Descent and circuits

If an extension by left and right multiplication exists over $K$, one exists over $k$. Write the indicated images of the rank-one basis as $u_iv_i^{\mathsf T}\mapsto u'_i(v'_i)^{\mathsf T}$ with all factors rational over $k$. An extension has $L u_i=a_i u'_i$ and $R v_i=a_i^{-1}v'_i$. For a $k$-basis selected from the left list express each remaining vector in that basis and its image factor in the corresponding target basis. The equations on $a_i$ require matching coefficient supports and prescribe ratios $a_i/a_j$ in $k^\times$ on nonzero entries. The right list does the same. A consistent solution over $K$ yields one over $k$ by setting one vertex value per connected component of the ratio constraints to one and propagating. This gives isomorphisms on the spans, extended freely on complements. The argument works also after transposition.

Undo the given support transformations over $K$. The resulting map scales each generator by some $c_i\in K^\times$. Group the indices by equal $c_i$. The left and right factors themselves still lie over $k$. Call a circuit mixed if it meets different groups. Say a list over $k$ is blocking if every $K$-linear functional on the extended space kills at least one entry.

We recall the circuit argument explicitly.

* Each mixed left circuit has blocking right factors. Otherwise divide its relation coefficients by the nonzero right evaluations. Scaling by $c_i$ then destroys a right kernel vector since the circuit relation is unique up to scalar.
* In such a circuit every contained right circuit is monochromatic. Indeed a mixed one would require blocking left factors, impossible on an independent list or a circuit by the nullity bound below. Hence the right spans of the groups in a mixed left circuit are in direct sum. Some one group within the circuit must already block, since otherwise nowhere-zero functionals on the separate lists could be combined.
* There are mixed circuits on both sides. If one side had none, its group spans would be in direct sum, giving an ambient extension over $K$ and hence over $k$ by descent.
* Some group $A$ has blocking right factors on **every** left basis chosen in that group. Otherwise take a left basis per group failing this condition. Their union contains a mixed left circuit, contradicting the second point. There is likewise a group $B$ with sides reversed.

### Small blocking sets

A blocking list of length $b$ and rank $r$ satisfies $r\ge h+1$ and
$$
 b-r\ge q^h-1.
$$
Indeed the first bound follows by mapping a basis to $k$-independent elements of $K$. For the second, prescribe nonzero evaluations on a basis in $(q^h-1)^r$ ways. Each extra vector excludes at most $(q^h-1)^{r-1}$ such choices.

Equivalently the projective points of a blocking list meet all codimension-$h$ projective flats over $k$, by identifying evaluation in $K$ with $h$ scalar equations. The Bose–Burton theorem gives $b\ge t$. We will also use the following consequence of the Beutelspacher–Heim theorem.
$$
 b\le t+w,\qquad w=1+q+\cdots+q^{h-1}
 \quad\Longrightarrow\quad
 \text{the list contains every point of a projective }h\text{-flat}.
$$
Here and below, containing a point allows any nonzero representative. Indeed a set containing no such flat has size at least $t+r(q)q^{h-1}$, where $q+1+r(q)$ is the smallest size of a nontrivial planar blocking set. See [Aggarwal, Klein and Storme, Theorems 1 and 2](https://backoffice.biblio.ugent.be/download/2140226/2140246#page=1). In dimension $h$ itself the assertion is immediate. The elementary inequality $r(q)\ge2$ suffices since $w<2q^{h-1}$. To see the inequality, a planar blocking set of size at most $q+2$ without a line would meet every line in at most two points. Through a missing point on a line, the other $q$ lines each need an outside point. But from a point in the blocking set the remaining at most $q+1$ points then give at most $q+1$ secants, and a set of size $q+2$ with no three collinear has no tangent at any point. Counting its secants gives $(q+2)(q+1)/2<q^2+q+1$ lines met. Smaller sets are excluded by Bose–Burton.

Two different $h$-flats have at most $w$ common points. Since $t+w+1<2t-w$ for $q>2$, even a list of length $t+w+1$ cannot contain two. Consequently if the left rank of $A$ is at most $t+w$, there is a **fixed** right $h$-flat $F$ fully represented on every left basis of $A$. Each basis contains one by the preceding bound. A single basis exchange cannot change it because the union is too small. All bases are connected by exchanges, as one sees by adding an element of the desired basis and removing an element outside it from the resulting circuit.

### Counting indices

If $A\ne B$ they each have at least $t$ indices. Suppose $A=B$ and $N\le2t$. Another group exists, so $|A|\le2t-1$. A right basis of $A$ supports a blocking left list, giving left nullity at least $q^h-1$ in $A$. Its left rank is at most $2t-q^h=t+w$. Hence every left basis must represent the fixed right flat $F$.

Take an inclusion-minimal blocking left sublist $T$ of a right basis of $A$. It has at least $t$ indices. No element is indispensable to its left span, since otherwise a functional avoiding the others could be extended to avoid that element as well. For each point $p\in F$ there is a right representative outside $T$ in $A$. If all were in $T$, right independence would leave just one. That index would belong to every left basis of $A$ despite being dispensable already in $T$. This is impossible. Thus $|A|\ge |T|+t\ge2t$, a contradiction.

### Counting support dimensions

Suppose the total left rank were less than $t+h$. Once more every left basis of $A$ must represent the same flat $F$, since $h-1\le w$.

If $A=B$ use $T$ as above. For each $p\in F$ the left span of the indices of $A$ whose right point differs from $p$ is proper in the full left span of $A$, since it cannot supply a basis. Choose a nonzero functional on the latter span vanishing on the former. The $t$ resulting functionals are independent by disjoint nonempty supports on the generating list. Each vanishes on the left span of $T$ because it can be nonzero on at most one entry there and that entry is dispensable. This forces left rank at least $t+h+1$ since $T$ blocks.

If $A\ne B$ take any left basis $S$ of $A$ and any right basis $T$ of $B$. The left span on $T$ has dimension at least $h+1$ since it blocks. Thus it intersects the left span on $S$ in dimension at least two. Some point of $F$ occurs exactly once on $S$ since $|S|<t+h<2t$. Delete that index from $S$ to get $S'$. Its right list cannot block, since any blocking list of this size contains a full $h$-flat and the only possible one has lost a point. The left spans on $S'$ and $T$ still intersect nontrivially, so there is a mixed left circuit in their union, by choosing bases on both sides of the intersection. Neither group there has a blocking right list. This is impossible. The right support bound follows by symmetry.

### Equality

At $N=2t$ the two groups are distinct of size $t$. The left list on $A$ is independent and the right list represents all points of an $h$-flat once. The roles reverse for $B$. A mixed left circuit forces the left spans of $A,B$ to meet. Every nonzero vector of the intersection represents one of the points on $B$. Expressing it in the basis on $A$ gives a mixed circuit which must use all $t$ indices of $A$. Thus every coordinate is nonzero and the intersection has dimension one. The same holds on the right. The two configurations can now be identified with the stated model by mapping the flats first and then matching the opposite bases in the induced orders. Rescale each basis so its sum is the chosen generator on the intersection line, so the chosen maps on the flats and on the independent lists agree on the intersection lines. All source configurations and these identifications are over $k$.

---

## Part II. A large-field rank test for extending rank-one generated isometries

### Theorem

Let $k=\mathbb F_q$ and let $C$ be an $N$-dimensional matrix code over $k$ with a basis of rank-one matrices. Suppose a linear isometry $\phi$ satisfies [Gorla and Salizzoni's Property 1](https://arxiv.org/pdf/2304.13341#page=4) over $k$, so two fixed invertible maps transport the individual row and column spaces.

If the scalar extension of $\phi$ **preserves rank** on all words over one field $K\supseteq k$ with $|K|>N+1$, then $\phi$ extends over $k$ by fixed left and right multiplication. The converse is immediate. The test over $K$ imposes no separate kernel or support conditions there.

For $q>2$ this field-size bound is within a constant factor of optimal in general. For each $h\ge1$ the projective-space examples in Part I have $N=2(1+q+\cdots+q^h)$ and pass even the individual support tests over $\mathbb F_{q^h}$ without extending. In particular a fixed extension degree cannot suffice as $N$ grows.

In fact the proof only requires that, after fixed left and right multiplications, each member of a rank-one basis goes to a nonzero multiple of itself. No condition on the supports of the other words over the original field is needed under this weaker hypothesis. We use circuits of vector lists and the ranks of weighted pairings of their relation spaces.

### 1. Reductions

Undo the given support transformations over $k$. On a basis $u_i v_i^{\mathsf T}$ the map now acts by nonzero scalars $c_i$, since a nonzero rank-one matrix is determined up to scalar by its two factor lines. Equivalently one may start directly with a map diagonal on such a basis. If all scalars are one there is nothing to prove.

For a list of nonzero vectors, form its components by joining indices of each circuit, meaning each minimal dependent sublist. Different components have independent spans, since a union of their separate bases cannot contain a circuit. Two different indices in a component lie together in some circuit. For an elementary proof, choose a basis of the list and join each remaining index to the basis indices in its expansion. These are the same components since each star is a circuit and the different graph components span independently. Along a shortest path between two indices combine the fundamental relations of the nonbasis vertices on the path, with nonzero coefficients chosen successively to cancel all internal basis vertices. Each internal basis vertex meets exactly the consecutive pair on the path among those nonbasis vertices. A basis endpoint meets just its nearest nonbasis vertex, so both endpoints survive. Any relation supported inside this support has coefficients on the nonbasis vertices forced up to one common scalar by the internal cancellations. Thus the resulting relation is a circuit through both endpoints.

Form a bipartite multigraph whose left and right vertices are the components of the $u$ and $v$ lists respectively, and whose edges are the indices $i$, labeled $c_i$. Fixed left and right multiplication realizing the map exists exactly when $c_i=a_L b_R$ at every edge between vertices $L,R$. Indeed a linear transformation preserving all factor lines acts by one scalar throughout each component by the uniqueness of a circuit relation. Conversely those scalars can be implemented on the independent spans and extended on complements. The product factorization exists precisely when the products on alternate edges of every cycle agree, by propagation along a spanning forest. Two parallel edges count as a cycle. A bundle consists of all edges between a given pair of vertices.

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

### 2. A shortest unbalanced cycle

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

### 3. The parallel pair case

Write $a,b$ for the two vertices and $I=H_a\cap H_b$. First suppose $H_a\subseteq H_b$, swapping the names if necessary. Then $H_b=E$, so $R_b$ has dimension one. Choose a functional on the entire list on the side of $a$, including all components on that side, and set each $z_e$ equal to its value there divided by $w_{b,e}$. Thus $M(z)=0$. After dividing by $c_e$ the pairing on $w_a,w_b$ evaluates that functional at
$$
 \sum_{e\in H_a} (w_{a,e}/c_e)u_e ,
$$
where $u_e$ denotes the local factor at $a$. This vector is nonzero by the unique circuit relation and unequal multipliers on the two designated edges. Avoiding at most $|E|+1$ proper hyperplanes makes this evaluation and every $z_e$ nonzero, proving (1).

Otherwise both $P_a,P_b$ are nonempty and we use the splitting at both vertices. Every bundle to an outside vertex has a single label. Indeed if two of its edges had unequal labels, their cycle-endpoint circuit already contains both by coverage. Joining them at the outside endpoint by any circuit gives an unbalanced pair supported entirely on that cycle-endpoint circuit, a proper subset of $E$. Choose variables $t_e$ on $I$ with $\sum_I t_e=0$. Set $z_e=t_e/(w_{a,e}w_{b,e})$ there. For each label group at $a$, prescribe a linear functional on its left vectors with values $z_e w_{b,e}$ at the indices of $I$ in this group. These indices are a proper subset of $H_a$, hence independent. Extend the functional to the remaining vectors in that group and define $z_e$ there by dividing its value by $w_{b,e}$. These new indices lie in $H_b\setminus H_a$. Do the symmetric construction at $b$ on its incident edges of $H_a\setminus H_b$. At each outside vertex use an arbitrary functional on its local vectors and divide the values by the coefficients of the unique opposite chosen circuit to assign the remaining weights. Thus all the relations there annihilate the opposite chosen circuit, even after dividing weights by the labels, since their bundle is monochromatic. Those relations pair trivially with the residual relations on the opposite side by the splitting.

The choices can be made with every weight nonzero and $\sum_I t_e/c_e\ne0$. Indeed these choices range over a linear parameter space, with arbitrary extensions off the prescribed spans. Every group on $I$ is a proper subset, so its $t_e$ vary freely. Every nonzero vector tested by a functional can therefore receive a nonzero value. The last sum is a nonzero linear form on the parameter space by unequal labels. Avoid at most $|E|+1$ proper hyperplanes, possible since $|K|>N+1$. The same avoidance works over infinite fields.

By construction $w_b$ pairs trivially with $R'_a$ separately on each label group, and symmetrically $w_a$ with $R'_b$. These vanishings persist on dividing by the labels. The pairing between $R'_a,R'_b$ keeps its rank since each group of rows is simply scaled and all complementary entries at outside vertices vanish. But the separate one by one block on $w_a,w_b$ changes from zero to nonzero. This proves (1).

### 4. The longer cycle case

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

## Part III. Exact field-size threshold for rank preservation in a rank-one basis

### Theorem

Put $k=\mathbb F_q$ with $q>2$, $K=\mathbb F_{q^h}$ and $t=(q^{h+1}-1)/(q-1)$. Suppose a linear map on an $N$-dimensional matrix code over $k$ scales the elements of some rank-one basis by nonzero scalars, possibly after fixed left and right multiplications. If the map preserves rank after extension to $K$ and $N<t$, it extends over $k$ by left and right multiplication.

This bound is sharp. For $h=1$ the exact minimum dimension of a nonextendable diagonal rank isometry is $q+1$. For general $h$ the exact minimum is $t$. This is the diagonal condition on the basis alone. Requiring fixed transport of both supports of **every** word over $K$ instead gives the different sharp threshold $2t$ in Part I.

### Sharp examples

Let $p_i$ represent all $t$ points of projective $h$-space over $k$, and take $v_i$ a circuit of length $t$ and rank $t-1$. Form $A_i=p_iv_i^{\mathsf T}$ in rectangular format $(h+1)\times(t-1)$. These are independent. Indeed for a relation with coefficients $a_i$, the vector entries of $a_i p_i$ must be the corresponding coefficients of the unique relation on the $v_i$ times a common vector. The $p_i$ lie on distinct lines, so this vector is zero.

On any proper subset of the indices with nonzero coefficients, the rank of the word is exactly the rank of the chosen $p_i$ since the corresponding $v_i$ are independent. A word with every coefficient nonzero has full row rank over $K$. Indeed any left evaluation kills some $p_i$ since a $k$-linear map from dimension $h+1$ to $K$ has nontrivial kernel. If the evaluation killed the word, the resulting relation on the $v_i$ would omit an index and be zero. This forces the evaluation itself to vanish. Thus arbitrary diagonal scalings preserve all ranks over $K$.

Any ambient extension would act by a scalar on the projective configuration and by a scalar on the circuit, so the scalings must all coincide. There is no transpose option in these dimensions. Choosing two different scalars attains the bound.

### Strengthening the avoidance step

Use the graph, circuits and notation of the large-field rank test in Part II. All bases, circuit coefficients and extensions of functionals there can be chosen with respect to $k$-bases. The only use of field size was to avoid zero evaluations of a family of at most $|E|+1$ linear forms. For the longer cycle case, homogenize the affine parameters with one additional variable $s$. Replace each sum constraint $\sum\beta_e=1$ by $\sum\beta_e=s$, and include $s$ among the forms required nonzero. A successful assignment can then be divided by $s$. Choose the active matrix entries in $k$ as in the cyclic shift construction there.

By the [Bose–Burton theorem](https://backoffice.biblio.ugent.be/download/2140226/2140246#page=1), as explained in Part I, fewer than $t$ nonzero $k$-linear forms can always be simultaneously nonzero at a point over $K$. At exactly $t$ the only failure occurs when the forms represent every point of a projective $h$-flat exactly once. We only need to exclude or directly handle that possibility when $|E|=N=t-1$.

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

## Part IV. Rank after extension and support over the ground field

### Theorem

Let $k=\mathbb F_q$, $q>2$, let $K=\mathbb F_{q^h}$ for $h\ge2$, and write $t=1+q+\cdots+q^h$. Suppose a $k$-linear map on a matrix code with a rank-one basis has [Gorla and Salizzoni's Property 1](https://arxiv.org/pdf/2304.13341#page=4) over $k$ and its scalar extension to $K$ preserves rank. The minimum possible code dimension for failure of ambient extension over $k$ is
$$
 t+q .
$$
Together with the companion results this gives three different exact minima at extension degree $h\ge2$.

| Conditions on the map | Minimum dimension |
|---|---|
| Fixed support transformations on the given rank-one basis, rank preservation over $K$ | $t$ by Part III |
| Fixed support transformations on all words over $k$, rank preservation over $K$ | $t+q$ |
| Fixed support transformations on all words over $K$ | $2t$ by Part I |

### A construction with one projective point removed

Let $a=t-1$ and $b=q+1$. In the left space choose independent vectors $e_1,\ldots,e_a$ and a plane $P$ meeting their span in the line generated by $e_*=\sum_i e_i$. Let $p_j$ represent every point of $P$ once. In the right space choose independent $f_1,\ldots,f_b$ and a vector space $Q$ of dimension $h+1$ meeting their span in the line generated by $f_*=\sum_j f_j$. Let $z_i$ represent every point of $Q$ except $[f_*]$ once. Take the ambient spaces to be the sums just described. Their dimensions are $a+1$ and $b+h$.

Use the two families of generators $e_i z_i^{\mathsf T}$ and $p_j f_j^{\mathsf T}$. Their spans meet trivially. A common matrix would have to be a multiple of $e_* f_*^{\mathsf T}$ by the two intersection conditions, impossible for a nonzero multiple in the first span. Each family separately is independent. Write $A,B$ for arbitrary words from the two respective spans and take
$$
 A+B\longmapsto \lambda A+B,\qquad 1\ne\lambda\in k^\times .
$$
Over $k$ every right evaluation annihilates some $z_i$, since a hyperplane of $Q$ has more than one point. Each left evaluation annihilates some $p_j$. The two kernel arguments of Part I apply, proving Property 1. Any ambient extension has left and right multiplication form since the format is rectangular. The left transformation preserves all lines of $P$ and all coordinate lines, hence acts by one scalar on the whole left space by the sum line. The right transformation preserves all points of $Q$ including the one omitted, since an invertible permutation fixing all others also fixes the missing point. More explicitly the represented points span $Q$, so the transformation acts bijectively on its finite projective space. The right transformation is therefore scalar as well. This contradicts the different multipliers.

To see rank preservation over $K$, consider the image of $x\mapsto(Ax,Bx)$. The map from this image to $\lambda Ax+Bx$ has kernel contained in the line spanned by $(e_*,-\lambda e_*)$. It has a nonzero kernel precisely if $Ax=e_*$ and $Bx=-\lambda e_*$ are simultaneously soluble. The two separate solvability conditions are independent of $\lambda\ne0$. Compatibility of the two affine systems is tested on the intersection of their row spaces by comparing the prescribed functional values. This intersection is zero or the line of $f_*$. In the latter case the value prescribed by $Ax=e_*$ is zero. Indeed all $z_i^{\mathsf T}x$ must be nonzero, but restriction to the rational $(h+1)$-dimensional space $Q$ takes values in a $k$-space of dimension $h$. The kernel must therefore be the omitted line. Whether the second system also prescribes zero is independent of $\lambda\ne0$. This proves rank preservation.

### Setup for the lower bound

Suppose a nonextendable example has dimension $N\le t+q-1$. Normalize the two support transformations over $k$ so the rank-one basis is scaled by $c_i\in k^\times$. Use the inclusion-minimal set $E$, graph, circuits $H_a$ with relations $w_a$, and linear weight constructions from the large-field rank test in Part II. A circuit is called mixed if its multipliers differ. By the mixed circuit argument of Part I, every mixed circuit on either side has a monochromatic subset blocking on the other side over $k$. In particular it has size at least $q+2$. There are mixed circuits on both sides since otherwise component scaling gives an extension.

For a cycle of length two neither circuit can contain the other. The contained circuit would be mixed with an opposite list that is independent or a circuit, which cannot block over $k$. Thus only the incomparable and longer-cycle weight constructions are needed.

Take the $k$-linear forms giving the weights in those constructions. In the longer cycle case homogenize the bundle sums to $s$ and include $s$ as in the exact rank threshold in Part III. In the incomparable case include the extra form $L=\sum_I t_e/c_e$. This gives at most $t+q$ nonzero forms. They must block all evaluations over $K$, since otherwise the pairing construction gives a rank change. The small blocking-set result in Part I gives a projective $h$-flat $F$ contained in their projective points, since $q\le 1+\cdots+q^{h-1}$.

We show that all except possibly one point of $F$ occur as actual factors on one side, in one multiplier class, with independent opposite factors. We first prove the local observation that prevents two different endpoints from contributing competing points of a flat.

### The local observation

On a shared bundle write $I$ for the common indices of the two chosen circuits there. In the parallel-pair case take just one multiplier group within the intersection as the bundle. Write $x_i$ for its independent shared parameter forms, namely $t_i$ in the parallel case or $\beta_i$ after homogenization in the longer case. They are independent because the former case has at least two label groups and the latter has a free value $s$ for the sum. Set $W=\langle x_i:i\in I\rangle$ and $p=[\sum_{i\in I}x_i]$.

A local functional at an endpoint $a$ has prescribed values on the local factors at indices $i\in I$ proportional to $x_i/w_{a,i}$ with the same proportionality constant for the entire bundle. Its other tested values are proportional to the corresponding weight forms. As the parameters vary, the local functional takes every value in the dual of the tested span. This follows directly from the independent free extensions and the freedom of the shared parameters. For a two-neighbor rule with one signed functional, the two signed partial sums must cancel, which is exactly the sole relation on that circuit. In particular the map sending a local factor to its evaluation form is linear and injective on the local span. Nonzero normalizing constants on individual weights do not affect their projective points.

Suppose a projective point $[\sum_i a_i x_i]$ in $W$, different from all coordinate points, is obtained from an extra local vector at $a$. Expressing that vector in the local shared vectors, its coefficients are a common multiple of $a_i w_{a,i}$. For any $i,j\in I$ with $a_i\ne0$ and $a_i\ne a_j$, one can replace the chosen circuit at $a$ by a circuit omitting $i$ and still containing $j$ and all its old indices outside $I$. Indeed subtract a multiple of this expression relation from $w_a$ to cancel $i$. The resulting relation has coefficient $w_{a,j}(1-a_j/a_i)$ at $j$. It is a circuit because the only two relations on the original circuit plus the extra index are generated by the two used, and canceling $i$ leaves dimension one.

The same replacement works when the point is obtained by combining two extra indices whose evaluation forms lie outside $W$, have proportional nonzero images modulo $W$, and whose combination gives the stated point. In the two-neighbor rule these two indices may be attached to different bundles. Each extra factor is outside the span of the chosen circuit if its evaluation form is outside that circuit's evaluation span. If this is so for the pair, canceling the two extra factors modulo that span leaves exactly one extra relation. The preceding two-relation argument then applies. If they are both inside the circuit span but outside $W$, subtracting their two expression relations may leave more than one relation after deleting $i$. We handle this situation below by a separate circuit test.

Minimality gives the following restriction. If at both endpoints one can omit $i$ and still connect $j$ by a circuit to a designated index in the other bundle, the unbalanced cycle survives the deletion of $i$, which is impossible. In the parallel-pair case use an index of another label common to both circuits. For a longer cycle use the original other designated indices at the two ends. This argument is needed only on original cycle bundles.

### Locating a flat

Consider first the incomparable parallel pair. Project the space of forms onto the free coordinates belonging to the different groups. The sole coupling of the shared parameters is $\sum_I t_i=0$, now with $I$ the full intersection. The extra form $L$ is included. There are at most $q-1$ group spans, so together with the point of $L$ these can cover $F$ only if one group span contains it. Indeed at most $q$ proper linear subspaces over $k$ cannot cover a vector space. The intersection of different group spans is zero except when there are exactly two groups on the shared indices, when their intersection is the sum line $p$, also the line of $L$. More generally if $L$ lies in one group span, its restriction to all other shared groups must be constant in coefficient before quotienting by the sole relation. Thus it too is the sum line in that group.

Within the selected group, separate the two endpoint functional spaces and the outside functional spaces. The outside spaces have independent free coordinates. The two endpoint spaces intersect exactly in the shared space $W$, with their own independent extra coordinates. Thus either $F$ is in one outside functional space or it lies in an endpoint space. Indeed no vector mixing outside summands with any other summand occurs, and two proper subspaces cannot cover a space. The external case is immediate. All its tested vectors have the same label and the opposite indices are in a proper subset of the opposite circuit.

For a longer cycle, work modulo the homogenizing line $[s]$. The parameter dual is the direct sum of a space for each shared bundle, with one sum relation per bundle after taking this quotient, and a free coordinate space for each local functional. The form of each weight is supported on one functional space and its incident bundles, or just a bundle. The two-neighbor rule can use two bundles, and the other rules use at most one. In these coordinates take free extensions on the span of the tested vectors only. Thus $F$ is contained in a single such local space including $s$, or a single shared bundle space. Here are details. Two different free-coordinate summands cannot both occur in the support of the projected flat, since one could take a vector in it with both projections nonzero. If a free coordinate occurs, all other projections must be among the bundles of its rule, by the same argument. If only bundle projections occur, any two of their edges must have a common endpoint using a joint rule. These edges form a star since the graph is bipartite, and at most two can occur since a joint rule has only two neighbors. Outside single-neighbor functionals have independent free coordinates only, so in this case at most the point $[s]$ can be missing from their actual list.

The local vectors for a two-neighbor rule all have a common multiplier. The chosen circuit there is a union of proper subsets of the two opposite circuits in separate components, so its opposite factors are independent. The circuit cannot be mixed by the ground-field support condition, and the label is constant within each bundle. The opposite factors for the whole tested list are also independent, since they come from proper subsets of the two opposite chosen circuits. For a one-bundle rule at a cycle vertex, the opposite indices again belong to a proper subset of the neighboring circuit and the label is constant. If a shared bundle runs to a vertex outside the cycle, all its indices are in the cycle endpoint's circuit. All weight forms there come from the outside rule or the shared assignments, so no competition between endpoints arises.

### If the flat is contained in one shared space

Suppose $F\subseteq\mathbb P(W)$ for an original cycle bundle. Every point except possibly $p$ is provided by a shared coordinate or by a local vector at one of the two endpoints. For a two-neighbor rule the common point of the two shared spaces at that rule is $[s]$, the same exception.

On the vector space underlying $F$ consider the coefficient functions $a_i$. For each ordered pair $(i,j)$ with $a_i$ and $a_i-a_j$ nonzero functions, take the region where both are nonzero, omitting the coordinate point $[x_i]$ if present. There are points in the region since $h\ge2$ and $q\ge3$. All its points must be supplied at one endpoint only, by the replacement and deletion argument. These endpoint choices agree for all the regions. Indeed, for fixed $i$ the intersection for two choices $j,j'$ excludes at most three hyperplanes and one coordinate point. The complement of three hyperplanes has at least $(q-2)q^{h-1}$ projective points, by deleting the first hyperplane and counting in the remaining affine space. For distinct nonzero functions $a_i,a_j$, the regions for $(i,j)$ and $(j,i)$ also meet by this bound, with neither coordinate point possible. Identical functions can be connected via a different one, since the coefficient functions span a dual of dimension $h+1$. These regions cover all points except coordinate points and possibly $p$. Shared coordinates are present at both endpoints. Hence the asserted concentration holds in this case.

### If the flat extends outside the shared spaces

It remains to consider $F$ in a local functional space, contained in none of its shared spaces. Every point of $F$ away from those spaces is represented at the local endpoint $a$, with the possible homogenizing exception already noted. Take any point $[\mu]$ of $F$ in a shared space $W$, other than the sum point and the coordinate points. Suppose the opposite endpoint $b$ supplies it. Write $\mu=\sum a_i x_i$ and choose $i,j$ with $a_i\ne0$, $a_i\ne a_j$. At $b$ the one-index replacement omits $i$ and retains $j$.

Choose $v$ in the vector space of $F$ such that $v,v+\mu$ are outside $W$ and any other shared space $W'$ of the local rule. The exclusions are $W,W',W'-\mu$ intersected with that vector space. These are at most three proper affine subspaces, with the first two meeting at zero, so cannot cover for $q\ge3$. The two obtained points are represented by extra local vectors at $a$. In discussing their coordinates absorb the nonzero normalization constants into the vectors themselves.

For a one-bundle rule the two extra vectors are outside the span of the local circuit. Indeed that circuit and the opposite chosen circuit meet in precisely the indicated shared indices for this bundle, and the local extra vectors lie in the opposite chosen circuit. A relation on the local factors involving one such extra and the local circuit would belong to the splitting of Section 2 of the large-field rank test. After subtracting its multiple of $w_a$, all its terms would be in this single group. It would express the extra in the span of the shared indices alone, contrary to $v\notin W$. Hence the two-index replacement applies.

For a two-neighbor rule the evaluation span of the local circuit is $W+W'$. If $v$ is outside this span both vectors are outside, and the two-index replacement applies again. Otherwise both vectors are in the circuit span. In this case write their expressions in the circuit vectors with each coefficient divided by the respective circuit coefficient $w_{a,e}$. Each resulting list is defined up to adding a common constant, and is nonconstant on the second bundle since neither point belongs to $W$. At least one of the two lists has different entries at $i,j$, since their difference represents $\mu$ and the prescribed normalizations on $W$ are common up to one overall scalar. Subtract a common constant to make its entry at $i$ zero. The expression now gives a circuit omitting $i$, containing $j$ and some index of the second bundle by nonconstancy there. Every original incident circuit index at this two-neighbor vertex is shared with its corresponding neighbor. Thus even if the original designated index in the second bundle is lost, one can use a surviving one instead. Its bundle label is unchanged.

In all cases the unbalanced cycle survives without $i$, a contradiction. We have proved the concentration assertion. In applying it, the opposite factors of the recovered points are independent, since they belong to proper subsets of opposite circuits in distinct components as described above.

### The last count

After swapping sides if needed, we have a set $D$ of $t-1$ indices of one multiplier whose left factors represent all but one point of a projective $h$-flat over $k$, and whose right factors are independent. There are at most $q$ other indices. Take a mixed left circuit $C$. It must meet $D$ since its size is at least $q+2$. Its nonempty part $C\setminus D$ is independent, and the partial sum there in the circuit relation represents a nonzero point of the flat. If that point were represented in $D$, we could replace the $D$-part of the relation by that one factor, producing a mixed circuit of size at most $q+1$. Thus it is the missing point.

On any line in the flat through the missing point choose two other points and use their representatives in $D$ to express the partial sum. This gives a dependence on $C\setminus D$ and the two selected indices. No point of $D$ used this way can lie in the span of $C\setminus D$. If one did, the two would both lie there, and the fundamental circuits of those two elements with this independent list would each have size at most $q+1$, hence be monochromatic. Their expansions could then use only indices of the multiplier of $D$. This contradicts the unique expansion of the missing point on $C\setminus D$, which uses a different multiplier. Consequently the new dependence is a mixed circuit. It has size at most $q+2$ and hence exactly $q+2$. This forces $|C\setminus D|=q$.

The monochromatic blocking right subset of this circuit must have exactly $q+1$ indices. It contains both selected indices, since a different multiplier can occur only on the $q$ outside indices and the whole circuit is mixed. It also includes the same $q-1$ outside indices of that multiplier each time. By the degree-one blocking bound these $q+1$ vectors represent a projective line. Since $q-1\ge2$, the fixed outside vectors determine that line. Every point of $D$ can be one of our selected pair, forcing all its right factors into a plane, contrary to their independence. This finishes the proof.


## Numerical example for the middle threshold

Over the ternary field with $h=2$ the three least dimensions are $13,16,26$. In the dimension-16 construction take the omitted point to have coordinates $(1,0,0)$ in the three-dimensional space $Q$, and order the basis of $P$ with the sum vector first. Among all functionals to the quadratic extension there are exactly $(9-1)(9-3)=48$ which are nonzero on the twelve retained points. All of them kill the omitted point.

Over the cubic extension choose $a$ with $a^3=a+1$. For each first-family generator take the reciprocal of the evaluation of its right factor under $(2,a,a^2)$. For each second-family generator take the reciprocal of the evaluation of its left factor under $(1,a)$. These are all defined by independence. The resulting two parts have ranks three and two, with row and column intersections each one-dimensional. The two values in the compatibility test of Part IV agree for the original sum and differ when the first part is multiplied by two. The ranks are three and four respectively. Thus preservation of rank also fails beyond the designated extension range in this example.

## Part V. Two independently chosen extension degrees

The intermediate bound has a two-parameter form. Write $t_j=1+q+\cdots+q^j$. Fix $1\le a<h$. Require the two fixed support transformations over $k$ to transport the individual supports of all words over $\mathbb F_{q^a}$, and require rank preservation on all words over $\mathbb F_{q^h}$. These fields need not be nested. The exact minimum dimension of a failure of ambient extension is
$$
 t_h+t_a-1.
$$

For the construction in Part IV take $t_h-1$ generators of the first type and $t_a$ of the second. Increase the vector dimension of $P$ to $a+1$, still meeting the first coordinate span in the sum line. Take one representative per projective point of $P$. The minimum kernel dimension on the rational space $Q$ for an evaluation at degree $a$ is $h+1-a\ge2$, so deleting one projective point still leaves a zero. Evaluations on $P$ also have a zero. The rank proof at degree $h$ uses only that the two intersection lines are unchanged and that the missing point is the unique possible kernel line on $Q$. The ambient dimensions $t_h-1+a$ and $t_a+h$ are distinct. Both transformations would again be scalar on the entire respective spaces.

For the lower bound run Part IV with $N\le t_h+t_a-2$. The number of homogeneous forms is now at most $t_h+t_a-1\le t_h+t_{h-1}$. Thus the same small blocking-set theorem still gives the entire $h$-flat. The mixed-circuit test of Part I now requires an opposite monochromatic blocking set for degree $a$, of size at least $t_a$. The argument concentrating the $h$-flat is unchanged, since it uses only that an independent list or a circuit cannot block and that each mixed circuit requires an opposite blocking set. In the final count there are at most $t_a-1$ indices outside $D$. Replacing the partial sum by a single factor again gives too short a circuit. Replacing by two forces circuit size $t_a+1$ exactly. Its monochromatic blocking subset must have size $t_a$ and represent a projective $a$-flat by Bose–Burton. The same $t_a-2$ outside indices belong to this subset for every choice of the pair. They determine the flat since $t_a-2>t_{a-1}$. This again forces all the independent opposite factors on $D$ into a space of dimension $a+1$, impossible. This proves the formula.


---

# Uniqueness at the rank-only threshold on a rank-one basis

**Status.** Research proof pending independent review. We refer to Parts I–V of *Three thresholds for rank isometries on a rank-one basis*. The distinction here from [Gorla and Salizzoni's Property 1](https://arxiv.org/pdf/2304.13341#page=4) is that the fixed support transformations are required only on the rank-one basis.

## Theorem

Let $k=\mathbb F_q$, $q>2$, $h\ge1$, $K=\mathbb F_{q^h}$ and $t=1+q+\cdots+q^h$. Consider a $t$-dimensional matrix code over $k$ with a rank-one basis. Assume a map diagonal on that basis after fixed support transformations preserves rank over $K$, but does not extend over $k$. Up to swapping sides and restricting to the supports, its basis lines have the form
$$
 \langle u_i v_i^{\mathsf T}\rangle,\qquad 1\le i\le t,
$$
where the $u_i$ represent all projective points of an $(h+1)$-dimensional space once each and the $v_i$ form a circuit. Thus there is a unique source at the minimum. Conversely on this source every nonconstant assignment of nonzero multipliers works, by Part III.

## A full circuit on one side

Normalize the map and take a minimal obstruction $E$ as in Part II. By Part III it uses every index. The same applies to extension allowing transpose. Indeed if $L v_i=\alpha_i u_i$ and $R u_i=\beta_i v_i$ realize a transposed extension on the factors, $LR$ scales $u_i$ by $\alpha_i\beta_i$ and gives an ordinary extension.

First suppose one list, say the $v_i$, is a circuit. If the $u_i$ block every functional over $K$, the theorem follows from the equality case of Bose–Burton in Part I. Otherwise fix a mixed circuit on the $u_i$, with relation $w$. Such a circuit exists since if multipliers are constant on each left component, the map extends. Part II with the full right circuit gives a blocking list consisting of the $u_i$ and
$$
 u_* = \sum_i (w_i/c_i) u_i .
$$
In fact evaluating the list nontrivially everywhere would give a rank change. The extra vector is nonzero by the mixed circuit property.

The small blocking-set theorem of Part I applies to $t+1$ vectors. They contain every point of a projective $h$-flat. Since the original list does not block, the point $P=[u_*]$ is missing from it. All other points of that flat occur in the original list with one spare index, either repeating such a point or lying outside the underlying $(h+1)$-space $W$. In the latter case that index is a coloop and its multiplier may be chosen independently.

As in Part III, take every rational linear isomorphism $W/P\to K$ as an evaluation on $W$ and extend to be nonzero at the possible outside vector. Dividing its values on the $u_i$ by $c_i$ must again give functional values by the full-circuit pairing. On $W$ the new functional must also have kernel precisely $P$ on rational vectors, since the other points all have nonzero values. The isomorphisms span all rational linear maps to $K$, so the projected evaluations on $W/P$ are stable under this coordinate scaling. Thus the projected points, including any repetitions, are eigenvectors with eigenvalues $1/c_i$ of a single map. Since all directions are present, that map is scalar. This forces equality of multipliers on $W$ and gives an extension even in the presence of the extra coloop. The nonblocking case is impossible.

## Excluding a longer shortest cycle

If the shortest unbalanced cycle in Part II has length at least four, use the homogenized weight forms and $s$ of Part III. All $t+1$ forms must block, so they contain the points of a projective $h$-flat $F$. There is room for only one redundant form in this coverage.

From each original cycle bundle select one shared weight form. It is proportional to $s$ if its shared set is a singleton. Otherwise modulo $s$ it projects nontrivially to the summand of that bundle and to no other bundle. These summands are independent, by the separate equations on bundle sums. At most one selected form can be a singleton contribution or lie outside $F$, counting the union of these failures. Indeed if $[s]\in F$ each singleton is a repetition and each outside form is redundant. If $[s]\notin F$ the form $s$ itself already uses the only exception.

At least three selected forms remain in $F$ with nonzero bundle projections. Two of their cycle edges are disjoint. Their sum represents a point of $F$ with nonzero projections in both disjoint bundles, impossible by the local rules of Part II. No weight uses parameters from two disjoint bundles. Thus the shortest cycle is a parallel pair.

## Incomparable circuits

A nested pair of circuits includes a full circuit by coverage, already treated. For an incomparable pair take the homogeneous weight forms and $L$ of Parts III–IV. Again $t+1$ forms must block and contain a projective $h$-flat.

Apply the concentration argument of Part IV for the incomparable pair. For precision, in this case the proof does not need the support condition on other words. Each group has one multiplier by its definition or the outside-vertex argument of Part II. There is no two-neighbor rule. Opposite factors on the local list belong to a proper subset of the opposite circuit. The sole restriction on $h$ in this argument is the intersection count for the coefficient regions when the flat is in one shared space. That count still works for $h=1$, $q\ge4$, since $(q-2)q^{h-1}\ge2$ leaves a point even after omitting a coordinate point. When $q=3,h=1$ the two incomparable circuits sharing the designated pair have just four indices altogether. The shared set has size two and the two shared forms and $L$ are all proportional, leaving fewer than four projective points. This case is impossible.

Thus after interchanging sides there are $t-1$ basis elements $y_i z_i^{\mathsf T}$ of one multiplier with $y_i$ representing all but one point in a rational space $W$ of dimension $h+1$ and $z_i$ independent. The remaining basis element $x u^{\mathsf T}$ has a different multiplier and must have $x\in W$, $u\in\langle z_i\rangle$. Otherwise the independent extra direction gives an extension. Write $u=\sum_{i\in S}u_i z_i$ with $u_i\ne0$.

## A single rank-one perturbation

Let $A=\sum_i a_i y_i z_i^{\mathsf T}$ over $K$. We claim it is impossible to have both $x\in\operatorname{im}A$ and $f A=u^{\mathsf T}$ with $f(x)\ne0$ for a covector $f$. In fact adding $b x u^{\mathsf T}$ amounts to applying $I+b x f$ on the image of $A$. Taking $b=-1/f(x)$ drops the rank by one, whereas any nonidentity relative scaling restores it.

Suppose $x\in\langle y_i:i\in S\rangle$. If any rational projective point other than $[x]$ is missing on $S$, choose a $k$-linear map $W\to K$ whose kernel is that line, and write $f$ for its extended covector. Set $a_i=u_i/f(y_i)$ on $S$, zero elsewhere. This gives the forbidden perturbation by independence of the $z_i$.

If $x\notin\langle y_i:i\in S\rangle$, choose $i_0\in S$ and $c\in k^\times$ with $[x-c y_{i_0}]$ represented by some $y_j$. There is at most one forbidden choice of $c$ and $q>2$. Take $f$ of rational kernel $k y_j$, use the same coefficients on $S$, and also allow $a_j\ne0$. Then $x$ is in the image, $fA=u^{\mathsf T}$ and $f(x)\ne0$, another contradiction.

Hence all points other than $[x]$ occur on $S$. This forces $S$ to be the whole independent list, $[x]$ the missing point and the opposite list including $u$ a circuit. This is precisely the claimed configuration. Any bijection between two circuits of the same size is realized up to line scalings by a linear isomorphism, by normalizing their unique relations to sum relations. This proves uniqueness of the source.


---

# Uniqueness when the support and rank tests use different fields

**Status.** Research proof pending independent review. We use Parts I–V of *Three thresholds for rank isometries on a rank-one basis*. At the intermediate dimension minimum there is a unique source up to the natural equivalences, including interchange of the two sides.

Let $k=\mathbb F_q$, $q>2$, and $t_j=1+q+\cdots+q^j$. Fix $1\le a<h$. Suppose a matrix code with a rank-one basis admits a linear map with fixed support transformations on all words over $\mathbb F_{q^a}$, preserving rank over $K=\mathbb F_{q^h}$, which does not extend to an ambient rank isometry. The support condition is [Gorla and Salizzoni's Property 1](https://arxiv.org/pdf/2304.13341#page=4). Its auxiliary transformations may themselves be taken over $\mathbb F_{q^a}$, by the descent at the end.

## Theorem

Suppose the minimum dimension $N=t_h+t_a-1$ is attained. Put $d=t_h-1$ and $b=t_a$. After interchanging sides if needed and restricting to the supports, the two families of generators have the form
$$
 y_i z_i^{\mathsf T}\ (1\le i\le d),\qquad e_j p_j^{\mathsf T}\ (1\le j\le b).
$$
The normalized map scales one family by one scalar and the other by a different scalar.

* The $y_i$ represent all points but one, $[x]$, of the projective space on a vector space $W$ of dimension $h+1$. The $e_j$ are independent and their span meets $W$ in the line of $x=\sum_j e_j$.
* The $z_i$ are independent, with span $Z$. The $p_j$ represent every projective point of a space $P$ of vector dimension $a+1$. The intersection $P\cap Z$ is precisely the line of $\sum_i z_i$.

These data determine the source up to left and right multiplication. In particular its support dimensions up to order are
$$
 t_a+h,\qquad t_h+a-1.
$$
Existence is the construction in Parts IV–V of the companion note with the two sides interchanged.

## Extracting the two families

Undo the fixed support transformations over $k$. In the proof of Part IV of the companion note the inclusion-minimal obstructing set is now the full index set, since a smaller one would contradict the lower bound. Indeed for a diagonal map any transposed extension also gives an ordinary one. If $L v_i=\alpha_i u_i$ and $R u_i=\beta_i v_i$ on rank-one basis factors, $LR$ scales $u_i$ by the desired $\alpha_i\beta_i$.

The concentration argument of Part IV applies unchanged through the step immediately preceding its last count. The number of forms is at most $N+1=t_h+t_a\le t_h+t_{h-1}$, within the same small blocking-set bound. It supplies a set $D$ of $d$ indices of one multiplier whose left factors $y_i$ represent all points of $W$ but one, and whose right factors $z_i$ are independent. Interchange sides first if necessary. Write $B$ for the $b$ remaining indices.

Take a mixed left circuit $C$. By Part I it has a monochromatic subset whose opposite factors block every functional over $\mathbb F_{q^a}$, requiring at least $b$ entries. So it meets $D$, and $B_0=C\cap B$ is independent on the left and includes an index with a different multiplier. Its span $U_0$ meets $W$ in at least the line of the partial sum $x$ of the circuit relation on $B_0$.

First $U_0$ does not contain $W$. Otherwise restrict to $W$ a coordinate functional in the basis on $B_0$ at an index of different multiplier. This restriction is nonzero since it is nonzero at $x$. Choose a second coordinate functional with independent restriction. In the kernel of this second restriction there are $q^{h-1}$ projective points where the first is nonzero. At least one is represented on $D$. Its expansion gives a mixed left circuit of size at most $b$, impossible.

Among the projective lines in $W$ through $[x]$, at least $q^{h-1}$ have no other point in $\mathbb P(U_0)$. On some such line there are two other points represented on $D$ whose right factors are independent modulo the right span on $B$. Indeed on each line consider the $q$ other points. Only one point across all lines can be missing. The total rank loss of all the selected $z_i$ under the quotient is at most $b$ by independence. The sum of losses on disjoint sublists is at most this total loss. Failure on every line would require
$$
 (q-1)q^{h-1}\le b+1,
$$
whereas $b\le(q^h-1)/(q-1)$ and $q\ge3,h\ge2$ give the strict reverse inequality.

Express $x$ using the two selected points. Together with $B_0$ this gives a mixed circuit because the two spans meet in just the line of $x$ and all coefficients are nonzero. The two new right factors are independent modulo the old ones, so neither can be necessary to a blocking set. In fact a functional avoiding all retained vectors can be extended to avoid both new ones. Thus $B_0$ already contains a monochromatic right blocking list. Its size is at most $b$, forcing $B_0=B$, a single different multiplier, with the right factors representing all projective points of an $(a+1)$-dimensional vector space by Bose–Burton. The left factors of $B$ are independent.

Now $W\cap U_0$ has dimension one. Every represented point in that intersection must use every coordinate on $B$ or it would give a mixed circuit of size at most $b$. If the dimension were at least two, choose two independent coordinate functionals on the intersection. Their two distinct kernels contain between them at least two different points. Both would have to be missing, a contradiction. Rescale the $e_j$ so that $x=\sum_j e_j$, possible since all indices in $B_0=B$ occur in the relation.

## A criterion for forcing a rank change

Put $T=P\cap Z$ and use the $z_i$ as coordinates on $Z$. We have $T\ne0$ since there must be a mixed right circuit. For
$$
 A=\sum_i a_i y_i z_i^{\mathsf T},\qquad B'=\sum_j b_j e_j p_j^{\mathsf T}
$$
over $K$, suppose $x$ belongs to $\operatorname{im} A$ and all $b_j$ are nonzero. Then $x$ also belongs to $\operatorname{im} B'$ provided the values $1/b_j$ are induced by a single functional on the $p_j$. We will always arrange this. Their image intersection is then precisely $Kx$.

On $\operatorname{row}A$ define the functional $g_A$ by $g_A(f A)=f(x)$ for a row covector $f$. This is well defined because $x$ lies in the image. Suppose
$$
 J=\operatorname{row} A\cap P_K
$$
is defined over $k$ and $g_A$ is injective on the rational vectors of $J$ as a map to $K$. Since $\dim_k P=a+1\le h$, extend $-g_A$ there to an injective $k$-linear map $P\to K$. Call its $K$-linear extension $g$ and take $b_j=1/g(p_j)$. The prescribed values give $x\in\operatorname{im} B'$ by extending $g$ to the ambient column evaluation space, and $g_{B'}=g$ on $P_K$ by the row equations.

If $J\ne0$, the ranks of $A+B'$ and $\lambda A+B'$ differ for any $\lambda\ne0,1$. Indeed the image of the stacked map contains $(x,-x)$ because the two prescribed preimage systems agree on $J$. Equivalently their prescriptions $g_A$ and $-g_{B'}$ define a single functional on the sum of the row spaces. The image does not contain $(x,-\lambda x)$, since the two prescriptions now disagree on $J$. These lines are the only possible kernels when projecting the stacked image by $(u,v)\mapsto u+v$ or $(u,v)\mapsto \lambda u+v$. Thus the first rank is exactly one smaller. For the normalized diagonal map take $\lambda$ equal to the ratio of its two multipliers. Such an $A$ is therefore impossible.

## The missing point and the right intersection

Choose $0\ne u\in T$ with minimal support $S$. The rational vectors of $T$ supported in $S$ form the line $ku$, by cancellation of a coordinate. Write $W_S=\langle y_i:i\in S\rangle$.

Suppose first that $x\in W_S$. If there is a point $[w]$ of $W$ distinct from $[x]$ which does not occur among the $y_i$ for $i\in S$, take a $k$-linear map $f:W\to K$ of kernel $kw$, using $\dim_k K=h$. Use its linear extension over $K$ as a covector and set
$$
 a_i=u_i/f(y_i)\quad(i\in S),\qquad a_i=0\quad(i\notin S).
$$
Then $x$ is in the image and $fA=u$. The space $J$ is exactly $Ku$ by the support restriction, and $g_A(u)=f(x)\ne0$. This contradicts the rank criterion.

It remains to exclude $x\notin W_S$. Pick $i_0\in S$ and choose a nonzero scalar $c\in k$ such that
$$
 [w]=[x-c y_{i_0}]
$$
is a represented point. There is at most one forbidden choice since $x,y_{i_0}$ are independent and only one point is missing. Let $y_j$ represent $[w]$, so $x=c y_{i_0}+b_* y_j$ with $b_*\ne0$ and $y_j\notin W_S$. Choose $f$ with kernel $k y_j$ and the same coefficients as above on $S$. Allow also $a_j\in K^\times$, leaving all other coefficients zero. Again $x$ is in the image, $fA=u$ and $g_A(u)=f(x)\ne0$.

The row space is independent of the nonzero choice of $a_j$. It is the direct sum of the old row space and the line of $z_j$ since $y_j\notin W_S$. The space $J$ contains $Ku$ and lies in the extension of the rational subspace of $T$ supported in $S\cup\{j\}$. This subspace has dimension at most two by projecting to coordinate $j$. Thus $J$ is rational and either has dimension one, already a contradiction, or has dimension two. In the latter case take a rational second vector $v\in J$ with $v_j\ne0$. By evaluating the row coefficients at $i_0,j$,
$$
 g_A(v)=c\,v_{i_0}/a_{i_0}+b_* v_j/a_j .
$$
As $a_j$ varies this takes $q^h-1>q$ different values. Choose it outside $k g_A(u)$. The restriction on rational vectors of $J$ is now injective, another contradiction.

Therefore $x\in W_S$ and every point distinct from $[x]$ occurs in $S$. Since the entire list has only $t_h-1$ elements, $[x]$ is the missing point and $S$ is the full list. Minimality of $S$ implies $\dim T=1$. Rescaling the independent $z_i$ puts the generator of $T$ in sum form.

To match two resulting configurations, choose linear maps of the projective configurations on $W,P$ sending the distinguished line generators to their counterparts. These maps induce the orders for matching the opposite independent lists. On the intersections the maps agree precisely because the distinguished vectors are the sums of the matched lists. This proves uniqueness on the supports.

## Descent of the support transformations

Suppose the fixed support transformations initially exist only over $\mathbb F_{q^a}$. On each side they send the rational lines of the rank-one basis factors to fixed rational target lines. A rational map with the same line matches can be chosen independently on each side. Indeed, express the remaining vectors in a selected basis on the span, and do the same on the target. Their nonzero coefficient ratios prescribe rational ratios between the unknown line scalings. A solution over the extension gives one over $k$ by propagating values from one vertex in each connected component of these ratio constraints. Extend the resulting isomorphism on the span to complements arbitrarily.

After these rational normalizations the map is diagonal over $k$ with scalars $d_i$. Over the extension the original additional transformations act on each factor line by scalars $\alpha_i,\beta_i$, constant throughout the left and right circuit components respectively. The scalings $d_i/(\alpha_i\beta_i)$ preserve both supports there. For a left circuit admitting a right functional nonzero on all its entries, support preservation forces these adjusted scalings to agree by the circuit relation. This prescribes just ratios of the $\beta_i$, since all $\alpha_i$ on it are equal. The symmetric circuits prescribe just ratios of the $\alpha_i$. All ratios belong to $k$. Imposing also the component equalities, one can again propagate to obtain rational solutions. These conditions suffice. Indeed on each fixed right evaluation the relation space among the active left vectors is spanned by its circuit relations, so the adjusted scalings preserve the kernel test. The same holds after transposing. The rational scalar assignments are realized by scaling the direct summands of the two factor spans. This proves the descent used above.


---

# Finite checks

~~~python
"""Independent finite checks for the three scalar-extension examples.

No external packages are required. Random checks are deterministic and are
separate from the exhaustive small linear-functional checks.
"""
from itertools import product
from random import Random


class Field:
    """F3, F3[a]/(a^2+1), or F3[a]/(a^3-a-1)."""

    def __init__(self, degree):
        self.degree = degree
        self.size = 3**degree
        self.elements = range(self.size)
        self.poly = {1: [0], 2: [2, 0], 3: [1, 1, 0]}[degree]
        self.add = [[self._add(i, j) for j in self.elements]
                    for i in self.elements]
        self.mul = [[self._mul(i, j) for j in self.elements]
                    for i in self.elements]
        self.inv = [0] + [row.index(1) for row in self.mul[1:]]

    def _digits(self, x):
        return [(x // 3**i) % 3 for i in range(self.degree)]

    def _pack(self,c):
        return sum((v % 3) * 3**i for i, v in enumerate(c))

    def _add(self, i, j):
        return self._pack(a + b for a, b in zip(self._digits(i), self._digits(j)))

    def _mul(self, i, j):
        d = self.degree
        cs = [0] * (2*d - 1)
        for k, a in enumerate(self._digits(i)):
            for l, b in enumerate(self._digits(j)):
                cs[k + l] += a*b
        for k in reversed(range(d, len(cs))):
            for l, b in enumerate(self.poly):
                cs[k - d + l] += cs[k]*b
        return self._pack(cs[:d])

    def dot(self, x, y):
        a = 0
        for b, c in zip(x, y):
            a = self.add[a][self.mul[b][c]]
        return a

    def rref(self, rows):
        a = [list(row) for row in rows]
        pivot = 0
        for j in range(len(a[0])):
            r = next((i for i in range(pivot, len(a)) if a[i][j]), None)
            if r is None:
                continue
            a[r], a[pivot] = a[pivot], a[r]
            m = self.mul[self.inv[a[pivot][j]]]
            a[pivot] = [m[t] for t in a[pivot]]
            for i, row in enumerate(a):
                if i != pivot and row[j]:
                    m = self.mul[self.mul[2][row[j]]]
                    a[i] = [self.add[b][m[c]] for b, c in zip(row, a[pivot])]
            pivot += 1
        return a[:pivot]


def points(n):
    return [x for x in product(range(3), repeat=n) if any(x)
            and next(a for a in x if a) == 1]


def hybrid(field, ca, cb):
    z = [x for x in points(3) if x != (1, 0, 0)]
    p = points(2)
    result = [[0]*6 for _ in range(13)]
    for i, (a, u) in enumerate(zip(ca, z)):
        result[i] = [field.mul[a][v] for v in [u[0]]*4 + list(u[1:])]
    for j, (b, u) in enumerate(zip(cb, p)):
        for i, v in enumerate([u[0]]*12 + [u[1]]):
            result[i][j] = field.add[result[i][j]][field.mul[b][v]]
    return result


def test():
    rng = Random(230413341)
    z = [x for x in points(3) if x != (1, 0, 0)]
    for d in (1, 2, 3):
        f = Field(d)
        witnesses = [w for w in product(f.elements, repeat=3)
                     if all(f.dot(w, v) for v in z)]
        if d == 1:
            assert not witnesses
        elif d == 2:
            assert len(witnesses) == 48 and all(w[0] == 0 for w in witnesses)
        else:
            assert any(w[0] for w in witnesses)
        for _ in range(2000):
            ca = [rng.choice(f.elements) for _ in range(12)]
            cb = [rng.choice(f.elements) for _ in range(4)]
            m = hybrid(f, ca, cb)
            n = hybrid(f, [f.mul[2][a] for a in ca], cb)
            if d <= 2:
                assert len(f.rref(m)) == len(f.rref(n))
            if d == 1:
                assert f.rref(m) == f.rref(n)
                assert f.rref(zip(*m)) == f.rref(zip(*n))
        print('Field size', f.size, 'avoiding functionals', len(witnesses))
        if d == 3:
            ca = [f.inv[f.dot((2, 3, 9), v)] for v in z]
            cb = [f.inv[f.dot((1, 3), v)] for v in points(2)]
            m = hybrid(f, ca, cb)
            n = hybrid(f, [f.mul[2][a] for a in ca], cb)
            ranks = [len(f.rref(m)), len(f.rref(n))]
            assert ranks == [3, 4]
            print('Rank change over F27', ranks)


if __name__ == '__main__':
    test()

~~~
