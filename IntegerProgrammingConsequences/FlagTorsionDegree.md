# Nearly maximal cyclic torsion in every fixed homological degree

Let $e_k(n)$ be the largest order of a single torsion element of $H_k(K;\mathbb Z)$ over flag complexes on $n$ vertices.

**Theorem.** For every fixed $k\ge1$ and all sufficiently large $n$,

$$
n^{k+1}\exp(-C_k\sqrt{\log n})
\le \log e_k(n)=o(n^{k+1})
$$

for some constant $C_k$. The lower bound is attained in the following sense. There exists a $(k+1)$-dimensional flag complex on $n$ vertices homotopy equivalent to the mapping cone of a degree $2^m$ map from $S^k$ to itself with $m\ge n^{k+1}\exp(-C_k\sqrt{\log n})$, allowing an adjustment of $C_k$.

The upper bound follows from [the flag homology bound via triangle removal](FlagHomologyUpper.md). For the lower bound we construct flag complexes with two induced spheres. An inclusion of one sphere has degree one and the inclusion of the other has very large degree. The construction raises that degree to a large power each time the dimension increases.

## 1. The initial two circles

We first prove that for every $L\ge1$ there is a flag complex $K$ of dimension two with the following properties.

* $K\simeq S^1$ and it has at most $\sqrt L\exp(O(\sqrt{\log(2L)}))$ vertices.
* Two disjoint induced five-cycles $A,B$ have no edges between them. Their suitably oriented classes are $g,2^Lg$ in $H_1(K;\mathbb Z)$ for a generator $g$.

Use the presentation with generators $x_0,\ldots,x_L$ and relators $x_i x_i x_{i+1}^{-1}$ for $0\le i<L$. Its presentation complex is homotopy equivalent to a circle by eliminating the successive defining relations.

Apply the construction in [Nearly square-root vertex bounds for arbitrary presentation complexes](UniversalFlagCompression.md) with two extra initial pieces. Each is an isolated directed edge, one an additional occurrence of $x_0$ and the other of $x_L$. Give these pieces distinct types of their own, so each of their four endpoints has its own class. Include the two extra occurrences in the corresponding paths of equalities. This uses only constantly many additional types and networks. In the quotient presentation these are new generator copies tied by defining relations. The homotopy type is unchanged and the extra edges represent $x_0$ and $x_L$.

Recall the auxiliary vertices in Section 1 of that construction. For an extra edge $ab$ with endpoint classes $i,j$ there are vertices $u_i,u_j$ and an apex $z$ joined to both. Add a new vertex $z_{ab}$ adjacent only to $u_i,z,u_j$, using a different new vertex for each extra edge. This attaches the cone on a path, preserving homotopy type and dimension. The cycle

$$
a,\ b,\ u_j,\ z_{ab},\ u_i,\ a
$$

is induced. It maps to the extra generator when collapsing the auxiliary contractible subcomplex enlarged by the two cones on paths. The two cycles have no edges between them. Indeed initial edges in distinct pieces of these private types are never joined directly, the vertices $u_i$ meet old vertices only in their own classes, and the two new vertices have the stated separate neighborhoods. This proves the initial assertion.

## 2. Increasing the dimension

Suppose $K\simeq S^j$ is a flag complex of dimension $j+1$, with $j\ge1$. Suppose it contains two disjoint isomorphic induced $j$-spheres $A,B$ with no edges between them, whose classes are $g,Mg$ for a generator $g$ and $M>0$. For every odd $p\ge3$ we construct a flag complex homotopy equivalent to $S^{j+1}$ of dimension $j+2$ with two such spheres of dimension $j+1$ and degree ratio $M^p$. It uses at most $2|V(K)|+2p+4$ vertices.

Take two copies $K^+,K^-$ and identify the two distinguished spheres in reverse order, so that their union $U$ has common subcomplex $A\sqcup B$. Here $A$ is the input sphere of $K^+$ and the output of $K^-$, and $B$ has the reverse roles. The gluing is by simplicial isomorphisms. The union is flag since both copies are induced and there are no edges between their private vertices.

Take the cone $r*U$ as a contractible base.

Take independent new vertices $v_1,\ldots,v_p$. Join $v_i$ precisely to the vertices of $K^+$ for odd $i$, and to those of $K^-$ for even $i$. Denote the resulting complex, including the base, by $Y$. It is flag. Collapsing the base shows that $Y$ is homotopy equivalent to a wedge of $p$ spheres of dimension $j+1$. Write $g_i$ for the corresponding generator coming from the input of the $i$-th cone.

For $1\le i<p$, set $D_i=B$ if $i$ is odd and $D_i=A$ if $i$ is even. Add a new vertex joined precisely to the vertices of the induced sphere

$$
\{v_i,v_{i+1}\}*D_i,
$$

where the two vertices form a discrete set. There are no edges between these new vertices. The resulting flag complex $K'$ has dimension $j+2$. These attachments impose the relations

$$
\pm M g_i\ \pm g_{i+1}=0.
$$

Indeed the two halves of each suspended sphere map after base collapse by the respective output and input inclusions. Orienting the generators successively gives $g_{i+1}=Mg_i$. Since the coefficient of each new generator is a unit, the relations form a primitive independent family of rank $p-1$. The cofiber is homotopy equivalent to $S^{j+1}$. To see this directly, the map of the wedge of the attaching spheres into $Y$ is classified by its integral matrix by Hurewicz, since $j+1\ge2$. Integral basis changes are realized by homotopy equivalences of the wedges. The matrix reduces to an identity block with one extra row of zeros.

The new distinguished spheres are

$$
\{r,v_1\}*A,\qquad \{r,v_p\}*B.
$$

They are induced, isomorphic suspensions and their classes up to sign are $g_1$ and $Mg_p=M^p g_1$. They share the vertex $r$. The following adjustment separates them for the next iteration.

## 3. Separating the distinguished spheres

For each of the two induced spheres $F$ just obtained, attach a triangulated cylinder on $F$ with fresh vertices for the top copy of $F$. Fix a total order on its vertices. Both copies have their original edges. Join a bottom vertex $a$ to a top vertex $b$ when $a\le b$ and either $a=b$ or $\{a,b\}$ is an edge in $F$. These are exactly the edges of the usual ordered triangulation of $F\times[0,1]$. Indeed in each clique the underlying vertices form a face of $F$ and every bottom label is at most every top label. Such a clique lies in an ordered prism simplex. This also proves that the cylinder is flag. Gluing along the induced bottom creates no extra cliques. The cylinders retract to their bottoms, and the two top spheres now have no edges between them.

Write $a=|V(A)|$. Identifying the two pairs of original spheres saves $2a$ vertices, and the base apex, the vertices $v_i$ and the transfer cones add $2p$. Separation adds $2(a+2)$ vertices. The final count is $2|V(K)|+2p+4$ as claimed.

## 4. Closing the last sphere

Begin with $L=\lfloor t^2\exp(-C\sqrt{\log t})\rfloor$ for a sufficiently large absolute constant $C$ and a large parameter $t$. Section 1 uses $O(t)$ vertices. Iterate Sections 2 and 3 a total of $k-1$ times using the largest odd $p\le t$ at every step. The resulting complex has $O_k(t)$ vertices and the degree ratio is $2^{L p^{k-1}}$.

Finally add one cone on the output sphere. It is induced, so this preserves flagness. Its attaching map into a complex homotopy equivalent to $S^k$ has degree $2^{L p^{k-1}}$ up to sign. This gives precisely the claimed homotopy type. Taking $t$ a sufficiently small constant multiple of $n$ depending on $k$ and padding by leaves proves the theorem.
