# A universal cutoff for equality with the independence number

Fix a field $k$ of characteristic different from two. Write $h(G)$ for the fractional Haemers bound over $k$ and $a(G)$ for the independence number. All graphs and integer prescriptions below are independent of $k$.

**Theorem.** There is a fixed finite simple graph $G$ with a distinguished vertex $v$ with the following property. For every right-c.e. $\rho\in[0,1]$ there are positive integers $C,B$ and fixed positive integers $c_i$ for $i\ne v$. For $q\ge1$ and $0\le j\le q$, replace vertex $i\ne v$ by $qc_i$ independent twins and $v$ by $j$ independent twins, deleting an empty class. Denote the graph by $G(q,j)$. Then
$$
 a(G(q,j))=qB,\qquad
 h(G(q,j))=qB \quad\Longleftrightarrow\quad j/q\le\rho .
$$
The integers can be chosen effectively from a decreasing rational approximation to $\rho$. Here $C$ is the common scale used in the proof.

In particular one fixed prescription gives a family on which equality with the independence number has a co-c.e.-complete Turing degree. Indeed take a co-c.e.-complete subset $A$ of the positive integers and $\rho=\sum_{n\in A}2\cdot 3^{-n}$. This makes the rational lower cut co-c.e., and a cut oracle decides successive ternary digits using the middle gap.

More generally, for each fixed $d$, use $d$ distinguished classes of sizes $j_i$, $0\le j_i\le q$. The equality locus in the rational cube is exactly the rational part of any prescribed nonempty effectively closed **downward closed convex** subset $P$ of $[0,1]^d$. The corresponding real-demand locus is all of $P$.

**Two variable counts suffice for many-one completeness with all coefficients fixed.** For $n\ge1$ set $t_n=2^{-n}$. Start with $0\le x,y\le1$ and $y\le1-x^2$. For every $n$ enumerated outside $A$ add the inequality
$$
 2t_n x+y\le1+t_n^2-t_n^2/8 .
$$
The intersection is effectively closed, downward closed and convex, and contains the origin. The rational point $(t_n,1-t_n^2)$ survives exactly when $n\in A$, since its slack in the unshifted tangent at $t_m$ is $(t_n-t_m)^2\ge t_m^2/4$ for $m\ne n$. Clearing the point's denominators gives the many-one reduction. The predicate on admissible integer tuples is co-c.e. by the negative description of this body.

## Source and conventions

The input is the sum-boundary corollary in the section *A linear estimate at the sum boundary* of D. Ganz, *Universal optimal rate sets by changing one receiver price* (unrefereed manuscript). It uses R. Chen, [Universal linear images of entropy and rank cones](https://arxiv.org/abs/2612.24922), Corollary 8. We state exactly the input used here. The layer argument below adapts the layer formula in D. Ganz's unrefereed manuscript *One finite graph distinguishes every field characteristic* and includes its linear algebra proof.

A packing of a graph $H$ assigns idempotents $P_i$ on the same vector space of dimension $m$, with $P_iP_j=P_jP_i=0$ on edges. Let $R(H)$ be the closure of their rank vectors divided by $m$. This is the closed linear rate region for the side-information graph $\overline H$. Indeed factor $P_i=U_iV_i$ with $V_iU_i=I$ on a space of dimension $\operatorname{rank}P_i$. Then the block matrix $(V_iU_j)$ has diagonal identities and zeros on edges of $H$. Conversely a rank factorization of such a block matrix gives these idempotents.

For a nonnegative demand vector $w$, let $h_w(\overline H)$ be the infimum of $m/s$ for packings of ranks at least $sw_i$, with positive integer $s$. For integral demands this is the ordinary $h$ of the independent-twin replacement. Grouping the twin blocks gives a single identity block and splitting reverses this operation. Excess ranks can be discarded by retaining matching subsets of rows and columns in each identity block. Repetition gives homogeneity for rational scaling. We also use the following limit convention. A sequence of packings of dimensions $Ds+o(s)$ and ranks at least $sw_i-o(s)$ gives $h_w\le D$, by adding independent private dimensions for each shortfall and rounding up. Repetition permits $s\to\infty$.

For fixed output dimension (we use $d+1$) the input supplies a single $n$-vertex graph $H$, integers $0<S<n$ and $b\ge1$, and distinct designated pairs of adjacent positions called positive and negative. There is one pair per coordinate of $(x,y,z)$ with $z\in\mathbb R^{d+1}$. We have the following facts.

* The maximum coordinate sum on $R(H)$ is $S$. At this sum the paired rates are $u/b,1-u/b$ for the corresponding coordinate $u$.
* For $m\ge2$ put $x_m=2/(m+1)$ and $y_m=2/(m(m+1))$. Enumerate all negative descriptions of closed subsets $P_m$ of the cube by programs listing the open rational boxes to remove. The possible readouts $(x,y,z)$ at sum $S$ belong to the convex hull of the origin and all $(x_m,y_m,x_m u)$ with $u\in P_m$. Every displayed generator with $u\in P_m$ occurs. The negative positions here are simply the immediate neighbors of positive positions on their even cycles, whose edge slacks all vanish at sum $S$.

We will select the index $m$ by demanding $x\ge x_m$ and $y\le y_m$. These inequalities isolate the $m$th slice. Indeed for $2/m<p<2/(m-1)$ the linear form $px-y$ is strictly largest there among the numerical labels, since the successive secant slopes are $2/m$ between labels $m$ and $m+1$, and the origin gives a strictly smaller value. Convexity of $P_m$ gives exactly the desired slice.

## Converting rate constraints into an equality test

The following argument works for any $H$ with the stated sum optimum. Choose $L\ge n$. Construct a graph $J$ of required zero products.

1. Take $L$ mutually adjacent anchors. Place $H$ in each of $L$ layers. Vertex $(i,l)$ is adjacent to every anchor except $l$. Between distinct layers join precisely the pairs with different first indices.
2. Add a vertex $F$ adjacent to all anchors and no layer vertices.
3. For each desired upper bound $r_i\le 1-t$ on a rate in a sum-optimal packing, add a vertex of demand $t\in[0,1]$ adjacent precisely to $F$, all anchors except the first, and $(i,1)$. These additional vertices are mutually nonadjacent.

The anchors and layer vertices have demand one, and $F$ has demand $f=n-S$. Put $D=L+f$. We claim
$$
 h_w(\overline J)=D
 \quad\Longleftrightarrow\quad
 \exists r\in R(H),\quad \sum r_i=S,\qquad r_i\le1-t
 \text{ for each specified test}.
$$

The anchors and $F$ form a clique of demand $D$. To see the upper bound from such an $r$, approximate it by packings of dimension $s$ and ranks $d_i$. Use $L$ copies of the space as anchors and a common extra space split into private summands of dimensions $s-d_i$. At $(i,l)$ use the original idempotent in anchor $l$ and identity on private summand $i$. Use the whole extra space for $F$. In the first anchor each test vertex may use the complement of its specified idempotent. The dimension is $Ds+o(s)$ and the limit convention applies.

Conversely take packings of dimensions $Ls+g$ where $g=fs+o(s)$, trimming the demands of anchors and layer vertices to $s$, and of $F$ to $fs$. The anchors split off spaces $A_l$ and leave a common complement $W$ of dimension $g$. Factor the layer idempotents as $U_aV_a$ for positions $a=(i,l)$. The image of $U_a$ lies in $A_l\oplus W$, and $V_a$ kills the other anchors. Form the matrix
$$
 M_{ab}=V_a^W U_b^W
$$
of components through $W$. Its rank is at most $g$ and a block vanishes if both indices differ.

We can restrict inputs and row tests separately in each block, annihilating $M$ at total codimension at most $Lg$. Indeed whenever a nonzero subspace $T$ of the current row space is supported on one first index $i$, restrict each input $(i,l)$ to the common kernel of the restrictions of $T$ there. This costs at most $L\dim T$ and drops rank by at least $\dim T$. Iterate to final rank $r'$. Deleting all inputs at any fixed first index $i$ is now injective on the row space. The row groups $(i,l)$ after deletion have disjoint supports as $l$ varies, so their ranks sum to at most $r'$. Restrict row tests in each group to annihilate the remaining matrix. This costs at most $nr'$ altogether, giving the bound $L(g-r')+nr'\le Lg$.

