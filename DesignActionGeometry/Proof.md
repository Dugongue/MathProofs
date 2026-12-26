# Restriction diagrams of automorphism groups in symplectic parameters

We construct nested strongly regular graphs and symmetric designs in which **every prescribed restriction homomorphism** in a diagram of finite groups is the actual restriction of the full automorphism groups. This includes maps that are neither injective nor surjective. The construction extends to countable unions, where no predicates for stages or coordinates are needed.

For earlier perspectives see [induced subgraphs representing subgroups](https://www.sciencedirect.com/science/article/pii/S0012365X98004087), [Doyen and Kantor on invariant subsystems](https://alco.centre-mersenne.org/articles/10.5802/alco.240/) and [Abiad and Haemers on switching symplectic graphs](https://arxiv.org/abs/1412.2945). The proof uses three disjoint families of switches. An issue in the countable case is to exclude symmetries that move entire finite stages elsewhere. We recover linearity intrinsically from relations between rows, before recovering any stages.

## 1. The diagram theorem

Let $I$ be finite or countable. Give each $i\in I$ a finite group $G_i$. For every nonempty finite $F\subseteq I$ prescribe an arbitrary subgroup
$$
H_F\le \prod_{i\in F}G_i.
$$
For any $S\subseteq I$ put
$$
A(S)=\left\{g\in\prod_{i\in S}G_i\ \middle|\ 
g|_F\in H_F\ \text{for every nonempty finite }F\subseteq S\right\}.
$$
This is a compact group in the product topology. It has natural restriction maps. No consistency assumptions on the $H_F$ are needed.

**Theorem 1.** There are graphs $X_S$, for all $S\subseteq I$ at once, with these properties.

* For finite $S$ the graph is strongly regular with parameters
$$
(4^{D_S}-1,4^{D_S}/2,4^{D_S}/4,4^{D_S}/4),
\qquad D_S=D_0+\sum_{i\in S} d_i
$$
for positive integers $D_0,d_i$. Its adjacency matrix is a symmetric design incidence matrix.
* Each $X_T$ contains $X_S$ as an induced subgraph whenever $S\subseteq T$. Intersections correspond to intersections of index sets. For infinite $S$, $X_S$ is the countable union of its finite-index stages.
* The full automorphism group of $X_S$ is topologically isomorphic to $A(S)$, using pointwise convergence on vertices. Every $X_S$ inside $X_T$ is invariant under every automorphism of $X_T$. Under the indicated isomorphisms restriction is the stated coordinate map.
* The assertions about automorphisms and restrictions hold also for independent permutations of rows and columns of the adjacency matrices. Every such symmetry acts by the very same permutation on both sides.

In particular one may prescribe groups $H_F$ directly as subgroups of the coordinate products, with just the condition that projections to smaller sets land in their prescribed subgroups. Then $A(F)=H_F$ for every nonempty finite $F$. At infinite sets the group consists of all compatible choices. This last rule is forced for any such union of invariant finite stages, because compatible permutations and their inverses glue and each pair of vertices belongs to a finite stage.

**Corollary 2.** Let $P$ be a finite or countable poset with finite principal downsets. Assign a finite group $G_p$ to each element and homomorphisms $\phi_{qp}:G_q\to G_p$ for $p\le q$ satisfying identities and composition. There is a diagram of induced inclusions of finite strongly regular graphs and of their design incidence matrices realizing these groups and maps by restriction of full automorphism groups.

Indeed impose the constraint $g_p=\phi_{qp}(g_q)$ at each comparable pair and leave all other constraints unrestricted. On $\downarrow q$ the group is precisely $G_q$ by evaluation at $q$. Inclusions of these downsets give the assertion.

In particular every metrizable profinite group occurs as the full automorphism group of a countable union as in Theorem 1, with its finite quotient maps realized by restriction to an increasing exhaustion. To see this choose a decreasing countable neighborhood base at the identity of open normal subgroups and take the associated finite quotients. The natural map to their inverse limit is a continuous injection, surjective by compactness of nested compatible cosets. Apply the construction to the quotient chain including its union.

## 2. Coordinates and switches

Enumerate $I$ by positive integers up to its size. There is a fixed base of $r_0$ marker bits in one half of a binary vector space. At index $i$ add $r_i$ marker bits and a space $U_i$ with basis
$$
u_{i,g},\ v_{i,g}\qquad(g\in G_i).
$$
At $S$ use the base and the direct sum of just the contributions indexed by $S$. Thus vectors have finite support. Add a primed copy of this half to obtain $W_S$. In a half write coordinates as $(a,b,c)$ where $b,c$ each contain four base marker bits and $a$ contains everything else. Write $B$ for the nondegenerate alternating form pairing the two halves by the ordinary dot product in both orders. In particular $D_0=r_0$ and $d_i=r_i+2|G_i|$.

The vertices of $X_S$ are the nonzero vectors of $W_S$. Use three projections on the coordinates
$$
P_1=(a',b',c'),\qquad P_2=(a',b,c),\qquad P_3=(a,b',c).
$$
Each projection kernel is its own orthogonal complement. A projected label has the form $(t,w)$ where $t$ records all projected marker bits and $w\in\bigoplus_{i\in S} U_i$. Choose four base marker bits in each of $a',b',c$. Call the four bits low if their weight is one or two and high if three or four. Use only markers satisfying the following conditions.
$$
\begin{array}{c|cc}
P_1 & a'\text{ low} & b'\text{ low}\\
P_2 & a'\text{ high} & c\text{ low}\\
P_3 & b'\text{ high} & c\text{ high}
\end{array}
$$
Their inverse images are disjoint. Both high and low sets affinely span their four bits, so the allowed base markers in each projection span the base marker space. Also a vector in the kernel of **any** projection meets none of the three conditions, since each pair of conditions uses a common four-bit group and neither accepts zero.

On the labels of each projection we will specify a simple graph $M_j$ supported on allowed markers. With arithmetic over the binary field put
$$
A(x,y)=B(x,y)+\sum_{j=1}^3 M_j(P_jx,P_jy).
\tag{1}
$$
The zero row and column are zero. At finite $S$ the sign matrix $((-1)^{A(x,y)})$ on all of $W_S$ is Hadamard. For just one projection, rows of equal label get identical sign changes. For distinct labels the original row products sum to zero on each column fibre since the row difference gives a nontrivial character on the projection kernel. Hence these sums still vanish after the changes. For all three switches together, expand the row Gram matrix of the original plus the three individual changes. Mixed terms between changes vanish by disjoint column supports. This proves the assertion. Deleting the zero index from the binary matrix gives the parameters claimed, since every remaining row has half of $|W_S|$ entries equal to one and distinct rows differ on half of $W_S$.

## 3. The graphs on labels

At the base, use a separate class consisting of the single label $(t,0)$ for each $t$ in a basis of allowed base markers in each projection. At stage $i$ introduce the following additional classes in each projection.

* For each new marker bit take a singleton $(t,0)$ where $t$ is one fixed allowed base marker plus that bit.
* Give each of the next two classes a separate marker. Their respective words are $\{u_{i,g}:g\in G_i\}$ and $\{v_{i,g}:g\in G_i\}$.
* For each $h\in G_i$ take a class with words $\{u_{i,g}+v_{i,gh}:g\in G_i\}$.
* For every nonempty $F$ with $\max F=i$ take a class with words
$$
\left\{\sum_{j\in F}u_{j,g_j}:(g_j)_{j\in F}\in H_F\right\}.
$$

In each projection every class has a separate marker. Markers introduced at stage $i$ use an allowed base part and a nonzero vector of the stage $i$ marker bits, with all other stages zero.

Number the classes across the three projections by distinct consecutive integers $h\ge1$ in order of introduction. For every center label $(t,w)$ in class $h$ put $h+1$ triangles through it. For each triangle choose two fresh markers $t',t''$ of the same stage, and use $(t',w),(t'',w)$ for the other vertices. Use these same marker pairs for all centers within the class and keep them disjoint across classes and triangles in that projection. Put no further edges in the graphs on labels. Thus each center has degree $2h+2$, and other active labels have degree two. Every label has finite degree. Distinct active labels have distinct open neighborhoods. Each noncentral vertex has a unique partner in its triangle and the centers have disjoint nonempty neighborhoods.

All choices can be made successively. At the base the number of needed markers is quadratic in $r_0$ while a fixed positive fraction of the $2^{r_0}$ markers is available in each projection. At a later stage the number of new classes is $3r_i$ plus a constant depending only on $i$ and the given groups. With earlier numbers fixed, at most quadratically many markers in $r_i$ are required, and even a single fixed allowed base part gives $2^{r_i}-1$ candidates. Choose $r_i$ large enough, including at the base, that every degree introduced at that stage is below $2^{-20}2^{r_i}$.

Restrict the label graphs to the coordinates of $S$. A class for $F$ and its triangles remain exactly when $F\subseteq S$, since the word uses a basis vector at every index of $F$ and all three vertices of any triangle use the same word. For the other classes at stage $i$ the condition is just $i\in S$. Base classes remain always. Thus (1) is consistent under restriction and the vertex sets intersect as claimed. At every finite $S$ each row and column differs from $B$ in at most $2^{-20}|W_S|$ entries. Indeed an active label of degree $d$ contributes $d$ fibres, each of size $2^{D_S}$.

## 4. Recovering linearity without naming the stages

Fix $S$ and write $W=W_S$. Suppose permutations $\pi,\sigma$ acting independently on rows and columns preserve (1) after deletion of zero. Extend both to fix zero. We will show they are linear and
$$
B(\pi x,\sigma y)=B(x,y).
\tag{2}
$$

For finite $S$, (2) fails for each fixed $x$ on fewer than $2^{-18}|W|$ choices of $y$, by the row bounds on both sides. Adding the three tests at $x,x',x+x'$ shows the linear functional on $\sigma y$ given by $\pi x+\pi x'+\pi(x+x')$ vanishes on more than half the space. Thus $\pi$ is additive. The same proof on columns gives additivity of $\sigma$, and then the row bound implies (2) everywhere.

