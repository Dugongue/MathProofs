# Every effectively closed convex set as the whole optimal rate set of an undirected graph

## 1. Results

In single-unicast index coding there is one independent vector message per receiver. A receiver knows the other messages at its neighbors in an undirected graph $G$ and must recover its own from this information and a common linear broadcast. Over a field $k$ let $B_k(G)$ be the closure of the rate vectors $(r_v/c)_v$, where $r_v\ge0$ are the message lengths and $c>0$ is the broadcast length. These lengths are integers. Direct sums give convexity after closure. Write
$$
 F_k(G)=\operatorname{argmax}_{x\in B_k(G)} \sum_v x_v .
$$
There are no weights. We include all vertices in the rate vector.

**Theorem 1.** Given any nonempty convex co-c.e. closed set $P\subseteq[0,1]^d$ and any odd $g=2l+1\ge3$, one can effectively construct a single finite graph $G$, a rational affine map $J$ and a positive integer $b$ such that simultaneously over **every field of characteristic different from two**
$$
 F_k(G)=J(P),\qquad b\,J(z)_{v_i}=z_i\quad(1\le i\le d).
$$
The $v_i$ are designated vertices. Every auxiliary rate is uniquely determined by the designated rates. The graph $H=\overline G$ of unknown pairs has maximum degree three and girth $g$. It contains an induced $g$-cycle and maps homomorphically to it. A supplied partition of $H$ into induced cycles certifies the optimal sum as the integer
$$
 T=\sum_C\lfloor |C|/2\rfloor .
$$
For equal message lengths the minimum broadcast length per message symbol is $g/l$, attained over every field.

Here co-c.e. closed means that the relative open complement is enumerated by rational open boxes. This allows lower-dimensional sets and singletons. The optimum refers to the closed region. For instance one can prescribe a singleton with an irrational coordinate, ruling out all finite optimizers.

**Theorem 2.** For each $d,g$ there is even **one fixed graph** with this cycle certificate and a fixed coordinate readout, on whose sum-optimal set imposing one further rational supporting equality produces all the sets in Theorem 1 up to rational affine isomorphism. The equality depends effectively on the input index. The whole selected face has this description.

Already in affine dimension two, with the integer certificate for the unweighted sum, each of the following questions about $F_k(G)$ is $\Pi^1_1$-complete.

* Are there at most countably many extreme points?
* Is every extreme point rational?

The hardness instances are the same over all the indicated fields and every extreme point on those instances is exposed. The same two complexities hold on the fixed graph for $d=2$ when the further supporting equality is the input, with nonempty two-dimensional faces promised.

