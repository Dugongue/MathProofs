# Simultaneous elimination for unordered binary flags

We consider trilinear forms over $\mathbb F_2$ with three ordered modes. Each mode is a direct sum of unordered blocks of a common dimension within that mode. Every block has a complete flag. Allowed maps permute the blocks within each mode and preserve the flags. This is the problem $\mathcal F(\infty,1)$ over the binary field.

We obtain three results.

* There is a polynomial-size reduction to graph isomorphism when the successive spaces of attainable changes are nondegenerate for the coordinate dot product. The block dimensions can be arbitrary. Small total degeneracy can also be allowed. If each space has a complement invariant under the attainable permutations of the preceding prefix, there is a polynomial-time Turing reduction to graph isomorphism even with unbounded degeneracy.
* In general there is a deterministic polynomial-time Turing reduction to string isomorphism under a permutation group given by generators. It uses at most $N$ successive layers for total dimension $N$. On success it recovers a comparison and generators of the automorphism group as well. The relation tested at a layer is a family of affine subspaces with a succinct description by permutations of at most $2N^3$ points.
* A different attempt using spans of low tensor powers of the entire shear orbit loses information. Even for one $n$ by $n$ matrix it can take degree $n$ to distinguish two orbits.

All arguments below concern explicit finite objects. We give the group operations for the reductions, including how to use a decision oracle. We make no assumption that general string isomorphism reduces to graph isomorphism.

## 1. Layers of the tensor

Choose adapted bases. Every permitted block map in those bases is upper unitriangular because the ground field is binary. Write $U$ for the product of the unitriangular groups, $\Pi$ for the product of the three symmetric groups on blocks, and $\Gamma=U\rtimes\Pi$. Write $\pi$ for the projection. Use the left action on forms by substitution of the inverse maps. Compare equal formats and flag types, treating an empty mode directly.

Index a basis vector by its block and its level $i$, starting at $i=0$. Group **all** coefficients with level sum $i+j+k=s$ in one vector $v_s(T)$ on the set $I_s$ of their positions. Put $V_s=\mathbb F_2^{I_s}$. The block permutation group permutes these positions, preserving each ordered level triple. For positive mode dimensions,

$$
 0\le s\le N-3,\qquad \sum_s |I_s|=\dim X\dim Y\dim Z\le N^3 .
$$

The prefix $T_{<s}$ consists of all strictly lower layers. Upper triangular substitution uses levels at most the three indicated levels, and equality in the sum forces equality in every level. Thus

$$
 v_s(gT)=\pi(g)v_s(T)+b_s(g,T_{<s}). \tag{1}
$$

One can evaluate $b_s$ by taking all coefficients outside the prefix zero. There is no dependence on unprocessed data. The entire prefix is itself acted on by $\Gamma$.

Let

$$
 A_s(T)=\operatorname{Stab}_\Gamma(T_{<s}),\qquad
 K_s(T)=A_s(T)\cap U,\qquad
 P_s(T)=\pi(A_s(T)).
$$

On $A_s(T)$ the map $b(g)=b_s(g,T_{<s})$ satisfies

$$
 b(gh)=b(g)+\pi(g)b(h).
$$

In particular $b$ is additive on $K_s(T)$ and

$$
 D_s(T)=b(K_s(T))\le V_s,\qquad
 K_{s+1}(T)=\ker(b|_{K_s(T)}). \tag{2}
$$

Here $D_s(T)$ records simultaneous changes on the whole layer. For example, if many coefficients use the same shear, their changes must use its one common value. Under $T\mapsto gT$ one has

$$
 K_s(gT)=gK_s(T)g^{-1},\qquad D_s(gT)=\pi(g)D_s(T).
$$

Indeed the differences of two current layers over the same prefix transform by the linear part of (1). In particular every $D_s$ is unchanged by pure shears, including changes of adapted bases.

### Working in the pure shear kernel

The spaces $D_s$ and generators of all the $K_s$ can be found in polynomial time without finding any permutation. Start at $K_0=U$ with elementary additions. At each layer the images of the current generators span $D_s$. A linear combination of their images can be lifted by multiplying the corresponding generators in any fixed order.

