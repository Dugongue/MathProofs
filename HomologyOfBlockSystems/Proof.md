# How much of a Cartesian product survives in a simplicial Segre product?

A balanced complex of rank $j$ is a finite pure simplicial complex with colors $[j]=\{1,\ldots,j\}$, each occurring once on each facet. For such $X_1,\ldots,X_m$ their **Segre product** $Z$ has vertices $(v_1,\ldots,v_m)$ of a common color. A face has distinct colors and projects to a face in each factor. We study the map

$$
p\colon |Z|\longrightarrow P=\prod_{s=1}^m |X_s|
$$

given by the projections. Its image consists of tuples with the same total barycentric weight on each color in every coordinate. On this image the coordinates determine the simplex and its weights uniquely when zero weights are discarded.

For a nonnegative integer $e$, impose the following local condition $L(e)$ on a rank $j$ factor $X$.

$$
\widetilde H_i(\operatorname{lk}_X F;\mathbb Z)=0
\quad\text{for every nonempty face }F
\quad\text{and } i< j-|F|-1-e.
$$

We use augmented homology. In particular $L(0)$ means that all nonempty face links are integrally Cohen–Macaulay. No global vanishing is required of the complex itself. Triangulated closed PL manifolds supply examples after barycentric subdivision, colored by face dimension.

**Theorem 1.** Suppose $X_s$ satisfies $L(e_s)$, put $E=\sum_s e_s$, and let $q=j-1-E$. Then $Z$ satisfies $L(E)$. If $q\ge 1$, the projection map $p$ is $q$-connected. Thus it is bijective on components, induces isomorphisms on homotopy groups in degrees below $q$ and surjects in degree $q$ at every basepoint. With arbitrary local coefficients on $P$ and their pullbacks, it induces homology isomorphisms below $q$ and a surjection in degree $q$. The cohomology maps are isomorphisms below $q$ and injective at $q$.

In particular the Segre product of any number of balanced closed PL $d$-manifolds, $d\ge 2$, has the direct product of the corresponding fundamental groups on each component and recovers the Cartesian product cohomology ring through degree $d-1$. For the latter statement, take the quotient of each graded ring by degrees greater than $d-1$.

The range for $E=0$ is sharp. Take two copies of the join of $j$ two-point sets, colored by the join factors. Each is a $(j-1)$-sphere. Their Segre product is the join of $j$ four-point sets. In degree $j-1$ the homology ranks of source and target are $3^j$ and $2$ for $j\ge 2$.