We first give a representation theorem for rational constraints on subspace ranks. The external input passing from ranks to effective convex sets is [Ruiyang Chen, *Universal linear images of entropy and rank cones*, Corollary 8](https://arxiv.org/pdf/2612.24922). We develop the involution and cycle methods of *All linear rank cones from undirected index coding with three unknown neighbors* and *Undecidable sum capacity with three unknown neighbors and prescribed odd girth*. Simply projecting a face would leave its dimension and extreme points uncontrolled. We hide intermediate ranks and force the remaining sign distributions using dimension comparisons whose own rates are rigid.

## 2. Partitions and limits

An event is an idempotent matrix. A partition is a list of mutually annihilating events with sum identity. A conflict imposes both zero products. Events can recur across lists. Within a corner with identity $p$, partitions become ordinary partitions by adjoining $I-p$, defined by a binary partition. Sums of mutually annihilating parts can be named by using a common complement in two partitions. No inner product is required.

We use sequences in dimensions $D>0$, identifying matrices that differ by rank $o(D)$. Equivalently use the quotient of the product by this two-sided ideal. Fixed polynomial identities can be combined there. Ranks divided by $D$ agree up to $o(1)$ for equivalent representatives. Pass to subsequences for finitely many normalized ranks. Constant sequences allow exact calculations too.

A quotient idempotent has idempotent lifts. Restrict a representative $A$ to the invariant kernel of $A^2-A$ and extend by zero on a complement. Mutually annihilating idempotents have additive ranks in the limit. Indeed for any finite graph of conflicts, use idempotent lifts and shrink each image by intersecting it with all its neighbors' kernels. This costs $o(D)$ dimensions per vertex. Project the original image onto the smaller one after applying the original projection. The new lifts annihilate neighbors exactly. A partition can be lifted exactly by adding the remaining small complementary idempotent to one part. Ranks of subevents are monotone, since if $pq=qp=p$ then $q-p$ is a disjoint idempotent. A subevent of the same limiting rank is equal in the quotient. The same rank estimates hold for rectangular maps between boundedly many copies. An inverse pair modulo the ideal between projected spaces forces equality of limiting dimensions, by bounding each identity rank by the dimension of the other space up to $o(D)$.

## 3. Rigid dimension comparison

For disjoint events $p,q$ impose equal ranks as follows. In the corner $p+q$ use a three by three magic square of binary signs. Each sign is an involution represented by the difference of the two parts of a binary partition. Impose commuting rows and columns with product $+I$ except in the last column, with product $-I$ (the identity here is the corner identity). Use one partition into allowed joint assignments per line with conflicts against inconsistent signs. Multiplying the joint sum on either side by a binary part identifies that part with the sum of the agreeing assignments. Conversely commuting signs give these joint parts by products of $(I\pm x)/2$. Use $p,q$ for the first sign.

Writing the top left two by two as $A,B$ above $C,D'$, the last entry is both $ACBD'$ and $-ABCD'$. Thus $CB=-BC$. Also $AC$ and $BD'$ commute, giving $AD'=-D'A$ by the row and column commutations. The two anticommuting pairs commute across pairs. Each of the nine signs therefore has equally large eigenspaces. Indeed each is up to sign a nonempty product of distinct generators and conjugating by a partner flips it. This proof works in the quotient. Each line's four allowed assignments have equal limiting ranks, since the three sign marginals are balanced and the third sign is the signed product of the other two. These are equations on real dimensions, also in positive characteristic. This forces equality of the ranks of $p,q$ and fixes all added ranks. Conversely for equal even ranks take the diagonal sign and the swap on each of two binary factors, assigning the first pair to $A,D'$ and the second to $B,C$, with a multiplicity space. The rows and columns then complete the square. Change basis to match the prescribed splitting. The zero corner is harmless.

In a principal block let $e_1,\ldots,e_s$ be events. Impose any finite list of rational linear equations between their dimensions and the principal block dimension, clearing denominators. For each occurrence of a summand on either side of each equation reserve a fresh block of the same dimension as the principal one. Partition the whole space into all these blocks and the principal block, comparing each spare block to the principal one by the square. Use at least one spare block. In each spare block make a binary splitting and compare its first part to the indicated event in the principal block, or to that whole block. Name the sum on each side and compare the two disjoint sums by another square. Empty sums are zero. This realizes the equations. Every new rate is a fixed rational linear combination of the original dimensions and block dimension divided by total dimension. If the original normalized rates are affine in some parameters, the same holds throughout, with a fixed rescaling by the number of blocks.

Conversely suppose the equations hold only in the limit. Lift individual events and take spare blocks exactly equal to the principal one, copying the ranks. Double everything to ensure even dimensions. When comparing two disjoint sums of almost equal ranks, shrink the larger by the even difference just for constructing that square. Use the resulting square in the quotient, where the shrunken part and its original are equal. All partitions hold there. This justifies the extension for limits without exact dimension assumptions on approximants.

## 4. Concealing a subspace arrangement

Let $R$ be the normalized closed rank region on $n$ labels, the closure of
$$
 h(S)=\dim\sum_{i\in S}U_i\,/\,\dim V,\qquad V=\sum_{i=1}^n U_i\ne0.
$$
It equals the total-rank-one section of the closed rank cone by direct sums and normalization. Consider finitely many rational affine equalities in $h$ and output parameters $z\in[0,1]^d$. We seek precisely the possible $z$, with no auxiliary rates depending on the choice of $h$ above $z$.

First use polynomial equations in involutions over $\mathbb Z[1/2]$, imposing also each reversed equation (reverse products fixing named involutions). Idempotents can be named by signs $2p-I$. Use a partition into four idempotents of which the first, $e$, is conjugate to each other by an involution. In its corner use idempotents $p_S$ for nonempty sets with $p_{[n]}=e$, and output idempotents $q_i$. Require
$$
 p_S p_{\{j\}}=p_{\{j\}}\ (j\in S),\qquad
 p_S=\sum_{j\in S} p_{\{j\}}X_{Sj}.
$$
Here and throughout this section a matrix variable in the corner stands for $euv e$ with fresh involutions $u,v$. The reversed variable is $evu e$.

Require the affine equalities as homogeneous integer rank equations on the $p_S,q_i,e$, using the rank of $e$ for the constant one. To equate two sums of ranks, form the corresponding diagonal arrays $P,Q$ of projections with repetitions. Use rectangular arrays of matrix variables to impose
$$
 L=QLP,\qquad M=PMQ,\qquad ML=P,\quad LM=Q.
$$
Pad empty sides with zero. These are polynomial equations entry by entry. The arrays are formal expressions and their entries never need to be events.


In any quotient solution $e$ has limiting rate $1/4$. Lift $e$ and the corner idempotents in that corner using Section 2. Let $U_j$ be the images of the singleton lifts. On their sum for $j\in S$ the rank of $I-p_S$ is $o(D)$ by the first equations. The right side of the sum equation has image in that sum, giving the reverse dimension bound. Thus the ranks differ from the actual sum dimensions by $o(D)$. In particular the singleton images span all but $o(D)$ of the corner. Normalizing by their span, taking limits and using the rectangular identities recovers $h\in R$ satisfying the equalities with $z_i$ equal to four times the limiting rate of $q_i$.

Conversely take approximating arrangements and use four copies of their span, the first for $e$. The swaps supply the conjugacies. Choose a symmetric nondegenerate form on the span with every required sum nondegenerate. This is possible over an infinite field because each restricted Gram determinant as a polynomial in the symmetric entries is nonzero by extending a basis. Over a finite field work first over a sufficiently large finite extension by the same nonvanishing argument, then restrict scalars on all matrices at the end. This multiplies every dimension by the same factor. Take orthogonal idempotents for the sums relative to this form, and choose the $q_i$ to be orthogonal idempotents of ranks approximating $z_i\dim V$ with relative errors tending to zero. One may repeat arrangements first to make dimensions grow. Diagonalization of the form permits these choices.

The sum equations use a linear section of addition on the given sum. For each rectangular pair match subspaces of the smaller dimension by inverse maps and extend by zero on complements within the two images, precomposing with the domain projections. The inverse identities miss by rank $o(D)$. Reversed equations hold to the same precision by taking adjoints, with transpose of the arrays. To realize any required corner matrix $X$ and its adjoint in reverse, take $u$ interchanging the first two copies and fixing the rest. Put
$$
 T_0=\begin{pmatrix}0&X^*\\X&0\end{pmatrix},\qquad
 v=\begin{pmatrix}T_0&I\\I-T_0^2&-T_0\end{pmatrix}.
$$
Then $v^2=I$ and the compressions in the two orders give $X,X^*$. This establishes the forward construction including reversals.

Now replace **every** original involution $x$ except the output signs $2q_i-I$ by a word $a_x b_x$ in two new signs. Keep the substituted equation $x^2=I$ and all other equations. In the forward construction double all matrices and use
$$
 a_x=\begin{pmatrix}0&x\\x&0\end{pmatrix},\qquad
 b_x=\begin{pmatrix}0&I\\I&0\end{pmatrix}.
$$
They commute and multiply to the duplicated $x$ in both orders, preserving reversed equations. Both signs have positive rate $1/2$. In the backward direction the substituted polynomial identities suffice. Thus the only original single-sign rates needed by this new system in the forward construction are $1/2$ and $z_i/4$. In particular no joint sign of $a_x,b_x$ may be requested just to recover $x$. It would reveal the concealed rank.

## 5. From equations to partitions without revealing joint ranks

We give the construction in detail because recording even one unintended joint rank could enlarge the final face. At this stage the requirement on added sign distributions is only that **one forward realization** has rates given by known rational affine functions of $z$. Section 3 will enforce these values in every realization.

Clear dyadic denominators and express each zero equation as a sum of signed words. Double and pad with cancelling terms to a common number $m=2^a\ge2$ of words. Pad word lengths by identities, retaining at least one letter. Introduce $a$ pairs of signs $Z_j,F_j$ commuting across pairs and with all input signs. Within each pair impose $F_jZ_jF_j=-Z_j$. For the moment allow conjugacies $iji=k$ between involutions. Negated signs exchange the binary parts.

Use the full joint partition $E_s$ of the $Z$'s indexed by binary strings and the full joint partition of the $F$'s, whose all-positive part is
$$
 Q=m^{-1}\sum_t F^t,\qquad F^t=\prod_j F_j^{t_j}.
$$
Enforce commutations between different families only by pair partitions. For each word position take a controlled sign with a joint partition with the $Z$'s. In sector $s$ require its signs to agree with the indicated signed input letter in word $w_s$, by conflicts against the wrong signs. Use the constant sign for identities and incorporate the word sign into one letter. These requirements specify the two parts in each sector by multiplication with $E_s$, as the input letter commutes with $E_s$. For the product $W$ of the controls in order this gives $W=\sum_s E_s w_s$.

Starting with $2Q-I$, conjugate successively by the controls in reverse order to obtain $2WQW^{-1}-I$. Impose a conflict between its positive part and $Q$. Equivalently $QWQ=QW^{-1}Q=0$. The flips translate the sectors, so $QE_sQ=Q/m$ by averaging translates. Also $E_tQE_t=E_t/m$ since every nonidentity flip moves the sector. Hence $(\sum_s w_s)Q=0$ and similarly for reversed words. Sandwich with each $E_t$ and sum to obtain both word equations. This argument holds in the quotient.


Conversely tensor by the $m$ binary string positions with ordinary signs and flips. Each joint sector distribution is uniform, each required pair distribution across independent factors is a product with a fixed sign distribution, and each sector of a controlled sign has assignment rates $1/m$ times the signed input distribution on that sector. An intermediate conjugate of $2Q-I$ has positive rate $1/m$. Thus all rates so far are rational affine in $z$. The conflict holds in the quotient by both word equations.

We remove conjugacies by the two doublings of [Slofstra, Section 4](https://arxiv.org/pdf/1703.08618), checking the added rates. Keep all old partitions and conflicts. For every sign $x$ used in conjugacies introduce signs $y_x,z_x,w_x$ and use a common sign $f$. Impose
$$
 x=y_xz_x=fw_x,\qquad [y_x,z_u]=1,\qquad fy_xf=z_x
$$
for all indicated indices, with commuting factors in each defining product. Here brackets denote group commutators. Replace $aba=c$ by $w_a y_b w_a=z_c$. Conjugating this relation by $f$ gives $w_a z_b w_a=y_c$, hence the original conjugacy by multiplication. Conversely duplicate old matrices diagonally and set
$$
 y_x=\operatorname{diag}(x,I),\quad z_x=\operatorname{diag}(I,x),\quad
 f=T(I,I),\quad w_x=T(x,x),
$$
where $T(r,s)$ has zero diagonal and off-diagonal blocks $r,s$ in that order. The only pair distributions needed between $y_x,z_u$ come from disjoint active blocks, so are determined by their separate input rates. Both $f,w_x$ are balanced. A commuting triple of signs with product identity has all four joint rates determined affinely by its three positive rates, by the same binary marginal equations as in Section 3.

Every remaining conjugacy $iji=k$ has $j,k$ commuting with prescribed forward joint rates from disjoint blocks. Impose six commuting triples with product identity
$$
 (i,u_1,u_2),\ (j,u_2,u_3),\ (u_3,u_4,u_5),\
 (i,u_5,u_6),\ (k,u_6,u_7),\ (u_1,u_4,u_7).
$$
They imply $iji=u_1u_3u_5u_6=u_1u_4u_6=u_7u_6=k$. Double once more, duplicating earlier operators and taking in order
$$
 T(i,i),\ T(I,I),\ T(j,j),\ T(ji,ij),\
 \operatorname{diag}(jij,i),\ \operatorname{diag}(jk,I),\ \operatorname{diag}(j,k).
$$
In each triple the first two multiply to the third by $iji=k$ and $jk=kj$. All entries are involutions. The first four new signs are balanced, the fifth has the rates of $i$, the sixth uses just the joint distribution of $j,k$, and the last takes their average marginal. Hence every triple distribution has the required affine form. Additional bare commutations use pair partitions. This accounts for all added event rates.

Finally translate the required commuting assignments into partitions and conflicts as in Section 3. Assignment parts, binary signs (meaning their two parts), constant events and their complements exhaust the events. For every event impose the affine rate just calculated, substituting four times the principal positive output rates for $z$. These are homogeneous rational equations after multiplying by principal dimension. Apply Section 3 once. There is no recursion because all parts of the comparing squares have forced rates.

We have proved that the full set of limiting event rates of quotient solutions is a rational affine copy of the prescribed output set. Indeed any solution restricts to the principal corner of fixed positive limiting proportion. Exact lifts of the block partition identify that corner with a matrix sequence, and the preceding implications recover Section 4. Conversely every allowed output has the forward realization, with all comparisons possible modulo negligible ranks. If there are $b_0$ blocks including the principal one, one reads $z_i$ by multiplying an individual event rate by $4b_0$.

## 6. The unweighted graph

Convert all partitions to triples. Force a zero event by self-conflict, and pad short lists by zeros. In a longer list starting with $p,q$ replace them by $s$ and add $(s,t,0)$ and $(p,q,t)$. Then $s=p+q$, and disjointness from $s$ implies disjointness from both parts. All new rates are forced sums or complements. Require at least one triple, using $(I,0,0)$ if needed.

A linear code is equivalent to assigning idempotents $P_v$ of rank $r_v$ in dimension $c$ with conflicts on $H$. Indeed each message image under the encoder has full dimension and meets the sum of its unknown neighbors' images trivially, to avoid indistinguishable inputs. Project onto the image killing those neighbors. Conversely broadcast a sum of embeddings into the images and decode by projection after subtracting the known terms.

An edge gives a rank sum at most $c$. For a cycle of length $2l+1$ write $U_i$ for the images starting at zero. The directed distance $d(U,V)=\dim(U+V)-\dim V$ satisfies the triangle inequality by submodularity. Then
$$
 r_0=d(U_0,U_{2l})\le\sum_{j=0}^{l-1} d(U_{2j},U_{2j+2})
 \le\sum_{j=0}^{l-1}(c-r_{2j+1}-r_{2j+2})
$$
since $U_{2j+1}$ meets the sum of its two neighbors trivially. This proves the cycle bound used in $T$, with even cycles handled by pairing.

For each event $p$ take two long even cycles labeled alternately $p,I-p$. Use fresh positions for all connections. Link a positive position of each cycle to a negative position of the other, in both directions using undirected edges. For each conflict and every pair in each triple join the corresponding positive positions, using distinct cycles for same-event edges. For each triple $(p,q,r)$ add a fresh $g$-cycle labeled
$$
 (p,I-p)^{l-1},\ p,\ q,\ r
$$
and join each of its vertices to an even-cycle position with complementary label. All added connections form a matching. Choose distances between successive used positions on each even cycle larger than $2g$, with the appropriate parities. This is possible by choosing length freely, including the closing segment. Every cycle outside the indicated partition traverses such a long segment. All partition cycles are induced and degrees are at most three.

Map the odd cycles to $C_g$ in order. The matching endpoints on the even cycles can be mapped independently for each matching edge so its images are adjacent. Extend along the intervening segments since one can walk between any two vertices of $C_g$ in any specified length above $2g$, traversing an odd circuit if necessary to adjust parity and backtracking for the rest. Pull back the $g$ translates of a maximum independent set on $C_g$. Broadcasting one sum of fresh symbols for each gives $l$ symbols per receiver in $g$ transmissions. The induced cycle bound proves optimality.

At limiting total rate $T$ each even-cycle edge saturates, since edge slacks sum to twice the cycle deficit. Thus the idempotents alternate with complements in the quotient. The two links between the two copies force both subevent inclusions and hence agreement. The positive positions impose the specified conflicts. Each odd-cycle projection is a subevent of its label by its matching edge. The sum of the label rates is
$$
 (l-1)+\operatorname{rate}(p)+\operatorname{rate}(q)+\operatorname{rate}(r)\le l
$$
by the imposed pair conflicts. Equality throughout forces a partition in the quotient and each odd-cycle projection equals its label there. Thus all vertex rates are fixed by the event rates. Conversely quotient solutions assign the indicated labels everywhere. Lift the graph conflicts exactly by Section 2 to obtain a sequence of actual codes with the required limiting rates and sum $T$. The full optimal rate set is therefore rationally affinely isomorphic to the output set whenever that set is nonempty.

By Chen's Corollary 8, for the input $P$ there are finitely many rank labels and homogeneous linear equations (functional dependencies and marginal independences) such that at total rank one the possible designated singleton ranks are exactly $P/C_*$ for an effective positive integer $C_*$. Take the additional equations $z_i=C_*h(\{Y_i\})$. Sections 4–6 now prove Theorem 1 with $b=4b_0$.

## 7. One graph and the geometry of extreme points

Enumerate all relatively co-c.e. closed subsets $K_i$ of the $d$-cube by machines listing boxes, allowing empty sets. Put $t_i=2^{-i-1}$. Form the compact set
$$
 A=(\{(0,0)\}\times [0,1]^d)\ \cup\
 \bigcup_{i\ge0}\{(t_i,t_i^2,x):x\in K_i\}.
$$
It is co-c.e. closed. At stage $s$ use the closed remainders after the first $s$ steps for $i<s$, together with the entire box $[0,2^{-s}]^2\times[0,1]^d$ for the tail. These nested finite unions of rational polytopes have intersection $A$. Their convex hulls decrease to $\operatorname{conv} A$ by compactness of the space of convex combinations of at most $d+3$ points. Thus this convex hull is co-c.e. closed. Apply Theorem 1 once. On the recovered coordinates $(u,v,y)$ the supporting condition
$$
 v-2t_i u+t_i^2=0
$$
selects exactly the copy of $\operatorname{conv}K_i$ because its slack on each generator is the squared difference of the tags. This uses the parabolic marking idea in Chen's Theorem 7. The same fixed readout of $y$ recovers the selected point at every index. For nonempty convex $K_i$ this proves the first assertion of Theorem 2.


For completeness we give the complexity argument. Reduce well-foundedness of recursive trees on the natural numbers, the standard $\Pi^1_1$-complete problem. This normal form follows by expressing the complement as existence of a real with arithmetical tests, Skolemizing the number quantifiers into further functions coded in the real, and testing the resulting universal recursive conditions on finite oracle prefixes. Reject a prefix when some test of index below its length fails within that many steps using just the prefix. Infinite accepted paths are exactly full witnesses.

For a tree containing the empty node, take all infinite bit streams parsed into successive blocks
$$
 0^{n_1}1b_1,\quad 0^{n_2}1b_2,\quad\ldots
$$
where every completed prefix of the $n$'s is a tree node and every $b_j$ is an arbitrary bit. Allow a tail of zeros. This is effectively closed because every violation occurs on a finite prefix. Map bits to ternary digits zero and two, obtaining a compact subset of the unit interval. Adjoin $0,1/2,1$ and take the convex hull of the points $(t,t^2)$ for $t$ in the resulting set. This is uniformly co-c.e. closed. For example take the surviving ternary prefix intervals with the three extra points, cover the parabolic pieces by rational bounding rectangles of shrinking diameter, intersect successive outer covers and take convex hulls as above.

This planar set has dimension two. Its extreme points are exactly the listed parabolic points, all exposed by tangents, since every other point is a nontrivial finite convex combination. A well-founded tree gives only countably many eventually zero streams, all yielding rational numbers. An infinite branch gives continuum many distinct points by the free bits. The rational affine maps and rational inverses on the images preserve both properties and exposure. This proves hardness in both versions of the theorem.

For the upper bounds, $B_k(G)$ has a uniformly enumerable dense sequence of rational points for each fixed characteristic. Enumerate finite idempotent assignments over finite extensions of the prime field, using the conflict test. Existence with specified dimensions and ranks over any field of that characteristic implies existence over the algebraic closure of the prime field by the polynomial minor conditions and the Nullstellensatz. The finitely many entries lie in a finite extension. Conversely restriction of scalars followed by extension to $k$ preserves normalized rates. Thus distance from a rational point to the compact rate region and the maximum sum are computable with the halting oracle, by testing strict bounds on the dense sequence.

In particular the optimal set, also with any specified rational slice, has an arithmetically given closed description by enumerated open complement relative to the halting oracle. The nonextreme points in it are a countable union of compact sets, the midpoints of pairs in it at distance at least $1/j$ for positive integers $j$. These compact sets have uniformly arithmetical closed descriptions too, since disjointness from a closed rational box can be tested by finite open subcovers on the compact product cube. Consequently extreme points form a uniformly arithmetically presented $G_\delta$ set. Existence of a nonrational member is analytic. Uncountability is also analytic. A witness is a binary tree of nested closed rational boxes shrinking to points, with disjoint siblings in the interior of their parent, each level inside the first that many open conditions. Such a tree exists in an uncountable $G_\delta$ by discarding the countable union of basic open sets' intersections with it that are countable, then splitting about two remaining points at each step. Conversely the branches give distinct members. All box tests are arithmetical. This gives both upper bounds and completes the proof.

