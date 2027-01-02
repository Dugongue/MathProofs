# Universal convex sets on maximum projective packing faces

A **projective packing** of a finite simple graph $G$ assigns orthogonal projections $P_v$ on a common $\mathbb C^D$, $D>0$, with $P_vP_w=0$ on edges. Zero projections are allowed. Set

$$
 \mathcal P(G)=\overline{\{(\operatorname{rank}P_v/D)_v\}},
 \qquad p(G,w)=\max_{x\in\mathcal P(G)} w\cdot x,
 \qquad p(G)=p(G,\mathbf{1}).
$$

The closure includes limits as dimension grows. This is a compact convex set by direct sums and repetition. Write $h_K(a)=\max_{y\in K} a\cdot y$.

**Theorem 1.** For every $d\ge1$ and nonempty compact $K\subseteq[0,1]^d$, the following conditions are equivalent.

1. $K$ is convex and the rational open boxes meeting $K$ form a computably enumerable set.
2. There are a finite graph $G$, a coordinate projection $\pi$ onto $d$ distinct vertices and an integer $b$ such that $p(G)=b$ and
   $$
   \begin{aligned}
    \pi\{x\in\mathcal P(G):\ \mathbf{1}\cdot x=b\}&=K,\\
    \operatorname{dist}_\infty(\pi x,K)&\le b-\mathbf{1}\cdot x
    \qquad(x\in\mathcal P(G)).
   \end{aligned}
   \tag{1}
   $$
3. $K$ is convex and there are a finite graph $G$, a coordinate projection $\pi$ onto $d$ distinct vertices and an integer $b$ with
   $$
   p(G,\mathbf{1}+\pi^{\mathsf T}a)=b+h_K(a)
   \quad\text{for every real }a\text{ with }\|a\|_1\le1.
   \tag{2}
   $$

In particular the coefficient in (1) is one and the face is selected by the ordinary **unweighted** objective. The conclusion uses actual coordinates, with neither affine rescaling nor a quotient by other coordinates.

**Theorem 2 (one universal graph per dimension).** The $d$-coordinate projections of the maximizing faces of $\mathcal P(G)$ at rational weights, as $G$ varies, are exactly the nonempty compact convex subsets of $[0,1]^d$ effectively closed relative to the halting oracle. Equivalently the relative complement in the cube is a union of rational open boxes enumerable with this oracle.

In fact for each $d$ **a single graph and a fixed list of $d$ vertices suffice**. All weights are one except that one further vertex has fixed weight $3/2$ and just one other vertex varies over rational weights in $(1,5/4]$. The maxima realizing these sets can all be taken rational, with explicit formulas.

**Theorem 3.** There exist a single finite graph $G$ and two distinct vertices $u,v$ such that rationally varying just the weight at $u$, with the weight at $v$ fixed at $3/2$ and all others fixed at one, gives every left-c.e. number in $[0,1]$ up to explicit rational affine normalization. In fact for a uniformly left-c.e. sequence $(x_e)_{e\ge0}$ containing them all, the same graph satisfies, with $t_e=2^{-e-2}$,

$$
 p(G,\mathbf{1}+t_e e_u+\tfrac12 e_v)
 = b+\tfrac14+\tfrac12 t_e^2+\tfrac1{32}t_e^2 x_e .
 \tag{3}
$$

Here $e_u,e_v$ are coordinate vectors. Left-c.e. means approximable from below by a computable rational sequence. One can take any fixed such universal sequence. Section 6 gives the same formula in terms of quantum zero-error codes on graphs obtained by duplicating vertices. In particular arbitrary bounded left-c.e. information occurs even with a fixed number of vertex classes and complete or empty adjacency between each pair of classes.

