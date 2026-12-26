# All linear rank cones from undirected index coding with three unknown neighbors

In undirected vector-linear index coding, two unknown neighbors per receiver give a rational polytope. Three suffice for one fixed graph to have an undecidable weighted rate comparison problem, even when the graph of unknown pairs has arbitrarily large prescribed odd girth. The construction works over every field of characteristic different from two. Section 8 gives the sharp transition.

## 1. Statement

Use a finite simple graph $G$ for single-unicast index coding. Each vertex knows the messages of its neighbors. Messages are independent vectors over a field $k$, with individual lengths $r_v\ge0$. A linear broadcast takes values in $k^c$ and each receiver must recover its message. Allow zero lengths and unused broadcast coordinates. Let $B_k(G)$ be the closed conic hull of the vectors $(c,r)$, and $B_k^1(G)$ its section $c=1$.

For subspaces $U_1,\ldots,U_n$ in one finite-dimensional space over $k$, write
$$
 h(S)=\dim\sum_{i\in S}U_i\qquad(\varnothing\ne S\subseteq[n]).
$$
Let $R_n(k)$ be the closed conic hull of these vectors and $R_n^1(k)$ the section $h([n])=1$.

**Theorem.** For every $n\ge1$ one can construct a single undirected graph $G$ with all of the following properties, simultaneously over every field of characteristic different from two.

* Each receiver lacks at most three **other** messages. The complement is three-colorable and contains a triangle. In particular $G$ has independence number, Shannon capacity and Lovász number all equal to three.
* A face of $B_k^1(G)$ exposed by fixed strictly positive integer weights projects onto $R_n^1(k)$ by reading $2^n-1$ individual message rates and multiplying them by four. On the unnormalized face the same readout gives the whole rank cone, with total rank equal to the broadcast coordinate.
* There is an integer linear map $L$ on **all** the broadcast and message coordinates such that
$$
 L(B_k(G))=R_n(k).
$$
It sends every finite code to an actual subspace rank vector. Conversely a fixed positive integer multiple of each actual rank vector is the image of a finite code on the indicated face.

The graph and all readout coefficients are independent of the field. The cone equality takes no closure after projection. One may prescribe an arbitrarily large lower bound on the length of cycles in the complement other than the designated disjoint triangles.

