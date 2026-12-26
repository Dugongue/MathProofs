# Projective rank and fractional Haemers bounds of every algebraic degree

## 1. Results

For $d\ge2$ let $\beta$ be the real root greater than one of
$$
 z^d=z^{d-1}+\cdots+z+1 .
$$

**Theorem.** One can effectively construct a finite simple graph $G$ and an integer $N$ with
$$
 \xi_f(G)=\mathcal H_f(\overline G;k)
 =\inf_F\mathcal H_f(\overline G;F)=N-1/\beta
$$
for every field $k$ of characteristic different from two. The infimum ranges over all fields. Here $\xi_f$ is complex projective rank. Real projective rank has the same value. There is also a graph whose projective packing number equals $J+1/\beta$ for an integer $J$. These values have algebraic degree exactly $d$. None of these optima is attained in finite dimension.

In particular this answers the [question on irrational projective rank, Chapter 4](https://www.aimath.org/~hogben/kp-thesis-master.pdf#page=87). By the complement theorem of [Hogben, Palmowski, Roberson and Severini](https://arxiv.org/abs/1502.00016) the fractional minimum positive semidefinite rank also takes these irrational projective rank values. The result provides irrational examples for the attainment question of [Bukh and Cox, Section 6](https://arxiv.org/abs/1802.00476). Nonattainment by itself does not imply irrationality.

There are two ingredients. A finite list of matrix equations makes a sequence of ranks satisfy a backwards linear recurrence. Errors in the equations are allowed and we prove a **linear** bound on the displacement of the desired rate. This is what lets a finite graph enforce the optimum. Separately, a graph construction converts a sum of unrestricted ranks to an equal-rank problem by an exact affine formula. It applies even to idempotents with no self-adjointness condition.

## 2. From packing to equal ranks

In the orthogonal model assign orthogonal projections on a common real or complex space of dimension $m>0$ to the vertices of a graph $H$, with zero products on edges. In the algebraic model over a field assign arbitrary idempotents with both products zero on edges. In either model let $s(H)$ be the supremum of the sum of their ranks divided by $m$, permitting zero ranks. Write $u(H)$ for the infimum of ambient dimension divided by common rank when all ranks are equal and positive.

In the complex orthogonal model these are the projective packing number and projective rank. In the algebraic model $u(H)=\mathcal H_f(\overline H;k)$. Indeed write each rank-$r$ idempotent as $U_iV_i$ with $V_iU_i=I_r$. The edge conditions are $V_iU_j=0$ in both orders. Stacking the rows and columns gives a block matrix fitting $\overline H$ of rank at most the ambient dimension. Conversely factor any fitting block matrix of rank $m$ with identity diagonal blocks through dimension $m$ to recover the idempotents.

**Layer lemma.** Let $H$ have $n\ge1$ vertices. For any $L\ge n$ form a graph $G$ with a clique of $L$ anchors and vertices $(i,l)$ indexed by vertices of $H$ and layers $1\le l\le L$. Each $(i,l)$ is adjacent to all anchors except $l$. Each layer induces $H$. Between different layers join exactly the vertices with different first indices. In each model separately,
$$
 u(G)=L+n-s(H).
$$

For the upper bound take a packing in dimension $m$ with individual ranks $r_i$. Use $L$ copies of the ambient space as anchors and a separate private summand of dimension $m-r_i$ for each $i$. At $(i,l)$ use the original idempotent in layer $l$ together with identity on the private summand for $i$. This has rank $m$ and obeys every conflict.

Conversely take an assignment of common rank $m$ in dimension $Lm+f$. Decompose by the anchors and the complementary idempotent $I$ minus their sum. Each $(i,l)$ uses only anchor $l$ and the remaining $f$-space. In the orthogonal model project each assigned space onto the remaining space. In any selection with all indices $i$ distinct and all layers distinct these projected spaces are orthogonal, since the anchor components were orthogonal already. Partition the $nL$ positions into $L$ such selections by $l-i$ modulo $L$. Thus the sum of projected dimensions is at most $Lf$. Intersecting the assigned spaces with their respective anchors costs just these dimensions. Some layer retains total dimension at least $nm-f$ inside its anchor, giving the bound.

For the algebraic model factor each assigned idempotent as above. Let $M$ be the block matrix of all products $V_{i,l}^{F} U_{j,k}^{F}$ of the components through the remaining space $F$. Its rank is at most $f$ and its blocks vanish if both indices differ. The following elimination keeps decoder rows unchanged at first.

Whenever the row space has a nonzero subspace $T$ supported on column blocks with a single first index $i$, restrict the input at each $(i,k)$ to the annihilator of the corresponding restriction of $T$. Use bases of these smaller input spaces to update the matrix. The total input dimension lost is at most $L\dim T$, and the matrix rank drops by at least $\dim T$ because all rows in $T$ disappear. Continue until no such subspace exists. Write $r$ for the final rank. The total cost so far is at most $L(f-r)$.

For each fixed $i$ deleting the columns with index $i$ is now injective on the row space. Under this deletion the row groups $(i,l)$ for different $l$ have disjoint supports, by the zero pattern. Thus the sum of the row group ranks for this $i$ is at most $r$. In each decoder retain the linear combinations of its rows annihilating the entire remaining matrix of products in that row group. The total decoder dimension lost is at most $nr$. All remaining products through $F$ vanish.

On a retained input subspace of dimension $m-a$ and a retained decoder subspace of dimension $m-b$ at the same position, the pairing through the anchor now equals the ordinary evaluation pairing by $V_{i,l}U_{i,l}=I_m$. It has rank at least $m-a-b$. Select dual bases on a nondegenerate subpair of its rank. Across any edge inside the layer the anchor products are zero because the full and remaining-space products both vanish. Thus each layer supplies a packing inside its anchor. The total loss is at most $L(f-r)+nr\le Lf$. Again some layer retains at least $nm-f$, proving the lemma.


## 3. The recurrence

Let $A$ be the $d$ by $d$ matrix with first row all ones, subdiagonal ones and remaining entries zero. Its characteristic polynomial is $p(z)=z^d-z^{d-1}-\cdots-1$. The unique positive root $\beta>1$ satisfies $\sum_{i=1}^d\beta^{-i}=1$. All other roots have modulus less than one. Indeed
$$
 (z-1)p(z)=z^{d+1}-2z^d+1 .
$$
On a circle of radius $r>1$ sufficiently close to one we have $2r^d>r^{d+1}+1$ by differentiation at one. Rouché's theorem puts exactly $d$ zeros of the displayed product inside, and its only unit-circle zero is one by equality in the triangle inequality. Thus $\beta$ is simple and any monic integral factor of $p$ missing $\beta$ would have nonzero constant term of absolute value less than one if nonconstant. Gauss's lemma gives irreducibility. In particular the roots are distinct. The positive right eigenvector normalized to sum one is
$$
 v=(\beta^{-1},\beta^{-2},\ldots,\beta^{-d})^t.
$$

We will use the following estimate. For bounded real column vectors $a(h)$ indexed by integers $h\ge0$, assume
$$
 \|a(h)-Aa(h+1)\|_\infty\le C(h+1)\eta,\qquad
 \left|\sum_i a_i(0)-D\right|\le C\eta.
 \tag{1}
$$
Then $|a_1(0)-D/\beta|\le C'\eta$ for an effective constant depending only on $A,C$. Indeed apply each nonprincipal left eigenvector $w$ of eigenvalue $\lambda$. Iteration bounds $|wa(0)|$ by $C\|w\|_1\eta/(1-|\lambda|)^2$, since the terminal term tends to zero. These rows together with the row of ones give an invertible system, since the nonprincipal rows annihilate $v$. This proves the estimate. All constants can be bounded above by rationals by algebraic root isolation and matrix inversion.

## 4. Finite equations with a rank penalty

For the moment work with two invertible in the field. A sign is an involution and an event is an idempotent represented by $(I+x)/2$ for a sign $x$. Star on expressions means formal reversal, fixing the signs and scalars. We require each equation and its reversal. The backwards direction uses no metric on the vector space.

Use events $E_i$ partitioning the identity (both products vanish between different parts). For each $i$ use a partial map $T_i$ and events $P_i,Q_i$ in $E_i$, with
$$
 T_i=Q_iT_iP_i,\qquad T_i^*T_i=P_i,\qquad T_iT_i^*=Q_i.
$$
An event $P$ in $E$ means $PE=EP=P$. Each partial map with initial event $P$ here or below is written as $xyP$ with two fresh signs. For each $i$ and $j$ with $A_{ij}=1$ take a partial map $W_{ij}$ with initial event $Q_j$ and final event $R_{ij}$ in $E_i$, imposing the same three equations with these replacements. For fixed $i$ the $R_{ij}$ partition $E_i$. Impose
$$
 T_i W_{ij}=W_{ij}T_j Q_j .
 \tag{2}
$$
Thus $T_i$ on a part is meant to copy the restriction of $T_j$ to its image.

Take matrices in dimension $D$ for which each of the displayed and stated equations has residual of rank at most $\eta$, including the sign equations. Use
$$
 a_i(0)=\operatorname{rank} E_i,\qquad
 a_i(h)=\operatorname{rank} T_i^h\quad(h\ge1).
$$
We prove (1). Rank errors add under addition or transitive comparison and cannot increase when multiplied on either side. This also applies to rectangular matrices. We write $O(\eta)$ for rank bounded by an effectively fixed multiple of $\eta$. Any fixed polynomial consequence obtained by substitution has such an error, by telescoping products. The $E_i$ are approximately idempotent by the sign equations. Their rank sum is $D+O(\eta)$, since the block column of the $E_i$ times the block row is within rank $O(\eta)$ of their block diagonal and has rank at most $D$, while $\sum E_i$ gives the reverse dimension inequality.

Fix $i$ and concatenate the $W_{ij}$ into a block row $U$. Write $V$ for the block column of their formal reversals, $Q$ for the block diagonal of the corresponding $Q_j$, and $S$ for the block diagonal of the corresponding $T_j$. Up to rank $O(\eta)$ we have
$$
 UV=E_i,\quad VU=Q,\quad UQ=U,\quad QV=V,\quad QS=S .
$$
The off-diagonal terms of $VU$ use disjointness of the $R_{ij}$. Equation (2) gives $T_iU=USQ$. Writing $B_h=S^h Q$ for $h\ge0$, induction gives
$$
 T_i^h U=U B_h \quad\text{up to rank }O((h+1)\eta).
$$
Indeed $SQ S^h Q$ differs from $S^{h+1}Q$ by rank $O(\eta)$, using $QS=S$ once when $h>0$, and $Q^2=Q$ otherwise. Thus the error increment is bounded independently of $h$. For $h>0$, $T_i^h E_i=T_i^h$ up to rank $O(\eta)$ by the rightmost factor. Consequently $U B_h V$ differs from $T_i^h$ for $h>0$, or $E_i$ for $h=0$, within the stated error. Its rank differs from that of $B_h$ by $O(\eta)$, since multiplying back by $V,U$ recovers $Q B_h Q=B_h$ up to that error. Finally $T_j^h Q_j$ has rank within $O(\eta)$ of $\operatorname{rank}T_j^{h+1}$ by $Q_j=T_jT_j^*$ and $Q_j T_j=T_j$ in the two directions. This proves (1), including $h=0$. Therefore
$$
 |\operatorname{rank}E_1-D/\beta|\le C'\eta .                     \tag{3}
$$


## 5. Approaching the rate

For a cutoff $k$ give summand $E_i$ exactly $(A^{k-t}\mathbf 1)_i$ chains of length $t$, for $1\le t\le k$. Here $\mathbf 1$ is the column of ones. Use a coordinate basis and take $T_i$ to send each basis vector of a chain to the next, killing the last and all other summands. Take $P_i,Q_i$ to select respectively all but the last and all but the first positions of each such chain. All events are coordinate projections.

On $Q_j$ we see the old chains shortened by one. For row $i$ the disjoint union of these shortened chains over $j$ with $A_{ij}=1$ has exactly the multiplicities in $E_i$ of every length below $k$. Match whole chains in order by partial permutations $W_{ij}$, zero off $Q_j$, and take $R_{ij}$ to select their ranges. Equation (2) holds even at the terminal positions. Only the sum of the $R_{ij}$ misses part of $E_i$, a single length-$k$ chain. Thus $\eta=k$ suffices. Every partial permutation used here extends on the complementary coordinates to a permutation. A permutation is a product of two involutions, by reversing each cycle to conjugate it to its inverse. This gives the required form $xyP$ with symmetric permutation signs. Event signs are symmetric as well, so the reversals are transposes.

These models work over the reals and over every field with two invertible. Their dimension $D$ grows at least as fast as $\beta^{k-1}$ by $\mathbf 1\ge v$, considering just length-one chains. Thus (3) gives normalized rank tending to $1/\beta$.

## 6. Enforcing the equations by a graph

We give details because the penalty in (3) must survive the conversion. The exact identities of this section work in unital algebras over $\mathbb Z[1/2]$. We use the conjugacy elimination of [Slofstra, Section 4](https://arxiv.org/abs/1703.08618), giving the formulas below. Every sign variable has a binary partition of positive and negative events and means the difference of those events. Negating a sign exchanges the two parts.

### Word sums

A partition is a finite list of events whose idempotents sum to identity and annihilate each other in both orders. Events can recur across lists. A conflict between events requires mutual annihilation. We replace the equations by partitions and conflicts preserving normalized ranks of the original projections.

Use fresh assignment parts, with a separate singleton when forcing an event to be zero. Any additional sign name required for an opposite or equal sign can be introduced by conflicts between inconsistent binary parts. In particular a negative target of a conjugacy has its own name.

At first allow conjugacies $iji=k$ of involutions as well. For a commuting family of involutions use a partition indexed by sign assignments, with conflicts against inconsistent signs in the binary partitions of the variables. Multiplying a sign projection by the sum of the assignment partition on either side identifies it with the sum of the matching parts. Hence the variables commute and their joint signs are the given parts. A subset of the assignments is read by a binary partition in the same way. This permits signed products of commuting involutions, declared commutations and constant signs by omitting forbidden assignments. A zero event can also be forced by conflict with the sole part of a singleton partition. Conversely genuine commuting involutions split by products of their sign projections.

Clear denominators in each equation of Section 4 and write the difference as a sum of signed words. Double the sum and pad by cancelling pairs $I,-I$ to a common number $m=2^a$, $a\ge1$, of summands. Equalize word lengths to a positive common length with identities, using a sign forced to be positive. Two is invertible throughout.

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



### Eliminating conjugacies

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
Multiplying the first two entries of the six triples gives respectively $u_2,u_3,u_5,u_6,u_7,u_7$, using $iji=k$ and $jk=kj$. All are involutions, so each pair in a triple commutes.

This leaves only partitions and conflicts. The fixed amplification factor is $4m$, with old events repeated diagonally. For symmetric signs over the reals, all forward extensions are symmetric on signs and events. Indeed a control is a direct sum of symmetric signs, conjugations are orthogonal, the two off-diagonal blocks in each displayed $T$ are transposes, and products in the partitions use commuting projections. The same statements hold for transpose over the fields in Section 5.

### Excluding characteristic two

Add a separate three-by-three square of binary variables. Use a joint assignment partition for each row and column allowing precisely even parity of negative outcomes, except for odd parity in the last column. Include the conflicts with inconsistent variable outcomes. This description uses no division.

For two invertible the square can be added by a tensor factor of dimension four. Put $Z=\operatorname{diag}(1,-1)$ and let $X$ interchange two coordinates. Write $A'=Z\otimes I,B'=I\otimes Z,C'=I\otimes X,D'=X\otimes I$. Use
$$
 \begin{pmatrix}
 A' & B' & A'B'\\
 C' & D' & C'D'\\
 A'C' & B'D' & A'C'B'D'
 \end{pmatrix}.
$$
The pairs $A',D'$ and $B',C'$ anticommute, all other pairs of generators commute. This gives commuting lines with the prescribed products, since $A'C'B'D'=-A'B'C'D'$.

In characteristic two the sum of the three negative events in a line equals its prescribed parity times the identity. Indeed each negative event is the sum of the matching assignment parts by the binary partitions and conflicts, without using signs. Summing the six equations gives $0=I$.

## 7. Exact optimization

Let $H_0$ have one vertex per event name, cliques on the partition lists and edges for the conflicts. Every vertex occurs in a list. Use distinct names within a list and fresh auxiliary events as above so no loop is needed. Let $b$ count the lists, with multiplicity, and $e$ be the positive event representing $E_1$.

In an arbitrary packing of $H_0$ in dimension $D$ write $r_p$ for the rank at event $p$. Define
$$
 \delta=\sum_{\text{lists }B}\left(D-\sum_{p\in B}r_p\right).
$$
Each summand is exactly the rank of the residual of the partition sum, since the idempotents annihilate one another. There is an effective positive integer $K$ such that
$$
 r_e\le D/\beta+K\delta                                               \tag{4}
$$
simultaneously in all the models.

Indeed take the free associative unital algebra on the event symbols over $\mathbb Z[1/2]$ modulo idempotence, both products on edges, and the partition sums. In this quotient the computations in Section 6 give every equation of Section 4, using $2p_+-I$ for each original sign so its positive event is exactly $p_+$. Thus each residual polynomial belongs to the two-sided ideal of the defining relations. A finite expression as a sum of left and right multiples exists and can even be found by enumerating polynomial expressions and checking coefficients in the free algebra. Evaluating each summand in a packing over any field of characteristic different from two gives rank at most $\delta$. Hence one effective constant times $\delta$ suffices for $\eta$ in (3). In characteristic two apply the identical ideal argument over $\mathbb F_2$ to the identity element by the parity contradiction. This gives $D\le K_2\delta$. Taking a common integer upper bound for both constants proves (4).


Conversely over the reals or any fixed field with two invertible, use the sequences of Section 5 in the algebra of sequences of matrices modulo the two-sided ideal of sequences of rank $o(D)$. Transpose descends to the quotient. The equations are exact there, so Section 6 gives all the event relations after fixed amplifications, including the square. Identify fixed-size block matrices over this quotient with the corresponding quotient for amplified dimensions, since each block rank is bounded by the total rank and their sum bounds it above. The readout event remains a repeated copy of $E_1$. Write $M$ for the amplified dimension.

Here are details of passing to actual graph packings. Choose representatives for the events. Over the reals symmetrize them first, a change of rank $o(M)$ by transpose symmetry in the quotient. For a representative $B$ the invariant space $\ker(B^2-B)$ has codimension $o(M)$. Keep $B$ on this space and extend by zero on a complement, orthogonal over the reals. These exact idempotents $J_p$ still have products of rank $o(M)$ on edges. Inside each image retain
$$
 U_p=\operatorname{im}J_p\cap\bigcap_{q\sim p}\ker J_q .
$$
The cost in rank is at most the sum of the ranks of $J_qJ_p$ over its neighbors. Follow $J_p$ by a projection of its image onto $U_p$, orthogonal in the real case. The resulting idempotents annihilate each other on edges, since their kernels contain the old kernels. These changes cost rank $o(M)$ in total. We obtain actual packings with $\delta/M\to0$ and $r_e/M\to1/\beta$. The real packings also work over the complex numbers.

Finally give event $p$ integer weight $K$ times its number of list occurrences plus one if $p=e$. The weighted sum of ranks is $K(bD-\delta)+r_e$. By (4) its normalized supremum is at most $Kb+1/\beta$, with equality in all the asserted models by the preceding construction. Replace each vertex by as many independent copies as its weight, replacing every edge by all cross edges. In this graph $H$ repeating the same assignment gives one inequality for the unweighted supremum, and selecting a maximum-rank copy at each vertex gives the other.

Apply the layer lemma to $H$ with $L=n=|V(H)|$. This proves the theorem with $J=Kb$ and $N=L+n-J$, including the infimum over fields by the uniform bound in characteristic two. The degree follows since $\beta$ can be recovered from either value by rational operations. All finite-dimensional ratios are rational, proving nonattainment.