For infinite $S$ take the increasing exhaustion of $W$ by the finite spaces for initial segments of $S$. Call a subset negligible if its fractions in these spaces tend to zero. Finite unions of negligible sets are negligible. Fibres of any infinite-rank linear map on $W$ are negligible, since the ranks of the restrictions tend to infinity. A nonzero linear functional vanishes on exactly half of every sufficiently late space.

Call $x$ inactive if it has no change from $B$ in its row, which also means none in its column. Almost all vectors in the sense of this exhaustion are inactive. Indeed each word in an active label uses at most one basis vector of kind $v_{i,g}$ across all stages. The number of such available basis vectors tends to infinity in each of the three projections, so the fraction using at most one tends to zero. For any fixed $z$ the vectors $x$ with $x+z$ active likewise form a negligible set, by eventual translation invariance of the exhaustion.

For each $z$ choose $x,x+z$ both inactive and put
$$
Tz=\pi x+\pi(x+z).
$$
To check independence of choice, the sum of the original two rows is $B(z,-)$. Thus two choices give equal sums of the corresponding two image rows as functions of the **image column**, by surjectivity of $\sigma$. Each image row differs from $B$ on a negligible set because its own projected degree is finite and each projection has infinite rank. Hence their linear parts agree everywhere. By nondegeneracy this determines $Tz$. Choosing $x,x+z,x+z+w$ inactive proves additivity by cancellation. Also $Tz=\pi z$ for inactive $z$, using zero and $z$.