There are two reasons to ask for the full map. It transfers unconditional inequalities without side conditions and also preserves nonclosed images. For example, using [Chen, Theorem 4](https://arxiv.org/abs/2612.24922), for each $d$ a **fixed** such graph has every conic hull of a computably enumerable set in $\mathbb Q^d$ as an integer linear image of its closed broadcast cone. The image matrix can depend on the enumeration. The same matrix works in all the stated characteristics.

In contrast to a directed construction, every imposed conflict must hold in both directions. We use rank-one and higher-dimensional subspace data in the same construction. The main steps are to impose a sum of matrix words together with its reversal, and to realize arbitrary subspace sums even under this reversal constraint. The conversion of conjugacies uses [Slofstra, Section 4](https://arxiv.org/abs/1703.08618). We give the details needed for ordinary matrix rank errors.

## 2. Compiling subspace sums

First work in a matrix algebra with named involutions. A projection here means an idempotent, without any metric requirement. We freely name projections $p$ by involutions $2p-I$. Consider polynomial equations over $\mathbb Z[1/2]$ in the involutions. Along with every equation impose its reversal, reversing the order of factors in each word and fixing each named involution.

Use projections $p_S$ for all nonempty $S$, with $e=p_{[n]}$. Make $e$ one part of a partition of identity into four pairwise annihilating projections. Require each of the other three to be conjugate to $e$ by a named involution. For $i\in S$ impose
$$
 p_S p_{\{i\}}=p_{\{i\}},\qquad
 p_S=\sum_{j\in S}p_{\{j\}}e u v_{Sj}e,                     \tag{1}
$$
where $u,v_{Sj}$ are involutions. The equations identify $\operatorname{im}p_S$ with the sum of the singleton images. In order $D$, the ranks therefore give an actual arrangement of total rank $D/4$.

Conversely, let an arrangement span $V$ of dimension $d>0$. Over an infinite field choose a symmetric bilinear form nondegenerate on $V$ and on every indicated sum. Indeed for each space the corresponding Gram determinant is a nonzero polynomial in the symmetric entries, by extending a basis. Take a point off the zero set of their product. Over a finite field first extend scalars to a sufficiently large finite extension, then restrict scalars at the end. This multiplies all dimensions by the same positive integer. To obtain a **fixed** multiplier even over finite fields, the product has degree at most $(2^n+1)d$. A separate argument below removes this dependence on $d$.

Let $p_S$ initially be orthogonal projection relative to the form. For each $S$ there exist endomorphisms $X_{Sj}$ with
$$
 p_S=\sum_{j\in S}p_{\{j\}} X_{Sj}
     =\sum_{j\in S} X_{Sj}^* p_{\{j\}} .
$$
The first equality uses a linear section of the addition map onto the sum, composed with $p_S$. The second follows by taking adjoints.

Use four copies of $V$, with $e$ the first coordinate projection. Extend each $p_S$ by zero on the last three copies. Choose $u$ to swap the first two copies and fix the others. On the first two copies put
$$
 T=\begin{pmatrix}0&X_{Sj}^*\\ X_{Sj}&0\end{pmatrix},
 \qquad v_{Sj}=\begin{pmatrix}T&I\\ I-T^2&-T\end{pmatrix}
$$
on the pair of double copies. The latter squares to identity. The two compressions $euv_{Sj}e$ and $ev_{Sj}ue$ have first blocks $X_{Sj}$ and $X_{Sj}^*$, respectively. This supplies both orders of (1). Ordinary swaps supply the conjugacies. No adjoint conditions on the involutions are needed.

Here is the uniform finite-field detail. In each individual symmetric entry the determinant of a restricted form has degree at most two, since the corresponding matrix coefficient on restriction has rank at most two. The product has individual degrees at most $2(2^n+1)$. Choose one extension degree $b$ with $2^b>2(2^n+1)$. Over the extension the product cannot vanish everywhere by successive univariate interpolation. For infinite fields take $b$ copies of the solution instead. Thus the same multiplier $b$ works for all dimensions and fields.


## 3. Testing a sum of words with partitions

A partition is a finite list of events whose projections sum to identity and annihilate each other in both orders. Events can recur across lists. A conflict between events requires mutual annihilation. We replace the equations by partitions and conflicts preserving normalized ranks of the original projections.

At first allow conjugacies $iji=k$ of involutions as well. For a commuting family of involutions use a partition indexed by sign assignments, with conflicts against inconsistent signs in the binary partitions of the variables. Multiplying a sign projection by the sum of the assignment partition on either side identifies it with the sum of the matching parts. Hence the variables commute and their joint signs are the given parts. A subset of the assignments is read by a binary partition in the same way. This permits signed products of commuting involutions, declared commutations and constant signs by omitting forbidden assignments. A zero event can also be forced by conflict with the sole part of a singleton partition. Conversely genuine commuting involutions split by products of their sign projections.

Clear denominators in each equation of Section 2 and write the difference as a sum of signed words. Double the sum and pad by cancelling pairs $I,-I$ to a common number $m=2^a$, $a\ge1$, of summands. Equalize word lengths with identities. Two is invertible throughout.

Introduce $a$ pairs of involutions $Z_j,F_j$, commuting except within each pair, where $F_j Z_j F_j=-Z_j$. They commute with the original variables. Let $E_s$ be the joint $Z$-sector indexed by a binary string $s$ and
$$
 Q=m^{-1}\sum_t F^t,\qquad F^t=\prod_j F_j^{t_j}.
$$
This is the joint positive sector of the flips. We have $F^t E_s F^t=E_{s+t}$ with binary addition.

For each word position introduce a controlled involution acting in sector $s$ by the signed letter at that position in word $w_s$. Require commutation with the $Z$'s. Use conflicts between its joint sector-and-sign events and the wrong sign of the prescribed original variable, exchanging signs for a negative letter. Thus on each sector the positive and negative parts are contained in the prescribed sign parts, giving equality there by summing. Different original letters need not commute. Put the entire sign of a summand on one letter.

The product $W$ of the controls in order equals $\sum_s E_s w_s$. Starting at $2Q-I$, successive conjugations by the controls in reverse order produce $2WQW^{-1}-I$. Impose a conflict between its positive event and $Q$. Equivalently
$$
 QWQ=QW^{-1}Q=0.
$$
Since $Q E_s Q=Q/m$ (average the translates of $E_s$), these equations give $(\sum_s w_s)Q=0$ and its reversed-word counterpart. Each word commutes with the sectors and $E_t Q E_t=E_t/m$. Sandwiching and summing over $t$ gives the two desired equations on the whole space. Conversely tensor an original solution with $m$ coordinates, taking the usual signs and flips on binary strings. Both conflicts follow, since inversion of a signed word in involutions is reversal. The same signs and flips serve the whole finite system.


## 4. Eliminating conjugacies

Here are the two doubling steps, following Slofstra. Other partitions, conflicts and commuting sign relations on the old variables are retained.

For each involution $x$ of the current system introduce involutions $y_x,z_x,w_x$ and one common involution $f$. Impose
$$
 x=y_x z_x=f w_x,\qquad [y_x,z_{x'}]=1,\qquad f y_x f=z_x
$$
with commuting factors in each defining product. Replace $aba=c$ by $w_a y_b w_a=z_c$. Conjugating this last relation by $f$ gives $w_a z_b w_a=y_c$, recovering $aba=c$ by multiplication and conjugation by $f$. Conversely duplicate all original operators diagonally and take
$$
 y_x=\operatorname{diag}(x,I),\quad z_x=\operatorname{diag}(I,x),
 \quad f=T(I,I),\quad w_x=T(x,x),\qquad
 T(g,h)=\begin{pmatrix}0&g\\h&0\end{pmatrix}.
$$
Every remaining conjugacy $iji=k$ has $j,k$ commuting.

For each such conjugacy impose the following triples of commuting involutions with product identity, using fresh $u_1,\ldots,u_7$ for each relation.
$$
 (i,u_1,u_2),\ (j,u_2,u_3),\ (u_3,u_4,u_5),\quad
 (i,u_5,u_6),\ (k,u_6,u_7),\ (u_1,u_4,u_7).
$$
They give $iji=u_1u_3u_5u_6=u_1u_4u_6=u_7u_6=k$. For the converse double the space once for all relations, duplicate the preceding operators diagonally and use in order
$$
 T(i,i),\ T(I,I),\ T(j,j),\ T(ji,ij),\
 \operatorname{diag}(jij,i),\
 \operatorname{diag}(jk,I),\
 \operatorname{diag}(j,k).
$$
Multiplying the first two entries of the six triples gives respectively $u_2,u_3,u_5,u_6,u_7,u_7$, using $iji=k$ and $jk=kj$. All are involutions, so each pair in a triple commutes. Section 3 now uses just partitions and conflicts. The total order of an extended model starting from dimension $d$ is $16bmd$. Its readout events have ranks $4bm h(S)$.

## 5. An undirected graph

Split long partitions into lists of at most three. In a list starting $p,q,\ldots$, replace the first two by a new part $s$ and use the two additional lists $(s,t)$ and $(p,q,t)$. This forces $s=p+q$ and $p,q$ are subprojections of $s$ on both sides. Conversely choose $s=p+q,t=I-s$. Include a free three-part partition and ensure each event occurs in some list by adding binary complements as necessary.

Construct the graph $H$ of unknown pairs. Give each list its own clique and each conflict its own edge, using distinct vertices for every occurrence. For each event with two or more occurrences, connect its occurrence vertices as the leaves of a tree of maximum degree three, otherwise disjoint from everything. Subdivide every tree edge into a path of even length at least the prescribed cycle bound and at least four. Designate each individual edge of the resulting trees as a two-part list, as well as designating the original list cliques of size one through three. Conflict edges by themselves are not designated. Each vertex is covered by a designated clique. The maximum degree is at most three. Color the occurrence cliques and conflict edges first and give the branch vertices arbitrary colors. Three colors suffice to extend along each subdivided path. Every cycle outside the original cliques must traverse such a path.

Take $G=\overline H$. Its partition into three cliques and independent triple give all three graph parameters in Section 1 by the Lovász sandwich bound.

A linear code is equivalent to assigning projections $P_v$ in dimension $c$ of ranks $r_v$, with mutual annihilation on edges of $H$. Indeed the image of each message under the encoder must have its full dimension and meet the sum of the interfering images trivially. Project onto that image killing all those neighbors. Conversely embed each message into its image, broadcast the sum and after subtracting known terms apply the projection.

For every designated clique $C$ the deficit $c-\sum_{v\in C}r_v$ is nonnegative and equals the rank of $I-\sum_{v\in C}P_v$. Let $\delta$ be the sum of those deficits. At zero, the projections alternate with their complements along each tree, so every occurrence of a given event carries the same projection. Conversely every model of the partitions and conflicts fills these trees and gives zero deficit. At $c=1$, minimizing $\delta$ is maximizing a strictly positive integer weighting of the message rates. We next verify that taking the closed cone before imposing $\delta=0$ preserves the intended answer.


## 6. Rank errors and an integer repair

For a finite code write $A_S$ for the rank at one chosen occurrence of $p_S$. There is an effectively computable integer $K$, independent of field and code, and a genuine rank vector $h$ over the same field such that
$$
 |A_S-h(S)|\le K\delta,\qquad |4A_{[n]}-c|\le K\delta.       \tag{2}
$$

Here are details of the uniform error bound. For matrices write $X\simeq Y$ if the rank of their difference is at most a constant times $\delta$. We use this only in a fixed finite sequence of algebraic inferences. An initial clique-sum error costs one, exact identities cost zero, sums and transitive steps add costs, and multiplying a difference on either side by any matrix does not increase cost. Thus products of approximately equal expressions add costs by telescoping. Scalars, including inverses of powers of two, cost nothing extra. All constants can be computed just by propagating these integer bounds.

The actual projections at chosen occurrences are idempotent. Along an edge of a tree the next projection agrees with the complement up to its deficit. All occurrence copies therefore agree under $\simeq$. The short lists and conflicts hold under $\simeq$ and recombining two parts uses only sums and products. For instance $ps\simeq p(I-t)\simeq p$ and $sp\simeq p$. Binary signs may always be written using one chosen projection and its exact complement. Joint sign identities follow by multiplying partition sums and deleting forbidden terms. All backward inferences of Sections 3 and 4 now hold under $\simeq$, since they are finite ring identities using only these operations. In particular there is no simultaneous diagonalization or stability theorem used in this direction. Either keep the flip averages as polynomials or substitute the joint positive event by multiplying the commuting sign expressions. Use word reversal for the inverse of a product of involutions.

The four parts for $e$ are approximately conjugate and sum approximately to identity. More explicitly, for projections $P_i$ approximately partitioning identity, form the addition map from the direct sum of their images and the reverse map with components $P_i$. Their compositions differ from the respective identities by ranks $O(\delta)$, the second estimate using each off-diagonal product. Hence their domain dimensions differ by $O(\delta)$. Conjugation by an involution preserves rank, giving the second estimate of (2).

Take $h$ from the actual singleton images. The rank of $(I-p_S)$ on their sum for $i\in S$ is $O(\delta)$ by the first equation of (1), giving $h(S)\le A_S+O(\delta)$. The right side of the second equation of (1) has image inside the sum, giving the converse. This proves (2). If explicit bounds are desired without selecting simplifications, enumerate finite proofs of the displayed polynomial identities as sums of left and right multiples of the defining differences in the free associative algebra over $\mathbb Z[1/2]$. The backward derivations prove these identities in the quotient itself, so enumeration terminates. Count expanded terms and use the dimension estimates above.

The rational face claim now follows. At zero deficit every finite code yields an arrangement. For a convergent sequence of finite conic combinations with deficit tending to zero, the same combinations of the approximants in (2) converge to the readout. The converse uses Section 4 and closure, since $0\le r_v\le c$ gives subsequential compactness at bounded broadcast cost. More explicitly approximate a normalized rank vector by convex combinations of actual normalized ranks and take the corresponding combinations of codes normalized to broadcast one.

To work on the whole cone take the vectors $b_T(S)=\mathbf 1_{S\cap T\ne\varnothing}$ for nonempty $T\subseteq[n]$. They are rank vectors of coordinate lines shared by the labels in $T$. They form an integral basis. Indeed the coefficients of a vector $z$ satisfy
$$
 \sum_{T\subseteq U}a_T=z([n])-z([n]\setminus U)
$$
with $a_\varnothing=z(\varnothing)=0$, so integer Möbius inversion gives the claim. For $z=A-h$ the coefficients have absolute value at most $2^{n+1}K\delta$. Consequently
$$
 L(c,r)=A+2^{n+1}K\delta\sum_T b_T
$$
is a genuine rank vector for every finite code by direct sums. It maps the closed cone into $R_n(k)$ by linearity and continuity. Conversely the zero-deficit face already gives every vector of $R_n(k)$ after scaling. This proves the theorem.

## 7. Consequences

**Positive weights on a fixed graph.** Even deciding whether every vector-linear code on one fixed undirected graph as above satisfies a supplied inequality
$$
 \sum_v w_v r_v\le t c
$$
with strictly positive integer weights and positive integer $t$ is co-recursively enumerable complete over each field of characteristic different from two.

For example, choose a computably enumerable complete set $J$ of positive integers. By the exact image conclusion in Section 1 there are three fixed integer forms $X,Y,Z$ with joint image the conic hull of
$$
 (1,j,j^2)\quad(j\ge1),\qquad (1,j,j^2-1)\quad(j\in J).
$$
Then $2nY-n^2 X-Z\le0$ holds exactly when $n\notin J$. The generator for $j=n$ in the second list is the only possible positive value on generators. A positive value is witnessed on the zero-deficit face, since that face has the same image. Subtract a sufficiently large multiple of $\delta$ to make all message coefficients strictly positive and the broadcast coefficient negative. This preserves the test and works with one integer polynomial in $n$ of degree at most two as multiplier, by dominating the absolute coefficients term by term. Strict violation on the closed cone already gives a finite violating code by linearity and continuity.

For the upper bound enumerate finite dimensions and test the polynomial projection equations with the specified ranks over the algebraic closure of the prime field of the given characteristic. These tests are effective by elimination. Any solution uses only a finite extension, and restricting scalars then extending to the given field scales all dimensions together. Conversely a solution over the given field implies consistency over the algebraic closure of the prime field. This also gives simultaneous validity over all characteristics other than two by dovetailing.

**Prescribed optimizing sets.** For each nonempty effectively closed convex $P\subset[0,1]^d$ there is a graph of the stated type and a positive integer weighting such that the set of optimal normalized message vectors, projected to $d$ designated coordinates and scaled by one positive integer, is exactly $P$. The weights and scaling are common to all the indicated fields. Indeed [Chen, Corollary 8](https://arxiv.org/abs/2612.24922) supplies a normalized rank cone with finitely many functional dependencies and marginal independences giving these coordinates up to integer scaling. Their violations are nonnegative integer linear forms on the rank cone. Minimize their sum applied to $L$, plus a sufficiently large positive multiple of $\delta$. The minimum is zero by the face result. All message coefficients in this minimization can be made negative, and on the minimizing face $L=A$ with total rank $1/4$. Multiply the supplied scaling by four.

The finite graph in the last assertion may depend on $P$. The fixed-graph assertions concern the exact images of cones and the comparison of weighted rates. None of these arguments requires a computable separation of positive gaps from zero. The characteristic restriction enters at the use of signed involutions.


## 8. Arbitrarily large girth and the sharp degree threshold

For **each odd $g=2l+1\ge3$** the same rate-cone conclusions hold with $H$ of maximum degree three and girth $g$, admitting a homomorphism to $C_g$ and containing an induced $C_g$. Thus for $g\ge5$ the side information graph has independence number two and
$$
 2\le\Theta(G)\le\vartheta(G)=1+\sec(\pi/g),
$$
arbitrarily close to two. The symmetric vector-linear broadcast rate is exactly $g/l$ over every field.

On any cycle of unknown pairs of length $2l+1$ one has
$$
 \sum_{i=0}^{2l} r_i\le l c .                                  \tag{3}
$$
Write $U_i$ for the message images and $d(U,V)=\dim(U+V)-\dim V$. This satisfies the directed triangle inequality since adjoining $U$ to $V+W$ increases dimension by at most $d(U,V)$ and $U+W\subseteq U+V+W$. Adjacent images are disjoint. Also $U_{2j+1}$ is disjoint from $U_{2j}+U_{2j+2}$. Hence
$$
 r_0=d(U_0,U_{2l})\le\sum_{j=0}^{l-1}d(U_{2j},U_{2j+2})
 \le\sum_{j=0}^{l-1}(c-r_{2j+1}-r_{2j+2}).
$$

In each designated triangle with vertices $a,b,d$, replace edge $ab$ by a path of length $2l-1$ with $2l-2$ new internal vertices. Designate the first $2l-2$ edges starting at $a$ as two-part lists. In the deficit replace the triangle term by the nonnegative slack in (3) on the resulting cycle. At zero deficit the successive internal vertices alternate between the complement of $P_a$ and $P_a$, ending with $P_a$ when there are internal vertices. Thus the final edge restores mutual annihilation with $P_b$. The internal messages contribute $(l-1)c$, so the cycle equality restores the old three-part sum. The same alternating extension works in the forward direction.

For (2) with the new deficit, the last copy differs from $P_a$ by rank $O(\delta)$ and the internal rank sum differs from $(l-1)c$ by $O(\delta)$. The three projections now have off-diagonal products of ranks $O(\delta)$ and rank sum $c+O(\delta)$. Their sum differs from identity by rank $O(\delta)$. Indeed for the addition map $B$ of their images and the reverse map $C$ of Section 6, $CB$ differs from identity by rank $O(\delta)$. On its fixed subspace $B$ is injective and $BC$ fixes the image, of codimension $O(\delta)$. This recovers every needed ring relation. Every vertex still occurs with positive coefficient in the sum of the designated left sides. All error and positive-weight arguments therefore carry over.


Take the paths in the occurrence trees of Section 5 even and longer than $2g$. This gives the girth and an induced $g$-cycle. Map each new cycle to $C_g$ in order, map any remaining original disjoint edges to edges, and choose arbitrary images of branch vertices and remaining unassigned occurrence vertices. Paths extend since a walk of any specified length at least $2g$ joins any two vertices of the odd cycle, using a circuit if necessary to adjust parity and backtracking for the rest.

Put $a=\cos(\pi/g)$. Unit vectors at angles $2\pi l j/g$ in a plane have inner product $-a$ between consecutive vertices. Append a common coordinate $\sqrt a$ and normalize. Pull back by the homomorphism. The last axis gives the Lovász upper bound $(1+a)/a$. With $D$ the cycle adjacency matrix, $(I+D/(2a))/g$ is a positive semidefinite matrix of trace one by the Fourier eigenvalues $2\cos(2\pi j/g)$. Its zero entries on edges of the complementary graph and sum of entries $1+1/a$ certify the reverse bound on the induced subgraph. For equal message lengths use the $g$ cyclic translates of an independent $l$-set in $C_g$. Pull each set back and broadcast the sum of one fresh symbol per member. Each vertex receives $l$ symbols in $g$ transmissions. Inequality (3) gives optimality.

**Two missing neighbors.** In this case the normalized rate region over every field is the stable set polytope of $H$. Impose the box bounds, edge inequalities and (3) for each odd cycle, with $c=1$. These are necessary and their integral solutions are achievable by a single sum. To see integrality, work on one path or cycle component. On fractional coordinates the tight edges form alternating paths, isolated vertices or an even cycle, unless the entire component is a tight odd cycle. The latter would be all halves, excluded by (3). No tight edge connects a fractional and an integral coordinate. Every alternating component permits a small two-sided variation, and an even-order component preserves the sum. If an odd-cycle sum is tight and there are two odd-order paths, combine their variations to preserve the sum. If there is just one odd-order path and no even-order components, the total cannot be integral, since the sum of that path is an integer plus a strictly fractional value. Isolated vertices count as paths of order one. Thus all vertices are integral. Concatenation gives the polytope. In particular weighted comparisons are decidable here, making three the sharp maximum number of missing neighbors for the undecidability above.

