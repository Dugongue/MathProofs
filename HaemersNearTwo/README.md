# Undecidable Haemers attainment arbitrarily close to two

**Theorem 1.** Fix an integer $m\ge3$. There is an effective family of finite simple graphs $G$ with
$$
\mathcal H_f(G;k)=\xi_f(\overline G)=2+\frac1m
$$
simultaneously for every field $k$ of characteristic different from two. Deciding if these values are attained is undecidable. In the affirmative case there is a common attaining block length for all the fields and the complex projective rank. In the negative case none of the values is attained. The minimum fitting rank at block length $l$ differs from $(2+1/m)l$ by a bounded amount.

The endpoint two itself forces attainment, by the odd cycle argument of [Undirected graphs with fractional Haemers bound three and undecidable attainment](../HaemersThreeAttainment/README.md). Thus there is no interval immediately above two on which all such infima are attained.

We prove a general transfer from ratio three. The essential ingredient is a rigidity statement for optimal representations of the odd Kneser graph. The proof applies to arbitrary idempotents, including in positive characteristic.

## 1. Representation conventions

For a graph $H$, a representation of type $(n,l)$ assigns each vertex a rank-$l$ idempotent acting on $k^n$, with both products zero on edges. Its least possible $n$ is the minimum fitting rank of $\overline H$ at block length $l$. Indeed factoring a fitting matrix with diagonal blocks $I_l$ and zero blocks on edges of $H$ gives idempotents by multiplying each column block by its corresponding row block. Conversely factor each idempotent through its image to produce a fitting matrix. The infimum of $n/l$ is $\mathcal H_f(\overline H;k)$. Requiring orthogonal projections on complex space gives projective rank $\xi_f(H)$.

Write $e=n-2l$, nonnegative in the presence of an edge. Along any walk of length two the endpoint images intersect in dimension at least $l-e$, since both lie in the middle kernel of dimension $l+e$. Along a walk of length $2a$ the intersection has dimension at least $l-ae$, by iterating the dimension inequality. For endpoints $P,Q$ of a walk of length $2a+1$,
$$
\operatorname{rank}(PQ)\le ae.
$$
Indeed all but at most $ae$ dimensions of the image of $Q$ lie in the image of the first neighbor of $P$ along the walk. The same bounds hold for transposed representations. An odd cycle of length $2m+1$ forces $l\le me$ by taking $P=Q$.

## 2. Rigidity of the Kneser graph

Put $N=2m+1$. Use the graph $K$ of all $m$-subsets of $[N]$ with disjointness as adjacency. It has a closed walk of length $2m+1$ by taking cyclic intervals of length $m$ with starting point advanced by $m$ at each step. Coordinate projections give a representation of type $(N,m)$.

**Lemma.** Every representation of $K$ with ratio $N/m$ has $l=md$, $n=Nd$ for an integer $d$. It is given by a common direct decomposition into $N$ spaces of dimension $d$, with each vertex the coordinate projection onto its own subset. For orthogonal representations the decomposition is orthogonal.

**Proof.** The divisibilities follow from coprimality. Then $e=d$. If two sets $S,T$ meet in $j$ labels, there is a walk of length $2(m-j)$ by changing one label at a time. Two sets differing in one label have a common neighbor given by the complement of their union. There is also a walk of length $2j+1$ by changing all common labels to labels outside the union and then using a disjointness edge.

For the projections $P_S,P_T$ the image intersection has dimension at least $jd$ while $P_SP_T$ has rank at most $jd$. Its image contains the intersection, so it equals that intersection. Thus $P_S$ preserves the image of $P_T$. The transposed argument shows it preserves the kernel of $P_T$ too. The two projections commute.

All projections can therefore be simultaneously diagonalized, by successive splitting into images and kernels. Write $W$ for the zero-one matrix of diagonal entries with rows indexed by sets and columns by basis positions. Let $B$ be the usual set-label incidence matrix. The integer intersection dimensions just proved give
$$
WW^{\mathsf T}=dBB^{\mathsf T}
$$
as an equality of integer matrices. Reading this equality over the reals, independently of the representation field, the column spaces of $W$ and $B$ coincide by the kernel identity for real Gram matrices.

Every column of $W$ therefore has the form $w(S)=\sum_{i\in S}c_i$ with real coefficients and values zero or one. Comparing sets differing by a single label shows all coefficient differences are $0,1,-1$. If both levels occur and each occurs at least twice, two sets obtained by exchanging two lower labels for two higher ones have values differing by two, impossible. Such sets exist since one can choose $m-2$ common labels outside those four. Thus the column is constant, a membership indicator, or the complement of a membership indicator. Constant one and complemented membership violate disjointness, since two disjoint $m$-sets can both avoid any given label.

Let $d_i$ be the multiplicity of each membership column. Then $\sum_{i\in S}d_i=md$ for every $m$-set, giving $d_i=d$ by single exchanges. This accounts for all $Nd$ columns and excludes the zero column. The joint eigenspaces give the required decomposition. $\square$


## 3. Encoding a graph in three of the coordinates

**Theorem 2.** From a finite simple graph $X$ construct a graph $H$ containing $K$. For every $d\ge1$, over any field,
$$
H\text{ has type }(Nd,md)
\quad\Longleftrightarrow\quad
X\text{ has type }(3d,d).
$$
The equivalence also holds with orthogonal projections. Moreover a representation of $X$ of type $(3d+c,d)$ for $c\ge0$ gives one of $H$ of type $(Nd+c,md)$, also preserving orthogonal realizations.