We combine the [arithmetic construction for projective rank](../CommonKnowledge/Ranks.md), called A, with the [block construction](../AllOrders/Ranks.md) and the [quantum code rate theorem](../JointTestsAndRankProfiles/QuantumRates.md). Background on projection formulations includes [Gribling, de Laat and Laurent](https://arxiv.org/abs/1708.09696). We rely on the indexed tests in [Fu, Qin, Xu and Yao, version 1](https://arxiv.org/abs/2612.47651v1) as used in A. The new difficulty is simultaneous soundness for all directions of an arbitrary convex set. Following just the first differing digit on the boundary of a scalar interval, as in A, does not control the exponentially many prefixes near a general boundary. Section 3 gives a dimension-independent estimate on their **total** bad mass by recording the measurements coherently. Its squared error is essential for the linear bound in (1).

## 1. Duality and necessity

Write $\delta(x)=b-\mathbf{1}\cdot x$. Given (1), the upper bound in (2) follows by approximating $\pi x$ within $\delta(x)$ by a point of $K$. The lower bound uses the face. Conversely (2) at zero gives $p(G)=b$. Separation from $K+\delta(x)[-1,1]^d$ shows that $\pi x$ belongs to this set by convexity. Every maximizer of (2) for $\|a\|_1<1$ is on the face, by the strict penalty on positive deficit. Thus its projected face has the support function of $K$ in every direction by scaling. Both are compact convex sets and hence equal.

Given (1), enumerate a rational open box if some finite packing has the closed sup-norm ball about its projected vector of radius $\delta(x)$ strictly inside that box. This is enumerable by trying dimensions and ranks, with each finite feasibility test decidable by real closed field elimination. Every enumerated box meets $K$ by (1). If a box meets $K$, approximate a point of the corresponding maximum face by finite packings to pass the test. This proves necessity.

## 2. Indexed tests for several digit streams

Fix $K$ satisfying condition 1. At precision $m$ take $m$ base-four digits on each of $d$ streams. Let $z$ be the vector of truncated fractions and $y$ the single integer of $dm$ digits obtained by interleaving in time order. Call the prefix good if

$$
  \operatorname{dist}_\infty(z,K)<2\cdot 4^{-m}.
  \tag{4}
$$

This is an enumerable predicate of $(m,y)$ on $0\le y<4^{dm}$. Every point of $K$ has a stream whose every prefix is good, using all threes for the value one.

We spell out the use of the arithmetic tests in A. There is a list of polynomially many bounded-size unitary tests at precision $m$ with unconditional parts and parts guarded by a residue $a=y\bmod p$, for each $2\le p\le P_{dm}$ with $P_n=2(10n+10)^2$. For the active list, using just the indicated residue for each modulus, we need the following alternatives.

* On good inputs all tests admit exact signed permutation solutions with diagonal signs for the queried bits.
* On bad inputs some residual $R$ has
  $$
    \|R\|_2^2\ge\gamma D
    \tag{5}
  $$
  in every assignment of unitaries in dimension $D$, for a constant $\gamma>0$ independent of $m,y,D$. Here and throughout, $\|R\|_2^2=\operatorname{Tr}(R^*R)$ is **unnormalized**.
* The list before activating guards has indices and letter names of $O(\log(m+2))$ bits, with test descriptions available in time polynomial in that bit length.

These are the tests of A, Lemma 2, with the following details of substitution. Use the fixed existential integer presentation of (4) together with the range restriction on $y$ in the global test, in place of the scalar lower cut there. Existence follows by the Davis–Putnam–Robinson–Matiyasevich theorem. Keep the integer $Y$ in that presentation shared by the local equations $Y+1=pz_p+(a+1)$. Pin $m$ as before. The fixed number of arithmetic relations changes only constants. Use $dm$ in the prime count so that agreement modulo more than $2dm$ distinct primes forces $Y=y$. The indexed addressing and polynomial bounds of A are unchanged up to constants. In (5) we use the **intermediate assertion in the proof** of that lemma. Small rank there is used to imply small normalized squared Hilbert–Schmidt errors. Starting with these small errors directly gives the same contradiction. Indeed if the maximum normalized squared error tended to zero, all the averaged errors of [Theorem 8.14(ii)](https://arxiv.org/pdf/2612.47651v1#page=75) would tend to zero for the prime distributions used in A, since each predicate has boundedly many forbidden patterns. The resulting shared integer decoding in A works for more than half the primes. It makes the global integer predicate true for $Y=y$, contradicting (4) failing. We do not infer (5) from a rank lower bound alone.

Use three threshold signs per stream digit for the assertions that it is at least $1,2,3$. As in A, Section 2, test squares, nesting and mutual commutation through time $m$. Include auxiliary signs for the successive residues computed along the interleaved string by $a\mapsto4a+j\bmod p$ for digit $j$, starting at zero. Test the forward implications on the true residue signs and digit patterns, guard the local tests on the right by the appropriate final residue sign event, and test commutation of the digit signs with the residue signs and all test letters. All bit events are $(I+s)/2$ for a sign $s$, with complements for false answers. Include the extra square and commutation tests for queried signs of predicates as in A. Each module at precision $m$ has fresh auxiliary names. The short index bounds persist. A finite list at arbitrary precisions is satisfied for the digits of any one point of $K$, by scalar digits and residues and the exact models in the first alternative, taking common multiples of dimensions.

## 3. Rounding all prefixes at once

**Lemma.** Suppose all the preceding tests at precision $m$ have residual rank at most $e_m$ for a nondecreasing sequence $(e_m)$, in a common space of dimension $D>0$. With $B_{i,t,j}$ the threshold event expressions, put

$$
 x_i=D^{-1}\sum_{t\ge1}4^{-t}\sum_{j=1}^3 \operatorname{rank} B_{i,t,j}.
$$

There is a polynomial $L$, independent of dimension, for which

$$
 D\operatorname{dist}_\infty(x,K)
 \le \sum_{m\ge1}4^{-m} L(m)e_m .
 \tag{6}
$$

**Proof.** Repair each digit sign to an exact reflection on the complement of the kernel of its square defect by setting it to identity there. The kernel reduces the original unitary. This costs at most $e_t$ in rank per sign at time $t$, absorbed on the right of (6), and only multiplies residual bounds by constants because expression sizes are bounded. Thus digit events are projections. All tested residuals have uniformly bounded operator norm, hence squared Hilbert–Schmidt error $O(e_m)$.

Fix $m$ and write $O_*(e_m)$ for a bound by $e_m$ times a polynomial in $m$. List the $N=3dm$ digit projections $P_j$ through time $m$ in time order with a consistent order within a time. Starting with the maximally mixed state, measure these binary projections successively. Record the transcript coherently by the isometry
$$
 Vh=\bigoplus_{s\in\{0,1\}^N} P_N^{s_N}\cdots P_1^{s_1}h,
 \qquad P_i^1=P_i,\quad P_i^0=I-P_i.
$$
Superscripts here label outcomes. Write $Q=VV^*$, let $D_i$ select the summands with $s_i=1$, and denote by $\widehat U$ repetition of $U$ on every summand. For every test letter or residue sign $U$ commuting with the $P_j$ up to the specified errors, and for each digit $P_i$,
$$
 \|\widehat U V-VU\|_2^2=O_*(e_m),\qquad
 \|D_i V-VP_i\|_2^2=O_*(e_m).
 \tag{7}
$$
Indeed move the operator successively through the recording isometries $h\mapsto((I-P_j)h,P_jh)$. For a commutator $A=[P_j,U]$ the squared cost summed over both new branches and all earlier histories is $2\operatorname{Tr}(A^*A)$, since the earlier history products $H$ satisfy $\sum HH^*=I$ by induction. Later steps preserve the cost. The triangle inequality over $N$ steps gives (7). For $P_i$ move it up to its own measurement where it becomes exactly $D_i$.

Let $B$ be the block diagonal of $Q$. Then
$$
 \|Q-B\|_2^2\le\sum_i\|[D_i,Q]\|_2^2=O_*(e_m)
$$
because any off-diagonal block differs in at least one bit, and (7) bounds the commutators. As $Q$ is a projection,
$\operatorname{Tr}(B-B^2)=\|Q-B\|_2^2$.
Round $B$ at $1/2$ to a block projection $R=\bigoplus_s R_s$. Then
$$
 \operatorname{Tr}|B-R|+\|R-Q\|_2^2=O_*(e_m).
 \tag{8}
$$
In particular for **any** collection of transcripts, the sum of their dimensions $\operatorname{rank}R_s$ differs from $D$ times their total probability by $O_*(e_m)$.

All equations can be transferred to the space of $R$ with digit projections replaced by the literal bits, keeping the squared error bound $O_*(e_m)$ per equation. Here are details. By (7) applied also to $U^*$, $\|[\widehat U,Q]\|_2^2=O_*(e_m)$, so (8) gives the same bound with $R$. Compress $\widehat U$ to $R$ and round to a unitary $\widetilde U$ on this space separately in each block, extended by zero outside $R$. The squared cost is at most $\|(I-R)\widehat U R\|_2^2$ since $(1-\sigma)^2\le 1-\sigma^2$ for every singular value of a contraction. Consequently
$$
 \|\widetilde U V-VU\|_2^2=O_*(e_m).
$$
This follows by inserting $R$ next to $V$ using (8), then using the compression bound and (7). The same holds for adjoints and for $R D_i$ in place of digit projections. Use $R$ as the unit. For each residual $f$ the estimates telescope over its bounded expression, giving $\|\widetilde f V-Vf\|_2^2=O_*(e_m)$. Since $\widetilde f=\widetilde f R$ has bounded operator norm, (8) gives
$$
 \|\widetilde f\|_2^2
 =\|\widetilde f V\|_2^2+\|\widetilde f(I-Q)\|_2^2=O_*(e_m).
$$

A nonnested digit pattern now violates a nesting equation by identity on its entire block. Such blocks have total dimension $O_*(e_m)$. On the remaining blocks we may remove the true final residue guards with only polynomial loss. In fact for fixed $p$ at step $t$, take the direct sum of the true residue event on each of these blocks, denoted $A_t$. We have $\|I-A_0\|_2^2=O_*(e_m)$ on this sum. The implications give
$\|(I-A_{t+1})A_t\|_2^2=O_*(e_m)$
by summing over the polynomially many possible current residues and digits, restricting each tested residual to its applicable blocks. All residue events are contractions as they are half the sum of identity and a unitary. Hence
$$
 \|I-A_{t+1}\|_2\le\|(I-A_{t+1})A_t\|_2+\|I-A_t\|_2.
$$
After $dm$ steps this proves the assertion. Removing the guards on active blocks in each test costs squared error $O_*(e_m)$ since the unguarded residual has bounded operator norm.

Sum over all unconditional and active tests. There are only polynomially many before any guard selection. By (5) **every bad nested block** contributes at least $\gamma$ times its dimension to the sum. Thus the total dimension of bad or nonnested blocks is $O_*(e_m)$, and by (8) their total probability is $O_*(e_m)/D$.

Finally use the consistent laws of the successive measurements through an arbitrary time $M$. The expectation of each bit equals the normalized trace of its projection since each unrecorded measurement preserves the maximally mixed state. Use the sum of the three bits as the digit even on nonnested outcomes. If the first failure occurs at time $m\le M$, the full truncated vector is within $3\cdot4^{1-m}$ of $K$ by (4) at the preceding time and the maximum remaining tail. At $m=1$ use the diameter of the cube. With no failure its distance is at most $2\cdot4^{-M}$. The distance to $K$ is convex, so combining the probability estimates and passing to the limit proves (6). $\square$

## 4. Making the graph finite and the readouts single vertices

We detail the interface with A, Sections 3–5. For a fixed $K$ the predicate (4) has one fixed description. All constants below may depend on this description and $d$. In the finite system of A reserve addresses
$$
  (4d)(t-1)+3(i-1)+j
 \quad (1\le i\le d,\ 1\le j\le3)
$$
for digit signs. Use multiples of $4d$ for other names in place of multiples of four. With the addressing letters $T,D_*,X_*$ of A the word at address $l$ is $(T^lD_*T^{-l}X_*)^2$. Any finite prescription is implemented as in A by a sufficiently long odd cyclic tensor product with the reflections stored at its sites. General signed permutations use two reflections. Neither the checking program nor the counter proof needs to know the truth of (4). The program only checks the short syntax from Section 2 and reports one test. The same binary branching and stack simulation therefore gives paths of length $O((1+\log(m+2))^k)$ for a fixed $k$.

Here are the changes to the rank accounting in A.

* Keep the three transitions $0,1,*$, root $F$, flag $W$ and fourfold copying of each tail. Take $3d$ registers $Z_{ij}$ with initial values $T^{3(i-1)+j}D_*T^{-3(i-1)-j}$. On either checking branch clear $W$ and reset these registers. On $*$ preserve $W$, reset the checking program and conjugate the registers by $T^{4d}$. Use $3d$ readout masks $E_{ij}=(I+(Z_{ij}X_*)^2)W/2$.
* Suppose the residual ranks in the finite relations are at most $\eta$ in dimension $D$. The root has dimension $D_0=D/4+O(\eta)$. The repaired static unitaries on this same root satisfy the entire precision list of Section 2 with
  $$
  e_m=C\exp\big(C(1+\log(m+2))^k\big)\eta .
  $$
  This is A, Lemma 4 through its equation (10). The argument uses only bounded expression sizes of the updates, constant branching, and a path of the stated length to each individual report. The increased shift is fixed and the checks still have bounded size. Each substitution costs at most an exponential factor in path length in rank, independently for every report.
* Write $r$ for rank. The readout identity of that lemma gives
  $$
   r(E_{ij})=4\sum_{t\ge1}4^{-t}r(B_{i,t,j})+O(\eta)
   \tag{9}
  $$
  with thresholds on the repaired root. Indeed after $n$ star steps the expression has $T^{4dn}Z_{ij}T^{-4dn}$ in place of $Z_{ij}$. Its length is $O_d(n+1)$ and both other input substitutions vanish by the flag. The root term is the addressed sign event at time $n+1$ up to rank $O_d((n+1)\eta)$. Thus the rank recurrence adds that root term to one quarter of the next rank with the same order of error, yielding (9).

Since $\sum_m4^{-m}L(m)e_m=O(\eta)$, (6) and (9) put the vector of row sums $\big(\sum_j r(E_{ij})\big)_i$ within $O(\eta)$ of $DK$ in sup norm. This includes $D_0=0$ by the dimension estimate. Conversely each $x\in K$ is obtained in the limit after normalization. For the depth-$s$ tree in A use the finite prescriptions of Section 2 for that point and all tests actually reached. At depth $n$ each node has $4^{s-n}$ copies of the same data space. Thus the total boundary fraction tends to zero like $(3/4)^s$, and the all-star path supplies exactly the digits through time $s+1$ with the limiting discount (9). The counter errors can be made arbitrarily small at each fixed depth as in A. These are signed permutation models with coordinate masks.

For each $i$ add three independent unitaries taking the masks $E_{ij}$ by conjugation to disjoint new masks $M_{ij}$, and a binary readout $A_i$ which is their union. These require just transported mask comparisons and Boolean tests. The rank of $A_i$ differs from $\sum_j r(E_{ij})$ by $O(\eta)$ with residual bounds $\eta$. Indeed transport preserves rank, and the rank of a sum of approximately disjoint projections differs from the sum of their ranks by at most the sum of the off-diagonal product ranks, by the Gram matrix of their combined inclusion map. As in A individual masks and unitaries can be repaired at rank cost $O(\eta)$. In the coordinate models, if the total size exceeds $D$, trim a total of $o(D)$ coordinates to fit, since the limiting coordinate is at most one. Transport each trimmed set by a permutation to disjoint positions and use their actual union. This creates at most $o(D)$ errors in the added comparisons.

Use A, Section 5 up to the event graph, before taking any layer graph. The tests just added are among the allowed ones there. Use distinct occurrences per question, including separate binary questions for the $A_i$. Write $H$ for the event graph with $b_0$ partitions, edges for distinct outcomes of a partition and for conflicts. For any packing write $z$ for its normalized rank vector, $z_A$ for the $d$ positive readouts and
$$
 \Delta=D(b_0-\mathbf{1}\cdot z).
$$
This is the sum of the ranks of the missing partition projections. The masked word deductions in A are polynomial identities modulo partition and conflict equations. Hence their residual ranks are $O(\Delta)$ by summing ranks of multiples of the relations. The same applies to the new transports and unions, with the positive answer projection representing its named mask on the repeated data spaces. Applying the preceding estimate yields
$$
 \operatorname{dist}_\infty(z_A,K)\le C_0(b_0-\mathbf{1}\cdot z).
 \tag{10}
$$
Conversely the signed permutation models with diagonal masks give exact packings with deficits tending to zero after normalization and $z_A\to x$ for each $x\in K$. This uses the sparse basis argument of A, Section 5. Conflicting products have rank $o(D)$ and hence squared Hilbert–Schmidt norm $o(D)$. Nonzero inner products of the block basis vectors have a fixed positive minimum modulus, so deleting the vectors involved removes only $o(D)$ per vertex. The additional permutation transports and Boolean tests preserve the same block construction.

Finally replace every vertex by $q$ independent copies with complete adjacency over edges, for one integer $q\ge\max(1,C_0)$. Keep one copy of each readout. In any packing, choosing a largest copy at each vertex gives a packing $z$ of $H$. The new deficit from $b=qb_0$ is $q(b_0-\mathbf{1}\cdot z)$ plus the sum of all normalized losses from choosing smaller copies. This pays both (10) and the change in each selected readout. Repeating the limiting constructions on all copies shows that the maximum is $b$ and all of $K$ occurs on its face. Taking closures proves (1) and finishes Theorem 1.

## 5. A single graph realizing all rationally exposed projections

First let weights be rational on an arbitrary finite graph. The supremum over finite packings is left-c.e. by the dimension tests of Section 1. So is the supremum restricted to finite packings whose projected vectors belong to a specified rational open box, using a fixed rational fallback below the objective range if none exist. With the halting oracle these reals are computable by bisection, so strict inequality of the restricted supremum below the full optimum is enumerable. Enumerate all boxes with this strict inequality. Their union misses the projected maximizing face since every point of it is approached by finite packings. Conversely every point outside that compact projection has a rational neighborhood whose closure misses it, and compactness gives strict inequality there. This proves the restriction in Theorem 2.

For the reverse direction uniformly list all complements $K_e$ in the cube of unions of rational open boxes enumerable with the halting oracle. Include even the empty or nonconvex cases. For each $e$ the excluded boxes have descriptions of the form
$$
 B_{e,j}\quad\text{with}\quad\forall s\ R(e,j,s)
$$
for a computable predicate $R$. Indeed list proposed output transcripts, including finite halting witnesses for positive oracle answers and testing every negative answer through stage $s$. Reject syntactically invalid transcripts. Multiple descriptions of the same box cause no problem.

For each $m\ge2$ consider the closed dyadic cells of side $2^{-m}$ in the cube. Enumerate a cell $J$ at level $m$ for index $e$ once every $j\le m$ with $J\subset B_{e,j}$ has exhibited some failure of $R(e,j,s)$. This enumeration needs no oracle. Every cell containing a point of $K_e$ is enumerated. Conversely every limit of centers of enumerated cells at levels tending to infinity lies in $K_e$, since a genuine excluded box around the limit would eventually contain the whole cell and its index would be tested.

Set $t_e=2^{-e-2}$ and $b_e=1/2-t_e^2$. In dimension $d+2$ let $C$ be the closed convex hull of the origin and the rational points
$$
 \big(\operatorname{center}(J),\ t_e,\ b_e-2^{-m}\big)
$$
just enumerated for all $e,m$. This is inside the unit cube and meets condition 1, by enumerating rational convex combinations. Apply Theorem 1 once to $C$. Give the last two readouts extra weights $t_e,1/2$, respectively. Their sum is less than one, so Section 1 identifies the projected maximizing face with the face of $C$ exposed by this linear functional. More explicitly every maximizer has zero deficit and every point of the exposed face lifts via (1).

For any $e$ with nonempty $K_e$, the maximum of the extra functional is $1/4+t_e^2/2$. Indeed on a point of index $j$ and level $m$ the shortfall is
$$
 \tfrac12(t_e-t_j)^2+2^{-m-1}.
$$
Thus in the closure of the generating set, equality selects exactly index $e$ and limits with $m$ tending to infinity, since $t_e$ is isolated among the $t_j$. The first $d$ coordinates of these limits give exactly $K_e$. By compactness and Carathéodory's theorem the exposed face in the closed convex hull is the convex hull of the maximizing limits. Hence for convex $K_e$ its projection is exactly $K_e$, as required. The graph optimum adds the same integer $b$ in every case.

For example even an individual optimum with rational value can force a readout to be exactly the real $\sum_{i\in A}2\cdot 3^{-i-1}$ for any chosen set $A$ computable with the halting oracle. Indeed its singleton is effectively closed relative to this oracle. This example concerns limits of near-optimal packings.

## 6. Exact values and quantum codes

For Theorem 3 enumerate a universal sequence $(x_e)$ by running all programs producing rational lower bounds, clipping to $[0,1]$ and taking running maxima starting at zero. Write $x_{e,s}$ for the stage bounds. Apply Theorem 1 in dimension two to the closed convex hull of the origin and
$$
 (t_e,\ b_e+t_e^2 x_{e,s}/16)
$$
over all indices and stages. As before this satisfies condition 1. At extra weights $t_e,1/2$ each competing index $j\ne e$ loses $(t_e-t_j)^2/2\ge t_j^2/8$ from the parabola and gains at most $t_j^2/32$. Therefore the supremum comes from the indicated index $e$ and (2) gives (3).

For any of the positive rational weight vectors $w$ above, take a common denominator $L$ and replace vertex $v$ by $Lw_v$ independent copies with complete adjacency over edges. Call the result $G_w$. Largest-copy selection and repetition give $p(G_w)=L p(G,w)$. Write $\alpha_q$ for the maximum number of messages in a finite-dimensional quantum independent set, using a projective measurement with vertex outcomes per message and zero products between equal or adjacent outputs of different messages. By [the quantum code rate theorem, Theorems 1 and 2](../JointTestsAndRankProfiles/QuantumRates.md),
$$
 p(G,w)=
 \frac1L\lim_{n\to\infty}\alpha_q(G_w^{[n]})^{1/n}
 =\frac1L\lim_{n\to\infty}\frac{\alpha_q(nG_w)}{n},
$$
where the first limit uses lexicographic powers and the second disjoint copies. Thus (3) reads the whole universal sequence from these rates on blowups of one graph. For instance if $x_e$ is the halting probability of a universal prefix-free machine, the corresponding rates are individually noncomputable. No assertion about the ordinary strong-product Shannon capacity follows here.