To impose the kernel in (2), take one binary coordinate of the homomorphism at a time. For a nonzero coordinate take representatives $1,r$ for its two values. With a generating list including inverses, form

$$
 t g (t')^{-1},
$$

where $t$ is a representative, $g$ a generator and $t'$ represents the value of $tg$. These elements generate the kernel by telescoping along a word of value zero. A zero coordinate makes no change.

After every such step shorten the list. Order the strictly upper entries of all blocks by increasing distance from the diagonal, with ties fixed for this calculation. On elements with zero earlier entries the current entry adds under multiplication, since cross terms use smaller distances. Store at most one element per leading nonzero entry. Reduce a new element by a stored one at the same leading entry until it becomes the identity or acquires a previously unused leading entry. Each multiplication strictly advances the leading entry. Each processed generator lies in the group generated by the resulting list, and every stored element belongs to the original group. There are at most $N^2$ available entries. Thus all lists stay polynomial, and the ordering used for the calculation imposes no extra structure on $D_s$.

## 2. A graph reduction using orthogonality

Use the standard dot product of the coefficient positions in each $V_s$. Put

$$
 R_s=D_s\cap D_s^\perp,\qquad r_s=\dim R_s,\qquad r=\sum_s r_s.
$$

All these spaces and numbers transform naturally under block permutations.

**Theorem 1.** If $r=0$, equivalence reduces in deterministic polynomial time to graph isomorphism by a single object encoding. More generally fix nonnegative integers $C,B$. The same holds on the following class, with a polynomial-time test of membership.

* $r\le C\log_2(2+N)$.
* Some $S\in U T$ admits vectors $p_s\in V_s$ of total Hamming weight at most $B$ such that $v_s(S)+p_s\in D_s^\perp$ for every $s$.

In particular any fixed bound on $r$ alone suffices.

**Proof.** Suppose first that $r=0$. Hold the processed prefix fixed at each step. With $W$ the current tensor, replace its layer by the unique element of

$$
 (v_s(W)+D_s)\cap D_s^\perp .
$$

It exists since $V_s=D_s\oplus D_s^\perp$. Lift the required change by (2), applying the same shear to the whole tensor, including every later layer. Any two tensors in $UT$ with an identical processed prefix are carried to each other by a shear stabilizing that prefix. Their sets of attainable next layers are therefore identical. Thus the procedure gives the unique tensor in $UT$ satisfying all the orthogonality conditions. It is equivariant under block permutations. Testing its entries up to block permutations suffices.

In the general case enumerate all lists $(p_s)_s$ of the permitted total weight. There are at most $(1+N^3)^{O(1+B)}$ lists. For each list perform the same process, this time keeping every possible layer in

$$
 (v_s(W)+D_s)\cap(p_s+D_s^\perp).
$$

The intersection is empty or one coset of $R_s$. Each continuation therefore has at most $2^{r_s}$ choices, all found by linear algebra. One lift per choice suffices by the prefix argument. The number of branches per list at any depth is at most $2^r$. The resulting set $\mathcal C(T)$ of completed tensors, with repetitions removed, is precisely the subset of $UT$ satisfying the second condition. It is independent of lift choices and transforms equivariantly. Nonemptiness tests the condition after checking the bound on $r$. If $r$ is bounded by a constant, take $B$ equal to that bound. Indeed

$$
 D_s+D_s^\perp=R_s^\perp .
$$

The coordinate vectors span $R_s^*$ by restriction of the dot product. At each step one can match the restriction of $v_s(W)$ using at most $r_s$ of them, yielding a suitable $p_s$ and a nonempty intersection. This constructs a complete branch.

For the graph encoding use a sort for the elements of $\mathcal C(T)$ and one for each of the three block sets. For each level triple put a relation on a tensor and three blocks for entries equal to one. Use the format and levels as colours. The arity is four. An isomorphism acts by one common block permutation on the entire set of tensors. Conversely, if it matches even one member to a member of the other set, those two tensors are shear translates of the respective inputs, so the original inputs are equivalent. Equivalence gives an isomorphism by equivariance. To obtain a graph, encode each relation tuple by a vertex with a separate coloured port to each of its arguments. Colours may be removed by giving each vertex three pendant paths of lengths one, two and a colour-dependent length at least three. The old vertices have degree at least three and all added vertices have degree at most two. This proves the theorem. $\square$

### An unbounded family

Let $E$ be any ternary relation on three block sets. Give every block length $d$ and use

$$
 T_E=\sum_{(a,b,c)\in E}\ \sum_{t=0}^{d-1} x_{a,t} y_{b,t} z_{c,t}.
$$

For a fixed layer $s$, a shear from $t$ to $i>t$ in one argument of one active block contributes at weight $i+2t$ the indicator of all incident triples at those levels. We claim $D_s$ is spanned by these indicators of weight $s$. To see this, write the three substitution matrices in each incident triple with rows indexed by the old level $t$. A shear stabilizing the lower layers has all off-diagonal entries of weight $i+2t<s$ zero in active blocks. Induct on $t$ and inspect the coefficient at $(i,t,t)$ or its corresponding ordered version. In the term with old level $t$ this is exactly the indicated matrix entry. An earlier old level $u<t$ contributes zero since its entry to $i$ has smaller weight $i+2u$. Later old levels cannot contribute. Thus every term with two or more raised levels at weight $s$ vanishes, since its individual changes have strictly smaller weights. Each indicated single change is itself attainable without disturbing lower layers. This proves the claim.

The nonempty indicators have disjoint supports, since the higher level specifies its argument and the block in that argument specifies the incident set. Thus for every active block of even degree each level change contributes one to the total $r$. In particular if every nonzero degree is odd then $r=0$. This applies to all permitted transforms of $T_E$.

This family retains graph isomorphism. Use the incidence relation of vertices and edges with one original element in the third sort. At each original element add two incident triples with fresh private elements in the other two sorts, adding one more if needed for odd degree. Now the original elements have degree at least three and the added ones have degree one. The original incidence can be read back and every original isomorphism extends. The layer at $(0,0,0)$ already retains this relation under the allowed maps, and any matching of the relation acts on the full tensor. The common flag length can grow polynomially with the graph size.

### A more general splitting condition

Call a layer split if $D_s(T)$ has a $P_s(T)$-invariant linear complement in $V_s$. This concerns the actual block permutations attainable through the previous layers, with all their possible shear lifts. It is invariant under changes of adapted bases and block relabelling. Nondegeneracy suffices, by using the orthogonal complement. Splitting also holds for arbitrary $D_s$ if $P_s$ has odd order, by averaging any projection.

**Proposition 1a.** If every layer is split, the comparison has a deterministic polynomial-time Turing reduction to graph isomorphism. Membership in this class also has such a reduction. No bound on $r$ is needed.

**Proof.** Maintain a shear translate $W$ such that

$$
 \operatorname{Stab}_{\Pi}(W_{<s})=P_s(W).
 \tag{3}
$$

Initially this holds for the empty prefix. Compute generators of the left side by graph isomorphism on the prefix using the level-coloured relations of Theorem 1. For completeness, order the block labels temporarily. For each label in turn fix all preceding labels and try every possible image of this label by giving the marked sources and targets matching distinct colours. Obtain a full witness to each successful test by continuing the same procedure one label at a time. The witnesses at the successive levels form transversals in the point stabilizer chain and together generate the group. All these queries use polynomial-size graphs.

Find a linear map $p:V_s\to D_s$ equal to the identity on $D_s$ and commuting with those generators. These are linear equations. They have a solution precisely when this layer splits, by taking the kernel of $p$ as complement. Replace $v=v_s(W)$ by $v+p(v)$ using a shear from $K_s(W)$ applied to the whole tensor.

To verify (3) at the next step, every permutation of the earlier prefix is itself an admissible prefix lift by (3). All its lifts are obtained by left multiplication by $K_s(W)$. Therefore it extends at this step precisely when it preserves the coset $v+D_s$. But $v+p(v)$ is the unique representative in the invariant complement, so preserving the coset is equivalent to preserving this actual vector. This proves the induction. It also proves that a failed splitting test certifies failure of the intrinsic condition. A run on a single input suffices to test membership.

For comparison, keep the two processed prefixes identical. They start empty. Use the same projection on both sides, since all the groups and spaces needed for it use only the common prefix. Test the two enlarged prefixes for isomorphism by block permutations alone. The same coset argument proves that this is necessary and sufficient for extending the prefix comparison. If the test succeeds use a witnessing permutation to align the two processed prefixes, acting on the whole tensor. At the end a match has been constructed. These choices need no canonical projection or canonical prefix labelling. $\square$

For example use the preceding diagonal construction with two triples $(a,b,c)$ and $(a,b',c')$ and one additional triple $(a',b,c')$ on two blocks per mode. The degrees of the two blocks in each mode are different. Thus the first layer already fixes all block permutations and every layer splits. At each level change in the block $a$ the corresponding indicator has weight two and is orthogonal to every displacement on that layer by disjoint support. The total $r$ grows at least as $\binom d2$.

## 3. The intrinsic obstruction at every layer

The spaces $D_s$ do not by themselves decide equivalence. Even the first layer, on which $D_0=0$, can carry a nontrivial comparison. We next give the additional data needed on an arbitrary layer, including when the preceding prefixes have nontrivial joint symmetries.

For a pair of tensors $T,T'$ let $P_s(T,T')$ be the block permutations of all comparisons taking the first prefix to the second. For each $\sigma\in P_s(T,T')$ set

$$
 \mathcal B_s(T,T';\sigma)=
 \{v_s(gT)+v_s(T')\mid
    (gT)_{<s}=T'_{<s},\ \pi(g)=\sigma\}.
$$

**Lemma 2.** Each $\mathcal B_s(T,T';\sigma)$ is one coset of $D_s(T')$. Write $z_s(T,T';\sigma)$ for its value in $V_s/D_s(T')$. Then

$$
 P_{s+1}(T,T')=
 \{\sigma\in P_s(T,T')\mid z_s(T,T';\sigma)=0\}.
$$

If $\tau\in P_s(T',T'')$, the composition formula is

$$
 z_s(T,T'';\tau\sigma)=
 z_s(T',T'';\tau)+\tau z_s(T,T';\sigma).
$$

Changing adapted bases by pure shears in either input leaves these quotient values unchanged.

**Proof.** All lifts with the same permutation and prefix differ by left multiplication by $K_s(T')$. This proves the coset and zero assertions by (2). A prefix comparison with permutation $\tau$ carries $D_s(T')$ to $D_s(T'')$, since these spaces depend only on the lower layers. Apply (1) to two vectors over the middle prefix. Their difference transforms by $\tau$. Taking their respective current values from $gT$ and $T'$ gives the composition formula. A pure change of basis, viewed as a comparison to the changed tensor, has permutation identity and zero obstruction. Apply the composition formula on both sides. $\square$

In particular for one input $T$ this is a crossed homomorphism from $P_s(T)$ to $V_s/D_s(T)$. It does not require a section of $A_s(T)\to P_s(T)$. The associated subspaces

$$
 \{(u,t)\in V_s\oplus\mathbb F_2\mid
   u+D_s(T')=t z_s(T,T';\sigma)\}
$$

recover the attainable differences by setting $t=1$. The number of possible permutations indexing them can be large. We give a succinct representation of the entire family and specify what is needed to produce it.

## 4. Reduction to permutation groups on strings

The decision problem used here takes a permutation group given by generators on a finite set and two binary strings on that set. It asks whether a group element takes the first string to the second, or equivalently takes one specified subset to the other.

**Theorem 3.** The unrestricted comparison of unordered complete binary flags reduces by a deterministic polynomial-time Turing reduction to this decision problem. There are at most $N$ successive layer comparisons. The comparison for layer $s$ uses a permutation group on $2|I_s|$ points. Its transporter and stabilizer computations take $O((2|I_s|)^4)$ decision queries. On success the algorithm can return an actual comparison and generators of the target automorphism group, including the pure shear kernel.

**Proof.** Put $A=A_s(T')$. On this group form the homomorphism

$$
 \Phi_s(a)=(v_s(aT')+v_s(T'),\pi(a))
       \in V_s\rtimes\Pi .
$$

The multiplication is $(u,\sigma)(v,\tau)=(u+\sigma v,\sigma\tau)$, so the homomorphism law follows from (1). Its image contains exactly the pairs $(u,\sigma)$ with $\sigma\in P_s(T')$ and $u$ in the corresponding affine space of Lemma 2. Its kernel is $K_{s+1}(T')$.

Use the action on $I_s\times\mathbb F_2$ given by

$$
 (u,\sigma)(i,b)=(\sigma i,b+u_{\sigma i}).
$$

This is faithful on $V_s\rtimes\Pi$ because every layer contains every triple of blocks at some common level triple, so the induced action detects the three block permutations. A vector $v$ is encoded by the subset $\{(i,v_i)\mid i\in I_s\}$. Its image encodes $u+\sigma v$.

Suppose a comparison $g_0$ on the earlier prefix is known. Initially use the identity. Put

$$
 \delta=v_s(g_0T)+v_s(T').
$$

The entire family of discrepancies with its permutation labels in Lemma 2 is the single coset

$$
 \Phi_s(A)\,(\delta,\pi(g_0)).
$$

This expression is independent of the chosen $g_0$, since every prefix comparison belongs to $Ag_0$. The current layer can be matched exactly when the subset encoding $\delta$ is transportable to the subset encoding zero under $\Phi_s(A)$. If so, lift one such permutation to $a\in A$ and use $ag_0$ as the next comparison. For the next stabilizer lift generators of the stabilizer of the zero subset in $\Phi_s(A)$ and adjoin generators of $K_{s+1}(T')$ computed by Section 1. This is exactly $A_{s+1}(T')$, since a comparison with zero displacement stabilizes the current layer. It keeps every earlier constraint.

Initially $A_0(T')=\Gamma$ has elementary shear generators and lifted transpositions of blocks. For subsequent steps we show next that the lifted stabilizer generators can be bounded by the square of the current permutation degree. Hence the input to each successive comparison has polynomial size. All lifts can be kept as actual block matrices with their permutations, since multiplication, inversion and applying a map to a tensor use polynomial time.

### The oracle and lifts

Let $H$ act on $D$ points, numbered $1,\ldots,D$, with a chosen preimage in the matrix group for each input generator. Use $H_i$ for the pointwise stabilizer of the first $i$ points. We explain how to obtain coset representatives for each $H_i/H_{i+1}$ and preimages of those representatives in polynomial time. The quotients here are sets of left cosets.

Maintain nested generating lists with generated groups $J_i\le H_i$, starting with $J_0=H$ and all other lists empty. At each $i<D$ form the orbit of $i+1$ under $J_i$ and store a representative $t_x$ carrying $i+1$ to each point $x$ of that orbit, with the identity at the starting point. This takes a traversal using the generators and their inverses, keeping a preimage of each product. For every such $x$ and generator or inverse $g$ of $J_i$ form

$$
 t_{gx}^{-1} g t_x .
$$

These elements generate the point stabilizer in $J_i$ by telescoping along a word. For each element try to express it in the later lists. Starting at level $j=i+1$, an element fixing the first $j$ points can be multiplied on the left by the inverse of the stored representative of its image of $j+1$. This fixes one more point. If the image is absent, insert the current remainder in the lists through level $j$ and restart the orbit tests. The remainder belongs to $H_j$ and the orbit at level $j$ grows strictly. There can be at most $D^2$ such insertions, counting orbit sizes over levels. When no test fails, every indicated point stabilizer equals $J_{i+1}$, so induction gives $J_i=H_i$ throughout. Reaching the end gives the identity permutation, with no requirement that a preimage be the identity matrix. This constructs all required representatives with preimages using polynomial work.

To search a coset $aH_i$ for a transporter of one string to another, try its at most $D$ child cosets $at_xH_{i+1}$. A decision query in $H_{i+1}$ with the target pulled back by $at_x$ says whether the child works. Following a successful child down to the last point gives a transporter with preimage in $O(D^2)$ queries. To generate the string stabilizer, do the search with equal strings for every $t_x H_{i+1}$ at each $i$. The successful elements are transversals at each level for the stabilizer's own point chain, hence generate it. There are at most $D^2$ of them, and the total number of queries is $O(D^4)$. This proves all the algorithmic assertions. $\square$

In particular $\sum_s 2|I_s|\le 2N^3$ and the total number of decision queries is $O(N^{12})$. This loose bound allows adaptive queries within and between layers. The pure displacement spaces in (2) require no oracle. The signed permutation cosets representing the rest of the data use the preceding stabilizer calculations. They are intrinsic as sets of transformations. A generating list for such a set is neither a canonical list nor a graph encoding.

## 5. A sharp limitation of bounded-degree orbit spans

One might try to replace all successive tests by one binary subspace on a polynomial number of permutation coordinates. For an integer $k\ge0$ consider

$$
 W_k(T)=\operatorname{span}_{\mathbb F_2}
 \{(1,S)^{\otimes k}\mid S\in UT\}.
$$

Here $S$ denotes the full coordinate vector. Block permutations act by permuting the tensor-power coordinates, and pure shears leave the space unchanged. The annihilator records all polynomial identities of degree at most $k$ on the orbit, since the constant coordinate allows padding a monomial. For fixed $k$ the construction takes polynomial time. Begin with the single displayed vector for $T$ and close its span under the elementary shear generators. A basis can grow at most to the ambient dimension, and closure gives exactly the orbit span.

**Theorem 4.** For every $n\ge2$ two inequivalent forms in format $(n,n,1)$ with just one completely flagged block per mode have identical $W_k$ for every $k<n$, and different $W_n$.

**Proof.** Use the line as a scalar argument and write the two matrices as

$$
 T_b=\operatorname{diag}(I_{n-1},b),\qquad b\in\mathbb F_2 .
$$

The orbit consists of $L T_b U_1$ with $L$ lower unitriangular and $U_1$ upper unitriangular. In particular the two ranks distinguish the orbits. Write $s=n-1$ and let $x_1,\ldots,x_{s+1}$ be binary variables. Use

$$
 A=I_s+\sum_{i=1}^{s-1}x_i E_{i,i+1},\qquad
 M_b(x)=
 \begin{pmatrix}
 A & x_s e_s\\
 x_{s+1}e_1^{\mathsf T} & b
 \end{pmatrix}.
$$

The upper right entry of $A^{-1}$ is $\prod_{i=1}^{s-1} x_i$, by the finite geometric series, including the empty product at $s=1$. The last Schur complement is therefore

$$
 b+\prod_{i=1}^{s+1}x_i .
$$

Indeed for a right column $u$ and bottom row $v$ the matrix factors as

$$
 \begin{pmatrix}I&0\\v A^{-1}&1\end{pmatrix}
 \operatorname{diag}(I,b+v A^{-1}u)
 \begin{pmatrix}A&u\\0&1\end{pmatrix}.
$$

Thus $M_b(x)$ lies in the orbit of $T_b$ at every input except the all-ones input, where it lies in the orbit of $T_{1-b}$.

For $k<n$ every coordinate of $(1,M_b(x))^{\otimes k}$ is a sum of monomials each missing a variable. Its sum over the binary cube vanishes by pairing the two choices of a missing variable. Consequently the exceptional vector lies in the span of the others. This places one orbit vector from the opposite orbit in $W_k(T_b)$. The space is invariant under the shear action on the tensor power, so it contains the entire opposite span. Applying the argument for both $b$ gives equality. At degree $n$ the determinant vanishes on one orbit and takes value one on the other. $\square$

The obstruction concerns the full span construction and polynomial identities on the raw orbit coordinates. The example itself is easy to distinguish by a rank test. It does not preclude taking an intrinsically selected high-degree invariant, using different subspace coordinates, or finding a general graph reduction.