**Construction.** Reserve three labels $A$ and denote the remaining $2m-2$ labels by $B_0$. Start with $K$. For each vertex $v$ of $X$ add the following vertices.

* For every $Q\subset B_0$ of size $m-2$ add $W_{v,Q}$ adjacent to the Kneser vertex $B_0\setminus Q$. Join $W_{v,Q}$ by a path of length four to the Kneser vertex $Q\cup D_Q$, where $D_Q$ is any fixed pair of labels in $B_0\setminus Q$. Use fresh internal vertices on each path.
* For every $P\subset B_0$ of size $m-1$ add $U_{v,P}$ adjacent to all $W_{v,Q}$ with $P\cap Q=\varnothing$.

For each edge $vw$ of $X$ put edges between $U_{v,P}$ and $U_{w,B_0\setminus P}$ for every $P$ of size $m-1$. These are all the additional edges.

**Extraction at equality.** Apply the lemma to the Kneser vertices and identify each label set with its coordinate subspace. Fix $v$ and suppress it in the notation. The edge to $B_0\setminus Q$ forces $W_Q$ to be supported on $A\oplus Q$. The four-step walk forces its image to intersect $Q\oplus D_Q$ in at least $(m-2)d$ dimensions. This intersection lies in $Q$, so it equals $Q$. Applying the same reasoning to transposes, $W_Q$ is identity on $Q$ with no cross terms to or from $A$. Thus
$$
W_Q=I_Q\oplus L_Q
$$
on its support, for a rank-$2d$ idempotent $L_Q$ on $A$.

Now all $(m-2)$-subsets of $B_0\setminus P$ cover that complement, since $m\ge3$. The incidence conditions imply
$$
\operatorname{im}U_P
\subseteq P\oplus
\bigcap_{Q\subset B_0\setminus P,\ |Q|=m-2}\ker L_Q .
$$
The left side has dimension $md$, the first summand $(m-1)d$, and each kernel has dimension $d$. Equality is forced, all indicated kernels coincide, and the transposed argument gives the same assertion for the transposed kernels. In particular all these $L_Q$ coincide, since both their kernels and images agree. The two image descriptions for $U_P$ and its transpose uniquely specify $U_P$ as identity on $P$ plus $I_A-L_Q$ on $A$, zero elsewhere.

Two sets $P,P'$ differing by one label have a common disjoint $Q$, since the complement of their union in $B_0$ has size $m-2$. Single exchanges connect all $P$, so the rank-$d$ idempotent on $A$ is independent of $P$. Denote it by $p_v$. For each edge $vw$ the complementary paddings in the construction force $p_vp_w=p_wp_v=0$. This gives the representation of $X$.

**Extension.** Suppose $X$ has idempotents $p_v$ of rank $d$ on a space of dimension $3d+c$. In that space reserve a coordinate subspace $A$ of dimension $3d$ split into three $d$-spaces, and add the $2m-2$ further coordinate spaces of dimension $d$ for $B_0$. Represent the Kneser vertices on these $N$ labels, leaving the extra $c$ dimensions unused by them.

For each $v$ choose a rank-$2d$ idempotent $L_v$ in the original $3d+c$ space orthogonal in both products to $p_v$, by splitting its kernel. Put $U_{v,P}=I_P\oplus p_v$ and $W_{v,Q}=I_Q\oplus L_v$, extended by zero. These meet all the edge conditions apart from the four-step paths. For each path split $L_v$ into two mutually annihilating rank-$d$ projections and regard them and the two labels of $D_Q$ as four disjoint coordinate summands. Move from $W_{v,Q}$ to $Q\cup D_Q$ by replacing the first summand and then the second by the corresponding label, keeping $Q$ fixed. Each change replaces one $d$-space, so the two consecutive choices occupy $(m+1)d$ dimensions in a common decomposition. At least $md$ dimensions remain to insert a rank-$md$ projection annihilating both choices in both orders. This gives the four-step path. All choices can be orthogonal when the original representation is orthogonal. $\square$


## 4. Application

Take $X$ to be the complement of a graph from [the ratio-three construction](../HaemersThreeAttainment/README.md). Section 4 there gives representations of $X$ in dimensions $3d+O_X(1)$ at rank $d$, including orthogonal ones, by trimming bounded-error partitions. The construction permits all positive $d$ by restricting from a sequence with bounded gaps. Exact representations of type $(3d,d)$ either exist for a common $d$ over all fields of characteristic different from two and for complex projective rank, or never exist over any of them. The alternative is undecidable.

Take $G=\overline H$ in Theorem 2. The odd closed walk in $K$ gives the lower bound $N/m$, and extension gives the matching upper bound in the limit. For arbitrary $l$ choose $d=\lceil l/m\rceil$ and restrict each rank-$md$ image to an $l$-space, projecting onto it after the original idempotent. Both zero products persist. Thus the least ambient dimension is at most $N\lceil l/m\rceil+O_X(1)$. At exact ratio the divisibility $m\mid l$ is automatic and Theorem 2 applies in both directions. This proves Theorem 1. $\square$

More generally the positive attaining lengths of the new graph are exactly $m$ times those at ratio three for the original instance whenever both infima have the indicated values. The transfer does not require that the original graph came from a decision problem.