At position $a$ the retained diagonal pairing through its own anchor is the ordinary identity pairing on the surviving inputs and tests. Its rank is at least $s$ less the two codimensions there. Select a full identity subpair of that rank. The resulting factorizations through each anchor give a packing of $H$ since the contributions through $W$ have vanished. The rank sum across all layers is at least $nLs-Lg=LSs-o(s)$. Each layer has sum at most $Ss$, so the first layer itself has sum $Ss-o(s)$.

Finally each test vertex has image in $A_1\oplus W$ and annihilates $F$ in both directions. The projection of its image to $W$ thus lies in the kernel of $F$ inside $W$, of dimension $g-fs=o(s)$. Its image intersects $A_1$ in dimension at least $ts-o(s)$. The retained tests at $(i,1)$ kill this intersection, since they are linear combinations of the original rows restricted to $A_1$. They are independent there by the identity subpair. Thus the retained rank is at most $(1-t)s+o(s)$. Passing to a common subsequential limit proves the claim.

The maximum weighted clique of $J$ always has weight $D$. Without test vertices this follows from the forward construction using any sum-optimal rate and omitting the tests. With a test vertex one can include at most $L-1$ anchors and either $F$ or one layer vertex, yielding weight at most $L-1+f+1=D$.

## The prescription

Use the source in dimension $d+1$ with
$$
 P_m=\{(h,h u'):0\le h\le1,\ u'\in P\}.
$$
This compact cone truncated at height one is convex. Its negative description is effective. Off $h=0$ the complement is obtained by testing whether the quotient is outside $P$, including points outside the cube. Boxes where some data coordinate exceeds $h$ cover every excluded point of height zero. To implement the quotient test one may enumerate rational boxes with closures at positive height whose quotient ranges fit inside a listed open box, or violate a cube bound strictly.

Take two fixed tests, on the negative $x$ position with demand $x_m/b$ and the positive $y$ position with demand $1-y_m/b$. Choose a positive integer $C>b/x_m$ clearing the denominators of both demands. Add a test on the positive height position with demand $1-1/C$. For data coordinate $i$ use a test on its negative position with demand $u_i/C$. Selection forces $z=x_m(h,h u')$ with $u'\in P$. The new tests require
$$
 0\le \lambda=C x_m h/b\le 1,
 \qquad \lambda u'\ge u
$$
coordinatewise. This is equivalent to $u\in P$ by downward closure, since $h=b/(Cx_m)$ allows $\lambda=1$.

Now take $G=\overline J$ and multiply all demands by $Cq$, with $u_i=j_i/q$. Every fixed weight gives a positive integral multiple of $q$, and every variable one gives exactly $j_i$. The maximum weight of a clique in $J$ scales to $qB$ with $B=CD$, giving precisely the independence number of the twin replacement. For $d=1$ take $P=[0,\rho]$ to conclude.

The noncomputable number here can be the supremum of rational ratios for which equality holds. This proof does not identify a single finite graph whose fractional Haemers bound is itself noncomputable.

