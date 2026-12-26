# Prescribing every polarity of a symmetric design

A symmetric design has equally many points and blocks, constant block size and replication number, and constant pair intersection numbers on both sides. We use its bipartite incidence graph. A duality interchanges the two sides while preserving incidence. A polarity is a duality of order two. An absolute point of a polarity is a point incident with its image.

The polarity matrix on points has entry 1 at $(x,y)$ when $x$ is incident with the image of $y$. It is symmetric, with a loop at each absolute point. In the absence of absolute points it gives a simple strongly regular graph. See [Spiro and coauthors, Section 6.3](https://doi.org/10.1002/jcd.21925). For related directions see [Kantor on prescribed automorphisms of designs](https://darkwing.uoregon.edu/~kantor/PAPERS/AutoIsos.pdf), [self-duality without polarities](https://webspace.maths.qmul.ac.uk/l.h.soicher/designtheory.org/library/preprints/sdnsp.pdf) and [Abiad and Haemers on switched symplectic graphs](https://arxiv.org/abs/1412.2945).

## 1. Realization theorem

Let $\Gamma$ be a finite group with an index-two subgroup $K$. Call the members of $K$ even and the other elements odd. Put
$$
J=\{h\in\Gamma\setminus K:h^2=1\}.
$$
Prescribe a nonnegative integer $b(h)$ for each $h\in J$, constant under conjugation by $K$. Also prescribe an arbitrary simple graph $X_h$ on the same $n$ labeled vertices for each $h\in J$. There is **no compatibility requirement on the graphs**, even for conjugate involutions.

**Theorem 1.** For every sufficiently large integer $D$ there is a symmetric design with parameters
$$
(v,k,\lambda)=(4^D-1,4^D/2,4^D/4)
$$
having the following properties.

* The full automorphism group of its incidence graph is $\Gamma$, with part-preserving subgroup $K$.
* Its polarities are precisely $J$. The number of absolute points of $h$ is
$$
2^D|\Gamma|\, b(h).
$$
* On a **single** ordered set of $n$ points, the polarity matrix of each $h$ induces exactly $X_h$.
* There are at least $2^{c v}$ mutually nonisomorphic such designs for some $c>0$ depending only on the prescribed data.

The polarities giving simple graphs are exactly the zero set of $b$. Two of the resulting graphs are isomorphic exactly when the polarities are conjugate by $K$, and the automorphism group of the graph of $h$ is $C_K(h)$. In particular an extension with no odd involution gives self-dual designs with no polarity.

**Corollary 2.** Any nonempty finite list of graphs on $[n]$, repetitions allowed, extends simultaneously to **the complete list of loopless polarity graphs of one design**. The extensions are pairwise nonisomorphic strongly regular graphs with one common automorphism group on their common vertices.

Indeed let $K$ be an elementary abelian two-group of order at least the list size, and $\Gamma=K\times C_2$. Choose one distinct odd element for each list entry, assign zero there and one elsewhere, and specify the requested graphs at the chosen elements. All conjugacy classes are singletons and all centralizers in $K$ equal $K$. In fact these are all simple graph realizations of the incidence matrix up to separate row and column permutations. Any symmetric zero-diagonal presentation identifies points with blocks by a bijection which, with its inverse, is a polarity without absolute points.

To check the conjugacy assertion in Theorem 1, let $h,h'$ be polarities. An isomorphism $f$ of their polarity matrices acts on points by $f$ and extends to blocks by $h' f h^{-1}$. The incidence condition follows directly from the matrix entries. These two actions together conjugate $h$ to $h'$, and conversely any such conjugation by a part-preserving automorphism gives a matrix isomorphism. Distinct blocks have distinct neighborhoods, so the point action determines the automorphism.

## 2. Relations carrying the prescribed data

We first give a finite $\Gamma$-set $I$ with a directed relation $R$. We will force all permutations preserving the parts to act simultaneously on the two copies of $I$ by the same group element, with the odd ones acting instead as dualities. The required distinction on $I$ is
$$
R(gu,gv)=
\begin{cases}
R(u,v)&g\in K,\\
R(v,u)&g\notin K,
\end{cases}
\tag{1}
$$
where relations are identified with their indicator functions. We also require $R\ne R^{\mathsf T}$.

Use disjoint unions with no edges between the following pieces, letting $\Gamma$ act on each displayed group coordinate by left multiplication.

1. On two copies of $\Gamma$ put a directed edge between the copies of $g$ for each $g$. Direct it from the first copy to the second for even $g$, reversing it for odd $g$. This enforces asymmetry and (1). It contributes nothing to $R(u,hu)$.
2. For $1\le j\le\max b$, use a separate copy of $\Gamma$. Join $a$ to $a s$ for every $s\in J$ with $b(s)\ge j$, in both directions. Use no copies if $J$ is empty. The function $b$ is invariant under all conjugations in $\Gamma$, because for each $s\in J$ every odd conjugator is an even element times $s$. Thus for $h\in J$ we have $R(a,ha)=1$ in this copy exactly when $b(h)\ge j$.
3. On $[n]\times\Gamma$ join $(i,a)$ and $(j,a h)$ whenever $h\in J$ and $\{i,j\}$ is an edge of $X_h$. This relation is symmetric since $h=h^{-1}$ and is left invariant. It makes no contribution to $R(u,hu)$ because the first index of $u$ is unchanged. It gives
$$
R((i,1),(j,h))=X_h(i,j).
$$

The pieces satisfy (1), and
$$
\#\{u\in I:R(u,hu)=1\}=|\Gamma| b(h).
\tag{2}
$$
The use of all translates in the third piece allows conjugation to move the distinguished copy of $[n]$ to a different copy.

## 3. Switching and the permutation action

We give the complete construction. Let $U$ have binary basis
$$
u_g,\ v_g\quad(g\in\Gamma),\qquad w_i\quad(i\in I).
$$
The group acts by permutation of subscripts, with regular left multiplication on the first two kinds. Write $d=\dim U$, $r=D-d$, $q=2^D$, $N=q^2$. Take $r$ sufficiently large for the following choices.

Write $W=\mathbb F_2^{2D}$ with coordinates $x=(a,b,c,a',b',c')$, pairing each group of coordinates with its primed counterpart. The coordinates $a$ consist of $U$ and $r-6$ marker bits, and $b,c$ have three marker bits each. The primed coordinates have the same layout. Write $\widehat g$ for the action on both copies of $U$ fixing all markers. Use the nondegenerate alternating form
$$
B(x,y)=a_x\cdot a'_y+b_x\cdot b'_y+c_x\cdot c'_y+
a'_x\cdot a_y+b'_x\cdot b_y+c'_x\cdot c_y.
$$

Consider projections $P_1=(a',b',c')$, $P_2=(a',b,c)$ and $P_3=(a,b',c)$, each with a label $(t,u)$ of $r$ marker bits and a word $u\in U$. In each of $a',b',c$ choose three fixed marker bits and call the triple low for weight at most one and high otherwise. Allow only the following markers in each projection.
$$
\begin{array}{c|cc}
P_1 & a'\text{ low}& b'\text{ low}\\
P_2 & a'\text{ high}& c\text{ low}\\
P_3 & b'\text{ high}& c\text{ high}
\end{array}
$$
The three inverse images in $W$ are disjoint. Each marker set has $2^{r-2}$ elements and spans the marker space since the high triples and the low triples each affinely span their three bits. We use only nonzero allowed markers.

Take binary matrices $M_j$ on pairs of labels with these markers, extended by zero elsewhere, and set
$$
A(x,y)=B(x,y)+\sum_{j=1}^3 M_j(P_jx,P_jy)
\tag{3}
$$
over the binary field. The sign matrix $((-1)^{A(x,y)})$ is Hadamard. For one projection, two rows with equal labels acquire identical changes of sign. For rows with distinct labels the sum of original row products over each column fibre is zero. Indeed the projection kernel equals its own orthogonal complement, so the character given by the row difference is nontrivial on it. Sign changes constant on a fibre preserve this zero sum. For three projections together, write the sign matrix as the original plus the three individual changes. The cross terms of these changes in the row Gram matrix vanish by disjoint column supports. This proves orthogonality.

The binary matrix retains the zero row and column at zero. Removing them gives a symmetric design with the parameters claimed, because each remaining row and column has $N/2$ ones and any two distinct rows or columns differ in $N/2$ places.

### The masks

For each projection take the following classes of labels, one distinct allowed marker for each class within the projection.

* Use a basis of markers, with one singleton class $\{(t,0)\}$ at each basis marker.
* At three further markers take respectively the sets of words $\{u_g\}$, $\{v_g\}$ and $\{w_i\}$ over their full index sets.
* For each $s\in\Gamma$ take the set of words $\{u_g+v_{gs}:g\in\Gamma\}$.
* For each $i\in I$ take the set $\{u_g+w_{gi}:g\in\Gamma\}$.

Number the classes across all projections by $j=1,\ldots,H$, so $H=O(r)$ for the fixed data. Put $L=2^{r-24}$. Reserve in each projection $3L+H$ further markers $t_\ell$ separate from the class markers. Give every label $(t,u)$ in class $j$ undirected edges to the labels $(t_\ell,u)$ for $1\le\ell\le 3L+j$. Use the same list for every class in that projection.

In the first projection only, take a fresh marker $t_*$ and put the directed matrix $R$ on the labels $(t_*,w_i)$, indexed by $I$. Finally at $L$ further fresh markers use the labels $(t,0)$ to carry an arbitrary simple undirected graph $Z$ on these markers. No further entries are used.

There are enough markers since $4L+2H+2<2^{r-2}$ for large $r$. The row and column degrees of class $j$ in its mask are $3L+j$, unique to that class. Every other degree is at most $\max(H,|I|,L)$ since each additional neighbor label meets at most one vertex from each class. Every row and column of (3) therefore differs from $B$ in at most $(3L+H)q<2^{-20}N$ entries. A mask degree is multiplied by $q$ on passing to $W$, since each fibre has $q$ elements and only one projection can be active.

## 4. Determining every symmetry

Consider two designs from these data with graphs $Z$ and $Z'$. Allow comparison of the first matrix with either the second or its transpose. Suppose row and column permutations $T,S$ give exact equality, extending them by fixing zero. This includes any interchange of parts by reading the second incidence matrix transposed.

For **each** $x$,
$$
B(Tx,Sy)=B(x,y)
$$
fails on fewer than $2^{-19}N$ choices of $y$ by the row bounds. Add the three tests for $x,x',x+x'$. The linear functional on $Sy$ given by $Tx+Tx'+T(x+x')$ vanishes on more than half the space, forcing that vector to be zero. Thus $T$ is linear, and similarly $S$ by the column bounds. The displayed identity now holds everywhere since each row is linear. Hence the two permutations preserve the comparison of the mask sums separately.

By their distinct degrees they preserve the full inverse images of all numbered classes. Each singleton class is a single fibre, so taking differences shows that both linear maps preserve each projection kernel. Their induced actions on each quotient fix every marker vector by the basis classes. The classes of unit words imply that the three types of basis vectors are separately permuted, without any marker changes.

In a given quotient let the induced permutations on the first two types be $\pi,\sigma$. The classes indexed by $s\in\Gamma$ imply
$$
\sigma(gs)=\pi(g)s
$$
for all $g,s$. Thus both permutations are left multiplication by the same element $a=\pi(1)$. The classes indexed by $i\in I$, using $g=1$, force $w_i\mapsto w_{ai}$. This argument applies to both $T$ and $S$.

Their actions in each quotient must be equal. If they differ on a unit word, an edge from its class label to the first additional marker with that same word would map to a nonedge, since the two words would then differ. This comparison works also for the transpose. The three projections together see every coordinate, so $T=S$. Finally the actions on $a'$ and $a$ in the coordinates of $W$ must agree since $B(Tx,Ty)=B(x,y)$ pairs the corresponding basis vectors. We have proved
$$
T=S=\widehat g\quad\text{for some }g\in\Gamma.
$$

All the labels carrying $Z$ are fixed individually, so $Z=Z'$. All numbered classes and their additional edges are preserved by every $\widehat g$. By (1) and the strict asymmetry of $R$, exactly the even elements preserve the matrix and exactly the odd ones take it to its transpose. The incidence graph is connected since any two points have a common block and every block contains points. Thus all of its automorphisms preserve or interchange its two parts globally. Acting by $\widehat g$ on both coordinate sets and interchanging them for odd $g$ gives the required group isomorphism, faithful by the regular action on the $u_g$.

The freedom in $Z$ supplies $2^{\binom L2}$ mutually nonisomorphic designs. Since $L=q/2^{d+24}$ and $d$ is fixed, this is at least $2^{cv}$ for a constant $c>0$ and all sufficiently large $D$.

## 5. Counting absolute points and reading the induced graphs

For $h\in J$ one has $B(x,\widehat h x)=0$ for every $x$. Indeed the same involutory permutation matrix acts on both halves, and it equals its transpose. The two contributions therefore cancel. Each projection retains the marker under this action. No edge from a numbered class to an additional marker can contribute to $A(x,\widehat h x)$, and the simple graph $Z$ cannot contribute either. Only the directed relation at $t_*$ remains. Each label there lifts to $q$ nonzero points, giving the absolute count by (2).

Finally for each $i\in[n]$ take the point with zero unprimed coordinates and $P_1$ label $(t_*,w_{(i,1)})$ from the third piece of $I$. For every $h$ the images of these points still have zero unprimed coordinates, so their pairings with the original points vanish. Reading (3) at an original point and the image of another gives exactly $R((i,1),(j,h))=X_h(i,j)$. This proves Theorem 1. $\square$
