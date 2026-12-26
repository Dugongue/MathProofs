# Weiss's question on covers of one finite graph

We reduce the full Borel hyperfiniteness question for amenable groups to affine covers of a single finite graph of degree four. The graph may be chosen in advance with arbitrarily large girth. All edge maps are short prescribed words in two homeomorphisms of a binary Cantor cube. The two homeomorphisms have orders two and four. Their product in one order is just a shift of layers.

The constructed actions are minimal, uniquely ergodic and free both on a comeagre set and almost everywhere for the unique invariant probability. Yet on a closed null nowhere dense slice we can recover the universal Borel action of **any given countable amenable group**, preserving all stabilizers. Thus generic and measure-theoretic conclusions alone do not settle this restricted question.

## 1. Statements

A Borel equivalence relation is hyperfinite if it is the union of an increasing sequence of Borel equivalence relations with finite classes. [Weiss's question, as surveyed by Marks](https://math.berkeley.edu/~marks/papers/measurable_graph_comb.pdf), asks if this holds for the orbit relation of every Borel action of every countable amenable group on a standard Borel space. We give a reduction and do not decide the general question.

Let $X=2^{\mathbb Z\times\mathbb N}$ with its product topology. An affine map here means a permutation of the coordinates followed by addition of a fixed binary array modulo two. Write $T$ for the shift $(Tx)_n=x_{n-1}$ of the layers $x_n\in 2^{\mathbb N}$.

**Theorem 1.** For every countable amenable group $G$ there are affine homeomorphisms $U,V$ of $X$ of orders two and four respectively, with $UV=T$, having the following properties.

1. $H=\langle U,V\rangle$ is amenable. The coordinate permutations act transitively. The action on $X$ is expansive, every orbit is dense and fair product measure is the unique invariant probability. The free part is comeagre and conull.
2. For each finite coordinate set $C$ and any left Følner sequence $F_j$ in $H$, the number of possible lists $((hx)|_C)_{h\in F_j}$ as $x$ varies is $\exp(o(|F_j|))$. In particular the topological entropy is zero.
3. There is a subgroup embedding $\iota:G\to H$ into the kernel of **every** homomorphism to a finite group. There is a topological embedding
$$
e:(2^{\mathbb N})^G\longrightarrow X
$$
of the full left shift, satisfying $e(gx)=\iota(g)e(x)$. If $he(x)=e(y)$ then $h=\iota(g)$ for some $g\in G$ and $y=gx$. The image is closed, null and nowhere dense.
4. Every finite-index subgroup of $H$ still acts minimally and uniquely ergodically.

Here a left Følner sequence consists of finite nonempty sets with $|hF_j\triangle F_j|/|F_j|\to0$ for each $h$. The embedding assertion includes nonfree actions. For a Borel action on a standard Borel space $Y$ take a Borel injection $j:Y\to2^{\mathbb N}$ using a countable separating family. Then $y\mapsto(j(g^{-1}y))_{g\in G}$ embeds that action equivariantly in the full shift.

**Theorem 2.** For every positive integer $R$ one can fix a finite connected simple bipartite 4-regular graph $D$ of girth greater than $R$ and number the incident edges at each vertex by $0,1,2,3$ so that Weiss's question is equivalent to the following restricted assertion.

Take $U,V$ as in parts 1, 2 and 4 of Theorem 1, with the specified orders and product. On $D\times X$, meaning the vertex set of $D$ times $X$, lift each edge with labels $i,j$ at its two ends by the matching
$$
(p,x)\ \longleftrightarrow\ (q,V^{-j}UV^i x).
\tag{1}
$$
Then the connectedness relation of the resulting Borel graph is hyperfinite.

The lifted graphs have dense components and a unique probability measure invariant under all the edge matchings. For testing the assertion it even suffices to test the restrictions to invariant null meagre $F_\sigma$ subsets. This last test is quantified over the indicated family of covers.

For perspective see [Olshanskii and Osin on embedding in finitely generated groups](https://arxiv.org/abs/1202.6437), [Grebík, Marks, Rozhoň and Shinko on Borel dimension growth](https://arxiv.org/abs/2608.22565) and [Smythe on Cohen generics](https://arxiv.org/abs/2611.30679). Embedding the abstract group in a finitely generated amenable group by itself gives neither the prescribed two finite orders nor control of a compact action after passage to a graph cover. Our construction uses sparse supports to isolate triple commutators and then uses one further commutator to keep the entire coded action in every finite-index subgroup.

## 2. A supply of local actions

Use $[a,b]=aba^{-1}b^{-1}$ and denote the iterated derived groups by $A^{(i)}$, starting at $A^{(0)}=A$. We use the standard closure of amenability under subgroups, quotients, extensions and increasing unions, hence under restricted direct sums. Unrestricted products of amenable groups need not be used as amenable groups.

### Embedding deep in a derived series

For any countable amenable group $B$ one can embed $B$ into the commutator subgroup of a countable amenable group. In the group of functions $\mathbb Z\to B$ constant on each of the two tails, take the shift action and form its semidirect product with $\mathbb Z$. The function group maps by its two tail values to $B^2$ with kernel a restricted direct sum, proving the assertion about amenability. For $b\in B$ the function equal to $b$ on nonnegative integers and the identity elsewhere, commuted with the right shift, gives $b$ supported at zero.

Iterate four times starting with $G\times\mathbb Z$. Thus some countable amenable $K$ contains a copy of $G\times\mathbb Z$ inside $K^{(4)}$. In $(K\times K)\rtimes\langle\tau\rangle$, with $\tau$ interchanging the factors, let $A$ be generated by the involutions
$$
(a,a^{-1})\tau,\qquad a\in K.
$$

It contains $d(a)=(a,a^{-1})$ since it contains $\tau$, and
$$
d(a)d(b)d(a^{-1}b^{-1})=([a,b],1).
$$
Thus $A$ contains $K'\times\{1\}$ and $A^{(3)}$ contains a copy of $G\times\mathbb Z$. Identify $G$ with this subgroup's first factor and choose $z$ of infinite order in its second. In particular $G$ has infinite index in $A$.

### A binary cube

Put $W=2^A$ and
$$
J=\mathbb F_2^{(A)}\rtimes A ,
$$
acting by finite bit changes and the left regular action on coordinates. This countable amenable group is generated by involutions. Write $L=[[J,J],J]$. The subgroup $L'$ contains $G$ and $z$ since $J''\le L$ and $A^{(3)}\le J^{(3)}\le L'$. Also $L'$ contains a dense subgroup of the translation group of $W$.

Indeed let $\delta_a$ denote the translation changing just coordinate $a$. Then
$$
[[\delta_a,z],z]=\delta_a+\delta_{z^2 a}\in L.
$$
Commuting once more with $z^2\in L$ gives $\delta_a+\delta_{z^4 a}\in L'$. By summing, we may replace $4$ by any positive multiple of $4$. On a prescribed finite set of coordinates these translations can therefore change each bit independently.

## 3. Two periodic transformations

Identify $X=W^{\mathbb Z}$ by a numbering of $A$. On the layers put $b(n)=1-n$ and $t(n)=n+1$. In the semidirect product of $J^{\mathbb Z}$ by the infinite dihedral group of these permutations, the action of $(h,b)$ on $x$ is $(h_n x_{b^{-1}n})_n$. This is a faithful affine action.

Take a sequence $s_i$, $i\ge1$, of nonidentity generating involutions of $J$ in which each occurs infinitely often. Set $p_i=10^i$. For positive $n$ let $a_n=s_i$ at $n=p_i$, and $a_n=1$ otherwise. Define
$$
h_1=1,\qquad h_{n+1}=a_n^{-1}h_n,\qquad h_{1-n}=h_n^{-1}\quad(n\ge1).
$$
Put $U=(h,b)$, $T=(1,t)$ and $V=UT$. Then $U^2=1$, $UV=T$ and $V$ acts on indices by negation. The element $f=V^2$ acts within layers by
$$
f_n=h_n h_{-n}=a_n,\qquad
f_{-n}=h_{n+1}^{-1}h_n\quad(n\ge1),\qquad f_0=1 .
$$
The negative entries are conjugates of the corresponding positive entries. Thus $f$ is an involution with support $S=\{\pm p_i:i\ge1\}$ and the orders of $U,V$ are precisely two and four.

### Amenability

The subgroup $N$ generated by the shifts $T^j f T^{-j}$ is normal in $H=\langle T,V\rangle$. Indeed $V$ commutes with $f$, and $VT^{-1}=U$ gives $VT^{-1}V^{-1}=Tf^{-1}$. Hence conjugation by $V$ maps $N$ into $N$, giving equality by finite order. Modulo $N$ the two generators $U,V$ are involutions, so the quotient is amenable.

Two distinct translates of $S$ have finite intersection. In a nonzero difference of two signed powers of ten the largest power is bounded by twice the absolute difference. Thus pairwise commutators of the shifted generators are finitely supported. Modulo the normal subgroup $N\cap J^{(\mathbb Z)}$ the group $N$ is abelian. This proves amenability of $N$ and $H$.

### Localizing the group

At index zero the element $f^{[i]}=T^{-p_i} f T^{p_i}$ acts by $s_i$. For distinct $i,j$,
$$
(S-p_i)\cap(S-p_j)=\{0,-p_i-p_j\}.
$$
Indeed if $n+p_i$ and $n+p_j$ are signed powers, subtract to obtain a representation of $p_i-p_j$. Comparison of coefficients of powers of ten forces either the given positive pair or the reversed negative pair. This comparison is valid since in a relation with coefficients of magnitude at most four the highest nonzero term dominates the rest. Three distinct translates of the indicated form therefore meet only at zero. It follows that
$$
[[f^{[i]},f^{[j]}],f^{[k]}]
$$
for distinct indices acts solely at zero, by $[[s_i,s_j],s_k]$.

The group generated by the $f^{[i]}$ acts at zero by all of $J$. Thus the subgroup of $J$ available at zero alone is normal in $J$ and contains all triple commutators of the generators, allowing repetitions by the choice of sequence. It contains $L$, since in the quotient all commutators of the generators are central, making the quotient nilpotent of class at most two. Translating gives all individual copies of $L$.

Every homomorphism from $H$ to a finite group kills each individual copy of $L'$. Indeed some $T^m$ with $m>0$ has trivial image. Two elements of the same local copy of $L$ therefore have commuting images, since translating just one of them by $m$ makes their supports disjoint. In particular the copy of $G$ at zero gives the claimed $\iota$. The kernel of every such homomorphism contains a dense subgroup of the binary translations on $X$, by Section 2. Every finite-index subgroup contains such a kernel by its coset action.

## 4. Dynamics and the closed slice

The dense translations prove minimality. They act transitively on every finite list of bits, forcing all cylinder probabilities of any invariant measure to equal those of fair product measure. That measure is preserved by all affine coordinate maps. The coordinate action is transitive since the shifts access every layer and the elements preserving the layers act on each by all of $J$. Two different configurations can thus be made to differ at a prescribed coordinate, proving expansiveness.

A nonidentity element moving layers moves infinitely many coordinates. If the layers are fixed but the coordinate permutation is nontrivial, it acts on at least one layer by a nonidentity regular translation of the infinite set $A$ and again moves infinitely many coordinates. In either case choose infinitely many disjoint pairs of coordinates related by the permutation. Each pair costs an independent fair bit for a configuration to be fixed. If only the binary translation part is nonzero, there are no fixed points. All nonidentity fixed sets are closed null sets, hence nowhere dense by full support. Countability proves the free part assertion.

Write $h^{-1}C$ using just the coordinate permutation. For any $m$ choose $m$ distinct translations in $H$, forming a set $P$. For a single coordinate $c$, each possible $h^{-1}c$ for $h\in F_j$ occurs at least $m$ times on $PF_j$, by multiplying on the left. Thus
$$
|\{h^{-1}c:h\in F_j\}|\le |PF_j|/m .
$$
Since $|PF_j|/|F_j|\to1$ and $m$ is arbitrary, the union of the $h^{-1}C$ has size $o(|F_j|)$. The list in Theorem 1 depends on just these bits. Every finite open cover is refined by a finite coordinate partition by compactness, proving the entropy assertion.

### Coding a full shift into one layer

We first embed $(2^{\mathbb N})^G$ into $W$ so that the only elements of $J$ taking any encoded point to another are the given elements of $G$. Use distinct cosets $Gd$ for data and markers, as follows.

For each bit position $i$ allocate infinitely many fresh cosets $Gd$, putting the bit $x(g)_i$ at $gd$. For every $a\in A\setminus G$, infinitely often take two fresh cosets $Gd,Ga d$ and put constant zero on the first and constant one on the second. Interleave these countably many requests and fill unused cosets with zero. At a finite step for a pair, $d$ must avoid the previously used cosets and their left translates by $a^{-1}$. Each has zero mass under a left invariant mean on $A$, since $G$ has infinite index. The two new cosets are distinct since $a\notin G$.

This is a continuous equivariant injection. Translating the coordinates by $a\notin G$ forces infinitely many disagreements with every codeword, by the marker pairs. Two different codewords also disagree infinitely often by repetition. Thus even allowing finite bit changes gives precisely the asserted transporters. The coded compact set is null and nowhere dense because infinitely many bits are fixed at marker positions.

Use this code at layer zero and put fixed backgrounds at all other layers. Choose these backgrounds in distinct free $J$-orbits of $W$. Such choices exist by the same disjoint-pairs argument as above, since each orbit is countable and the measure is nonatomic. Any element carrying one coded array to another must fix the layers, since every nonidentity permutation of layers in the infinite dihedral group moves some nonzero layer to a different nonzero layer. Then it acts trivially at every nonzero layer by freeness there. At zero precisely the given copies of $G$ are possible, and each occurs by localization. This finishes Theorem 1. $\square$

## 5. A fixed graph of large girth

Use the free product of cyclic groups of orders two and four with generators $\alpha,\beta$. Take a finite quotient $Q$ in which no nonempty reduced word of syllable length at most $2R+8$ vanishes. To construct one, take the finite ball of that radius for the syllable metric. On it use the partial permutations given by left multiplication by each generator. For each factor separately complete the incomplete orbits to regular cycles with fresh points, fixing any points added for the other factor. The resulting finite permutation representation moves the identity under every word in question, as all intermediate suffixes stay in the ball. Include also the factor recording the parity of the number of $\alpha$ syllables, by taking the joint image. Continue to write $\alpha,\beta$ for the images.

Take as vertices the orbits of left multiplication by $\beta$ on $Q$. For each pair $\{q,\alpha q\}$ use one edge between their vertices. Parity gives a bipartition. A nonbacktracking cycle of length $s$ would give a relation alternating $s$ occurrences of $\alpha$ with $s$ nonidentity powers of $\beta$, since leaving a vertex along a different edge changes the representative. The relation holds because left multiplication acts freely on $Q$. This excludes parallel edges and gives girth greater than $R$. The result is connected and 4-regular. Choose representatives $c_p$ for the vertices, including the identity at a distinguished vertex $p_0$. The incidence at $\beta^i c_p$ has label $i$.

Take the diagonal action on $Q\times X$ generated by
$$
(\alpha,U),\qquad (\beta,V).
$$
The acting group is amenable as a subgroup of $Q\times H$. Identify $D\times X$ with the transversal consisting of the points $(c_p,x)$ for the finite orbits of $(\beta,V)$. The restriction of the full orbit relation to this transversal is exactly connectedness for (1). Indeed using the first generator between two such finite orbits, then returning to representatives, gives precisely (1), and these steps generate every path on the quotient. Thus an affirmative answer to Weiss's question implies hyperfiniteness of the lifted graph. Restricting any increasing finite exhaustion to a Borel subset preserves such an exhaustion.

Conversely take the pair of Theorem 1 for a given $G$. The subgroup
$$
H_0=\{h\in H:(1,h)\in\langle(\alpha,U),(\beta,V)\rangle\}
$$
is normal of finite index in $H$, by projecting the kernel of the map to $Q$ onto $H$. In particular it contains $\iota(G)$. Hence at $p_0$ the points $(p_0,e(x))$ and $(p_0,e(y))$ belong to the same component exactly when $x,y$ are in the same $G$-orbit. Every Borel action of $G$ embeds in this shift as noted after Theorem 1. Pulling back a hyperfinite exhaustion along the resulting injection proves hyperfiniteness of that action.

For any admissible pair in the test, paths from a vertex back to itself include all the transformations in $H_0$ by the transversal description. Thus components are dense, since the base is connected and this subgroup acts minimally. Invariance under every edge matching gives equal masses at all vertices and forces the normalized conditional probabilities to be invariant under $H_0$. Thus the unique invariant probability is uniform on vertices times fair product measure.

The saturation of the compact coded slice at $p_0$ is a countable union of its images by finite paths. Each image is compact, null and nowhere dense. The same pullback therefore works from this invariant $F_\sigma$ set alone. This proves Theorem 2. $\square$

## 6. A form with no named generators

There is a further reduction using compact curves. It suffices for Weiss's question to ask about the orbit relation of the **entire homeomorphism group** on each of the following spaces.

* The space is a connected compact metrizable curve of dimension one with no nonconstant paths. Every nonconstant continuous self-map is a homeomorphism.
* Its homeomorphism group is countable amenable, generated by elements of orders two and four.
* The curve is a fibre of one Gram entry in the fixed periodic matrix on the square lattice of *One periodic matrix for every countable diagram, with strictly composable column maps*. Every nonconstant self-map can be implemented by reindexing columns, with composition respected literally.

For the Gram terminology assign unit vectors in dimension three to the columns, minimizing the supremum of the norms of the row combinations. Take Gram matrices of minimizers in the product topology, then fix the indicated entry. The matrix has nonnegative rational entries, at most two nonzeros per row and at most seven per unit column. The minimum is $1/3$.

To prove sufficiency we must retain the actual action in Theorem 1 when realizing its group by homeomorphisms. Add to $X$ a separate compact zero-dimensional metrizable summand $M$ on which the actions of $H$ are all the continuous homomorphisms of a structure with countably many closed relations. Use the one-object countable construction in Section 3 of *All nonconstant maps between compact curves at consecutive Gram ranks*. In that construction there is a point $y$ with all $hy$ distinct and isolated. Indeed the discrete points before compactification include the pairs $(h,n)$ acted on by left multiplication, and all their singletons are clopen. Use $y=(1,1)$.

Mark both summands by unary relations and retain all the relations on $M$. For each $x$ in a fixed countable dense subset of $X$ add the closed binary relation
$$
\overline{\{(hy,hx):h\in H\}}.
$$
Any continuous homomorphism on this disjoint sum acts on $M$ by some $h$. Isolation of $hy$ forces the same action on every chosen $x$ and hence throughout $X$. Conversely all the diagonal actions preserve these relations. By Theorem 1 of the same curve paper the structure embeds naturally into a pathless curve whose nonconstant continuous self-maps are exactly the given homomorphisms, acting on the embedded structure as prescribed. All are homeomorphisms by the group law. The periodic matrix theorem cited above realizes this countable action by reindexings on a single fibre. Thus hyperfiniteness of this full homeomorphism orbit relation pulls back to the original action. The other implication follows immediately from countability and amenability. $\square$