The construction is the equal-rank case of the simplicial Segre product of [Björner and Welker, Theorem 8](https://arxiv.org/abs/math/0312516). They prove preservation of Cohen–Macaulayness under global hypotheses. Here the objective is to compute the lower homotopy type, including when the factors have nontrivial fundamental groups or torsion. The proof also counts relative cells and gives a wedge decomposition for simultaneous disjoint block choices.

## 1. Selecting colors

Write $Y[I]$ for the subcomplex induced on the colors $I$. Suppose a balanced complex $T$ of rank $n$ satisfies the link vanishing defining $L(e)$ **also at the empty face**. We claim $T[I]$ satisfies the same strengthened condition in rank $|I|$.

It suffices to delete a color. Every surviving face extends to a facet with that color removed. In passing from the deletion to $T$, we attach cones on the links of the deleted vertices. Their interiors relative to the bases are disjoint. The relative homology vanishes for $i<n-1-e$ by the vertex link hypothesis, since a cone shifts reduced homology by one. The long exact sequence then gives vanishing for the deletion below $n-2-e$. The same argument in every surviving face link proves the claim, with rank zero immediate. Consequently, for $Y$ satisfying just $L(e)$ and $y$ a vertex of color outside $I$,

$$
\widetilde H_i\big((\operatorname{lk}_Y y)[I];\mathbb Z\big)=0
\qquad (i<|I|-1-e).
$$

## 2. Two factors and a filtration

Let the factors be $X,Y$ with defects $a,b$ in the local hypotheses, and let $A,B$ be their posets of nonempty faces. Use $|A|$ for the order complex realization, identified with the barycentric subdivision of $X$. The realization of $A\times B$ triangulates $|A|\times |B|$ by chains. Write $c(\sigma)$ for the color set of a face. Consider the subposets

$$
D=\{(\sigma,\tau): c(\tau)\subseteq c(\sigma)\},
\qquad
D_0=\{(\sigma,\tau): c(\tau)=c(\sigma)\}.
$$

The latter is the nonempty face poset of the Segre product. Restricting $\sigma$ to $c(\tau)$ gives an order-preserving retraction from $D$ to $D_0$ bounded above by the identity. Hence the inclusion is a homotopy equivalence, by the order homotopy given by the two-element chain. The inclusion of $|D_0|$ into the product realizes $p$, since projection carries each face barycenter to the corresponding barycenter.

There is a second model inside $|D|$,

$$
H=\bigcup_{\sigma_0<\cdots<\sigma_k}
|\sigma_0<\cdots<\sigma_k|\times |Y[c(\sigma_0)]|.
$$

Here the first coordinate means the closed simplex of the chain. The inclusion $H\subseteq |D|$ is a homotopy equivalence. To see this restrict both spaces to any downward closed subset of $A$. If it has a greatest element $\sigma$, both spaces retract up to homotopy to the fiber over $\sigma$. For $H$ contract the first coordinate linearly towards $\sigma$ in each enlarged chain simplex. For $D$ use the order map replacing the first coordinate by $\sigma$. These retractions agree on the common fiber. Otherwise split the subset into the principal ideal of a maximal element and the subset with that element removed. Each chain lies in one of the two parts. Induction on cardinality and gluing along the intersection of these subcomplexes prove the equivalence, starting with the empty subset.

We can therefore study $H\hookrightarrow |X|\times|Y|$. Enlarge the fibers in its displayed formula, processing $\sigma\in A$ from larger to smaller faces. At the turn of $\sigma$ enlarge the fiber for chains with minimum $\sigma$ from $Y[c(\sigma)]$ to $Y$. Facets need no change. Put $l=|\sigma|<j$ and let $L$ be the order complex of faces strictly above $\sigma$, a subdivision of $\operatorname{lk}_X\sigma$.

Adjoin the missing colors one at a time. With $I$ the colors already available and $t=|I|\ge l$, add each vertex $y$ of the next color with its cone on $M=(\operatorname{lk}_Y y)[I]$. At this step the added pair is

$$
\left(CL\times CM,\ (L\times CM)\cup(CL\times M)\right),
$$

where $C$ is the closed cone. Indeed $CL$ has apex $\sigma$ and its base already has full fiber. A chain beginning strictly below $\sigma$ that meets this piece on a face containing $\sigma$ can contribute only a fiber inside $Y[c(\sigma)]$. Distinct vertices being added in one color never share a simplex. This proves the intersection description. Radial scaling in the two cone coordinates, using the maximum of the two radii, identifies the pair with the cone on the join $L*M$ relative to its base.

## 3. Connectivity and the first relative cells

Both $L$ and $M$ are nonempty. Their reduced integral homology vanishes below $j-l-1-a$ and $t-1-b$, respectively. By the join Künneth formula their join has zero reduced homology below

$$
j+t-l-1-a-b\ \ge\ j-1-a-b=q.
$$

Here the join formula follows by taking the suspended tensor product of augmented simplicial chains. The join is connected. If $q\ge 2$, at least one of the two bounds on the factors is positive, so one factor is connected and the join is simply connected. Indeed, for connected factors this follows from van Kampen on the two halves of the join, whose intersection retracts to the product. For disconnected second factor, join its components separately to the connected first factor and glue along that factor. Hurewicz now gives $(q-1)$-connectivity of the join for all $q\ge 1$.

Coning off a $(q-1)$-connected CW subcomplex gives a $q$-connected inclusion. For example, take a homotopy equivalent CW model of the base with one vertex and no cells in degrees $1,\ldots,q-1$. The homotopy cofiber amounts to attaching cells of dimension at least $q+1$ after collapsing the cone on the basepoint. This also proves the asserted local coefficient bounds. The successive attachments prove the binary map assertion.

For the local conclusion, a face of size $h$ in the Segre product has link the Segre product of the corresponding links in rank $j-h$. For $h>0$ the factors there have the same local bounds and also the empty-face bounds. Set $u=j-h-1-a-b$. If $u\ge 1$, the binary comparison just proved in this rank and ordinary Künneth give vanishing of the link homology below $u$. For $u\le 0$ the claim follows from purity, since each pair of projected faces extends to a pair of full facets. Thus the binary product satisfies $L(a+b)$. Iteration proves Theorem 1, since taking Cartesian products with identities preserves connectivity of maps.

There is a more precise relative statement when $a=b=0$. Fix an ordering of missing colors at each $\sigma$. For a nonempty complex $T$ let $\beta(T)$ denote the rank of its top-dimensional reduced integral homology.

**Theorem 2.** For two factors satisfying $L(0)$ and $j\ge 2$, the projection map has a relative CW model with the following cells for each step $(\sigma,I,y)$ of the filtration,

$$
\beta(\operatorname{lk}_X\sigma)\,
\beta\big((\operatorname{lk}_Y y)[I]\big)
\quad\text{cells of dimension }j+t-l.
$$

In particular for connected factors and $j\ge 3$, the kernel on $\pi_{j-1}$ is generated as a module over $\mathbb Z[\pi_1(P)]$ by at most

$$
\sum_{\varnothing\ne\sigma\in X,\ |\sigma|<j}
\beta(\operatorname{lk}_X\sigma)
\sum_{y\text{ of the first missing color at }\sigma}
\beta\big((\operatorname{lk}_Y y)[c(\sigma)]\big)
$$

elements. One may minimize separately over the first missing color at each face.

Indeed $L*M$ has dimension $j+t-l-1$ and is connected through one degree below this dimension, by the preceding proof with the full join bound. It is a wedge of spheres of that dimension by Hurewicz and Whitehead, or by the graph case in dimension one. Its top rank is the indicated product by Künneth, since top homology is free. Replacing these bases by the wedges in the successive homotopy cofibers gives the cell model. The equivalences of Section 2 commute up to homotopy with the maps to the product, so this models the given map. For the kernel assertion pass to universal covers, available with the same deck group by Theorem 1. Relative Hurewicz in degree $j$ identifies the first relative homotopy group with the relative homology, generated by lifts of the $j$-cells. Their boundaries give the claimed generators by exactness. Only $t=l$ contributes.

## 4. A wedge decomposition

**Theorem 3.** Let $d=j-1\ge 3$. Suppose all factors satisfy $L(0)$ and are $(d-2)$-connected. Then

$$
|Z|\simeq \bigvee_{s=1}^m |X_s|\ \vee\ \bigvee^{w} S^d,
\qquad
w=(-1)^d\left(\widetilde\chi(Z)-\sum_s\widetilde\chi(X_s)\right).
$$

Here $\widetilde\chi$ is reduced Euler characteristic. If $d=2$ and the factors are connected and satisfy $L(0)$, the same formula holds after suspending both sides once. In either case, writing $f_I$ for the number of faces with color set $I$ gives $f_I(Z)=\prod_s f_I(X_s)$, including $f_\varnothing=1$, so the multiplicity is explicit.

Fix a facet in each factor. A section from $X_s$ varies its own coordinate and uses the chosen vertex of the matching color in every other coordinate. Base the sections at matching vertices in the chosen facets. Composed with any other projection the section lands in a simplex. The resulting map from the wedge induces a split injection on reduced integral homology. Below degree $d$ it is an isomorphism by Theorem 1 and Künneth, since mixed positive degrees start at $2(d-1)\ge d$.

For $d\ge 3$, $Z$ is $(d-2)$-connected by Theorem 1. For $d=2$, suspend the map, so the target is simply connected of dimension three. In both cases the target $V$ is $(D-2)$-connected of dimension $D\ge 3$, and it remains to realize a free complement in top homology by spheres.

For clarity, attach $D$-cells to $V$ along generators of $\pi_{D-1}(V)$ to obtain a $(D-1)$-connected space $W$. Any class of $H_D(V)$ maps to a spherical class by Hurewicz in $W$. The representing homotopy class has zero relative image by relative Hurewicz for $(W,V)$ and therefore lifts to $\pi_D(V)$. Since $H_D(V)\to H_D(W)$ is injective, this realizes the original class. Choosing spheres for a basis of the complement now gives an integral homology equivalence between simply connected complexes, hence a homotopy equivalence.

## 5. Simultaneous disjoint blocks

On board $s$ take $N_s$ letters and positive integer demands $r_{s,i}$ for $j\ge 2$ colors. Put $R_s=\sum_i r_{s,i}$ and assume slack $b_s=N_s-R_s\ge 0$. A vertex chooses a color $i$ and an $r_{s,i}$-subset on every board. A face uses distinct colors and disjoint subsets within each board. This is exactly the Segre product $Z$ of the individual board complexes $X_s$. For demands independent of $i$, this is a packing complex in the sense of [Raicu, Definition 1.1](https://arxiv.org/abs/1209.1183), with the colors as an extra set of size $j$ and demand one. For ordinary chessboards see [Athanasiadis](https://doi.org/10.1007/s00454-003-2869-x) on vertex decompositions and [Shareshian and Wachs, Theorem 7.2](https://arxiv.org/abs/math/0409054) on the critical homology group.

**Corollary 4.** The simultaneous complex is Cohen–Macaulay over any given field exactly when every $b_s\ge j-1$. If every $b_s\ge j-2$ and some $b_s=j-2$, it is exactly $(j-3)$-connected. In this latter range with $j\ge 3$ the projections identify

$$
\widetilde H_{j-2}(Z;\mathbb Z)
\ \cong\ \bigoplus_s\widetilde H_{j-2}(X_s;\mathbb Z).
$$

The entire homotopy type splits as in Theorem 3 for $j\ge 4$, and after one suspension for $j=3$. More generally, Theorem 1 gives the comparison with the Cartesian product through connectivity

$$
j-1-\sum_s\max(0,j-2-b_s)
$$

whenever this number is positive.

We supply the single-board arguments. Drop the board index. For $1\le k\le j$ and $N\ge R+k-1$ the $(k-1)$-skeleton is $(k-2)$-connected. Induct on $R$, with $k=1$ immediate. For $k\ge 2$ fix a letter $x$ and a distinguished color $j$. Delete one by one all vertices containing $x$ of colors other than $j$, and then all vertices of color $j$ missing $x$. At deletion of a vertex of color $i$ its current link is the $(k-2)$-skeleton on the remaining colors after removing its letters and possibly also $x$. Indeed in the first stage every previously deleted vertex conflicts on $x$, and in the second stage all other colors have lost $x$. At least $R-r_i+k-2$ letters remain. Hence each such link is $(k-3)$-connected by induction.

At the end strip $x$ from the distinguished color, reducing its demand and $N$ by one. If the reduced demand is positive, induction gives the desired connectivity. Otherwise the result is the $(k-1)$-skeleton of a cone and has the same bound by cellular approximation. Restoring deleted vertices attaches cones on the links above, preserving $(k-2)$-connectivity. This proves the assertion. The full complex therefore has connectivity at least $\min(j-2,b-1)$, and each nonempty face link has the same estimate with $j$ decreased by its face size, since slack is unchanged. This proves $L(\max(0,j-2-b))$.

To detect sharpness suppose $b=j-2$. Mark a set $T$ of $j-1$ letters. On every full face of blocks $A_1,\dots,A_j$,

$$
\prod_{x\in T}\left(1-\sum_{i=1}^j {\bf 1}_{x\in A_i}\right)=0,
$$

since only $j-2$ letters are unused. Each expanded term involves at most $j-1$ colors. Assign it to the face omitting the first uninvolved color $i$, multiplying by $(-1)^{i-1}$ and keeping its expansion coefficient. This defines a degree $j-2$ cochain by summing the assigned functions on each face type. Its coboundary vanishes by the identity in increasing color order.

For each $i<j$ choose a private set of $r_i-1$ unmarked letters and a private unmarked spare, all disjoint. There are enough since $N-(j-1)=R-1$. Complete each private set either by its spare or by the $i$-th marked letter in a fixed enumeration. The join of the resulting pairs carries a cycle oriented as the product of the differences of the two choices. In evaluating the cochain, terms missing a varying color cancel. A surviving term must use all $j-1$ marked letters, each in the only varying block that can contain it. Exactly this term contributes, with value $\pm1$. Thus the group in degree $j-2$ is nonzero integrally and over every field, using a reduced cycle also when $j=2$.

For smaller slack take a face leaving $b+2$ colors. Its link has precisely critical slack. Each individual board link is a retract of the simultaneous link over a face with the same projections on that board, by fixing compatible full facets on the other boards. This also works at the empty face. The detected class obstructs Cohen–Macaulayness whenever any board has $b_s\le j-2$. Conversely if all slacks are at least $j-1$, every board has the full connectivity estimate and $L(0)$. Theorem 1 gives $L(0)$ and global $(j-2)$-connectivity for $Z$, hence Cohen–Macaulayness. At critical slack with every other board at least critical, Theorem 1 likewise gives the lower bound for connectivity, and the retract gives sharpness. For $j\ge 3$ the degree $j-2$ identification follows from Theorem 1 and Künneth. Theorem 3 gives the claimed splitting.