We next prove that each $P_j T$ has infinite rank. Otherwise $V=\ker(P_j T)$ has finite codimension. Inactive elements of $V$ span $V$, since $V$ has positive limiting fraction in the exhaustion and every proper linear subspace of $V$ misses at least half of $V$ in all sufficiently late spaces. For any $y$ with $\sigma y\in\ker P_j$ and any inactive $x\in V$,
$$
B(x,y)=A(x,y)=A(Tx,\sigma y)=0.
$$
Indeed both image vectors belong to the totally isotropic kernel of $P_j$, where all switches vanish. Thus every such $y$ lies in $V^\perp$, which is finite since $B$ embeds it into the dual of the finite space $W/V$. This contradicts surjectivity of $\sigma$ onto the infinite kernel. The rank assertion follows.

Now fix **any** $y$. For inactive $x$ one has $B(x,y)=A(Tx,\sigma y)$. The latter differs from $B(Tx,\sigma y)$ only on a negligible set of $x$, by the finite degree at $\sigma y$ and the infinite ranks just proved. The two linear forms in $x$ thus coincide everywhere. We have proved
$$
B(x,y)=B(Tx,\sigma y)\qquad(x,y\in W).
\tag{3}
$$
Writing $z=\sigma y$, this says $B(x,\sigma^{-1}z)=B(Tx,z)$ for every $x,z$. By nondegeneracy $\sigma^{-1}$ is additive, so $\sigma$ is linear. Interchanging rows and columns proves the same for $\pi$. As $\pi$ and $T$ agree on the spanning set of inactive vectors, they coincide. This proves (2). No preservation of the exhaustion by a permutation was used.

## 5. Recovering all restrictions

Equation (2) implies that $\pi,\sigma$ preserve the sum of the masks separately from $B$. In the binary matrix of this sum, consider the equivalence classes of identical nonzero rows, and likewise the classes of identical nonzero columns. Each is exactly one fibre of one active label. Indeed different labels in one projection have different neighborhoods, and distinct projections have disjoint active supports. In the incidence relation between these row classes and column classes each center class from step $h$ has degree $2h+2$, whereas every other vertex has degree two. These are ordinary finite degrees even when $S$ is infinite.

Thus $\pi$ and $\sigma$ each preserve the set of fibres for every numbered class. In particular they preserve individually the fibres of the singleton basis classes, so by differences they preserve each kernel $\ker P_j$. On each projection quotient the induced linear maps fix the marker space pointwise by the base and stage singleton classes. The unit-word classes force separate permutations of the two kinds of basis vectors for each $i$. In a given quotient let $\alpha,\beta$ be these permutations of $G_i$. The classes for $u_{i,g}+v_{i,gh}$ give
$$
\beta(gh)=\alpha(g)h
$$
for all $g,h\in G_i$. Hence both actions are left multiplication by one $a_i\in G_i$. The class for any nonempty finite $F\subseteq S$ says precisely that $(a_i)_{i\in F}$ preserves $H_F$ by left multiplication, equivalently that it belongs to $H_F$.

The row and column actions in each projection agree. If they differ on a unit word, the edge from the center carrying that word to its first triangle partner is sent to a nonedge, as the two words would differ. Since the three projections together see all coordinates, $\pi=\sigma$. Their actions on the primed and unprimed variables agree by (2), since corresponding basis vectors must pair to one. Thus every symmetry is the given coordinate action of an element of $A(S)$. Conversely these actions preserve the form and the triangles, hence (1).

The coordinate action visibly stabilizes every smaller stage and restricts by coordinate projection. It is faithful by the regular action on each group basis. It is continuous in the product topology since each vector has finite support, and the inverse is continuous by reading the images of the unit vectors indexed by group identities. This proves Theorem 1. $\square$
