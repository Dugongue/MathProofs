# A graph of distances between averaged velocity records

Suppose a single record lies between the endpoints of many diameters, in the sense of equality in the triangle inequality. Specify a graph of pairs of positive endpoints that are themselves a full diameter apart. How far can the common record lie from **every** negative endpoint?

For one fixed scalar observation, these optimal distances include an algebraically independent sequence. The values persist when every distance test is allowed vanishing error. Even with arbitrarily many states in a mixture, including continuous distributions, none of those optima is attained. In every asymptotically optimal sequence the common state loses all mass on every subspace of bounded dimension, uniformly over the choice of the subspaces.

There is also a fixed-value decision theorem. For every rational $q>2$, equality of the optimal distance to $1/q$ is not semidecidable on an effective graph family with complementary Lovász number $q$. This holds separately with exact tests and with vanishing errors.

## 1. The metric problem

Use one sequence from [Trace norm from one vertical velocity record, Theorem 1](../WeakAgreement/TraceNorm.md), on a countably infinite real coefficient Hilbert space. The initial velocities are horizontal, arbitrarily small on the unit ball in the stated Besov norm, and give global solutions of the unforced three-dimensional Navier–Stokes equations, smooth at positive times. Observe vertical velocity at the origin. Use the metric of [Mixtures, §1](../WeakAgreement/Mixtures.md) on averages of the resulting records,

$$
d(v,w)=\tfrac12\mathcal D(v-w)=\tfrac12\|\rho_v-\rho_w\|_1 .
$$

Here $\mathcal D$ uses normalized dyadic logarithmic averages at time zero and $\rho_v$ is the second moment of the distribution of unit inputs for record $v$. Identify records at distance zero. The resulting space is the set of positive trace-class operators of trace one. Indeed every such operator comes from a probability mixture by its spectral decomposition. We use the same letters for records and their operators.

For a finite nonempty graph $G$, choose a center $R$ and endpoints $X_i,Y_i$ for each vertex $i$. For tolerance $\epsilon\ge0$ require just the metric tests

$$
\begin{aligned}
d(X_i,Y_i)&\ge1-\epsilon,\\
d(R,X_i)+d(R,Y_i)&\le1+\epsilon,\\
d(X_i,X_j)&\ge1-\epsilon &&(ij\in E(G)).
\end{aligned}
\tag{1}
$$

Write $s_i=d(R,Y_i)$. Define $r_\epsilon(G)$ as the supremum of $\min_i s_i$, and set

$$
r(G)=r_0(G),\qquad r_*(G)=\lim_{\epsilon\downarrow0}r_\epsilon(G).
$$

All these quantities use the same observation map. No ranks, dimensions, common eigenvectors or algebraic relations between the records are imposed.

**Theorem 1.** The vectors $(s_i)$ realized at tolerance zero are exactly the ordinary convex hull of

$$
\left(\frac{\operatorname{rank}P_i}{m}\right)_{i\in V(G)}
$$

over all positive finite dimensions $m$ and real orthogonal projections with $P_iP_j=0$ on edges. Zero ranks are allowed. The hull here does not include a closure operation. In particular every realized vector has a finite-dimensional realization and $r(G)=1/\xi_f(G)$, where projective rank is the infimum of ambient dimension divided by common positive rank.

**Theorem 2.** There is an effective sequence of graphs $G_c$, $c\ge3$, and integers $N_c$ with

$$
r_*(G_c)=r(G_c)=
\frac1{N_c-\theta_c},\qquad
\theta_c=\left(1+2\sum_{j\ge0} c^{-j}2^{-2^j}\right)^{-1}.
\tag{2}
$$

These numbers are algebraically independent over $\mathbb Q$. If $\epsilon_l\to0$ and (1) has scores tending in minimum to (2), then

$$
\|R_l\|_{\rm op}\longrightarrow0 .
\tag{3}
$$

In particular the exact optimum is unattained. The entropy $-\operatorname{tr}(R_l\log R_l)$ diverges. So do the entropies of **every endpoint**, even allowing infinite-dimensional mixtures.

**Theorem 3.** Fix any rational $q>2$. On an effective family with $\vartheta(\overline G)=q$ and $\alpha(\overline G)=\lfloor q\rfloor$, either

$$
r(G)=r_*(G)=1/q
\quad\text{or}\quad
r(G)\le r_*(G)<1/q .
$$

The equality instances are not recursively enumerable. The positive gap $1/q-r_*(G)$ in the second case has no computable positive lower bound in terms of graph order. For the rational values covered by [the fixed-capacity theorem, Theorem 2](../FixedThetaHaemersEquality/README.md), one can also fix the complementary Shannon capacity at $q$.

## 2. What a diameter forces

For a trace-zero self-adjoint trace-class operator $A$, write $A=A_+-A_-$ for its positive and negative parts. Then $\operatorname{tr}A_+=\|A\|_1/2$ is the maximum of $\operatorname{tr}PA$ over orthogonal projections $P$, attained at its positive spectral projection. The deficit at any $P$ is

$$
\operatorname{tr}(I-P)A_++\operatorname{tr}P A_- .
\tag{4}
$$

Use the positive spectral projection $P_i$ of $X_i-Y_i$. At tolerance zero it carries all of $X_i$ and none of $Y_i$. For $A=X_i-R$ and $A=R-Y_i$ the two deficits (4) add to zero. Each therefore vanishes. The positive and negative parts are supported on opposite sides of $P_i$, so $P_i$ commutes with $R$ and

$$
s_i=\operatorname{tr}P_iR,\qquad P_i R P_i\le X_i .
\tag{5}
$$

On an edge, the supports of $X_i,X_j$ are orthogonal by distance one. Thus on the support of $R$ the projections $P_i,P_j$ are orthogonal, by (5) and commutation. Every positive eigenspace of $R$ is finite-dimensional and carries a projection representation. Its normalized rank vector receives weight equal to the eigenvalue times its multiplicity.

This countable average is a finite convex combination. For clarity, a barycenter of countably many bounded vectors of positive weights lies in the relative interior of the closed convex hull of its atoms. Otherwise a supporting functional nonconstant on that hull would attain its maximum at the average and therefore on every atom. The relative interior is in the ordinary convex hull, as one sees by surrounding the point by a small simplex in the affine span and approximating the vertices by finite convex combinations. The zero-dimensional case is immediate.

Conversely realize any finite convex combination by orthogonal direct sums, putting the chosen weight times the normalized identity on each summand in $R$. Let $P_i$ be the block projections. Choose mutually orthogonal fresh unit vectors $u_i,v_i$ outside those summands. Set

$$
X_i=P_i R+(1-s_i)[u_i],\qquad
Y_i=(I-P_i)R+s_i[v_i],
$$

where $[u]=u\otimes u$ and $s_i=\operatorname{tr}P_iR$. The supports are disjoint on the required pairs and the two distances from $R$ are $1-s_i,s_i$ respectively. This proves the convex hull assertion.

Approximate the weights by rational weights. Repeating summands in proportions adjusted by their dimensions realizes the rational combination as a single normalized rank vector. Restricting every image to the minimum rank keeps all edge conditions. Thus the supremum of the minimum coordinate is $1/\xi_f(G)$. Complex projections give the same projective rank by realification, doubling both ranks and dimensions. This proves Theorem 1.

## 3. Vanishing metric errors produce an exact tracial representation

We give the compactness argument explicitly. Finite-dimensional compactness alone would not apply to the present mixtures.

Take any sequence satisfying (1) with $\epsilon\to0$, passing to a subsequence on which all $s_i$ converge. In estimates suppress the sequence index. With $P_i$ as above,

$$
\operatorname{tr}(I-P_i)X_i\le\epsilon,\qquad
\operatorname{tr}P_iY_i\le\epsilon .
$$

The two deficits of §2 add to at most $2\epsilon$. In particular $s_i-\operatorname{tr}P_iR=o(1)$. We also have

$$
\|[P_i,R]\|_1=o(1),\qquad
P_i R P_i\le P_iX_iP_i+B_i,\quad
B_i\ge0,\quad\operatorname{tr}B_i\le2\epsilon .
\tag{6}
$$

Here the brackets denote a commutator. Indeed for $Z\ge0$ the off-diagonal block has trace norm at most
$\sqrt{\operatorname{tr}P_iZ\,\operatorname{tr}(I-P_i)Z}$ by factoring through $Z^{1/2}$ and applying Hilbert–Schmidt Cauchy–Schwarz. Apply this to $Y_i$ and to both parts of $R-Y_i$ using (4). For the inequality take $B_i=P_i(X_i-R)_-P_i$.

For an edge $ij$ take the positive spectral projection $Q$ of $X_i-X_j$. It carries all but $\epsilon$ of $X_i$ and at most $\epsilon$ of $X_j$. The same off-diagonal estimate gives $\|P_iX_iP_i-X_i\|_1=o(1)$. Consequently (6) implies

$$
\|(I-Q)P_iR^{1/2}\|_2=o(1),\qquad
\|QP_jR^{1/2}\|_2=o(1)
$$

in Hilbert–Schmidt norm. Taking the inner product of $P_iR^{1/2}$ and $P_jR^{1/2}$, split by $Q$, gives $\operatorname{tr}(R P_iP_j)=o(1)$.

Pass to a subsequence on which the expectations $\operatorname{tr}(R W)$ converge for every word $W$ in the projections. Complexify the real Hilbert space. The limit is a positive unital functional on the algebra of noncommuting projection polynomials, tracial by the first part of (6) and cyclicity. In its Hilbert space construction, with inner product from $\tau(B^*A)$, left and right multiplication by each generator are contractions and orthogonal projections. Left and right actions commute. The vector of the identity is cyclic for both, hence separating for the von Neumann algebra generated on the left. Its vector state is a faithful normal trace there. Indeed traciality extends first in one variable and then in the other by weak operator continuity with the other factor fixed. This is the usual tracial GNS construction.

Denote the resulting projections by $p_i$. We have

$$
\tau(p_i)=\lim s_i,\qquad p_i p_j=0\quad(ij\in E(G)).
\tag{7}
$$

For the latter use $\tau((p_ip_j)^*p_ip_j)=\tau(p_ip_j)=0$ and faithfulness. We use only this direction of passage to a tracial algebra. No approximation theorem for general tracial algebras is assumed.

**Finite summand lemma.** If $\|R\|_{\rm op}$ stays bounded below on a subsequence, the limiting trace in (7) can be chosen as a convex combination with positive weight on a finite-dimensional tracial representation.

To prove this, pass to a further subsequence on which each eigenvalue in decreasing order converges, padding with zeros. The $j$-th eigenvalue is at most $1/j$. Choose a positive threshold below the first limiting eigenvalue and different from every limiting eigenvalue. A uniform gap then separates the two spectral parts for all large indices. The high spectral projection $E$ has fixed finite positive rank. In an eigenbasis of $R$, the entries of the commutator are the entries of $P_i$ times eigenvalue differences. Hence the Hilbert–Schmidt norm of $[E,P_i]$ tends to zero by (6) and the gap. The normalized states from $ER$ and $(I-E)R$ of nonvanishing limiting weight are separately asymptotically tracial by (6). The first weight stays positive. On that fixed-dimensional part take convergent subsequences of the compressed matrices. Compression respects products in the limit by the commutator estimate, giving a finite-dimensional representation. A residual state of positive weight gives a second tracial representation as before. The edge relations hold separately since the squared norms of the edge products in the limiting states are nonnegative and their weighted sum is zero. This proves the lemma.

## 4. A rank bound valid in finite tracial algebras

We prove the upper bound needed for (2), including its scope beyond finite matrices. Use the graph construction in [Algebraically independent projective ranks, §§3–7](../TranscendentalGraphRanks/Proof.md). Its finite-dimensional conclusions alone would not bound (7).

A projection packing of a graph in a finite von Neumann algebra with normalized faithful normal trace $\tau$ assigns projections to vertices with zero products on edges. Its value is the sum of their traces. We claim that for each $c\ge3$ the packing graph $H$ of the cited §7, with the penalty integer enlarged if necessary, has the following properties.

* Every such packing has value at most $s=J_c+\theta_c$ for an integer $J_c$.
* Finite real packings have supremum $s$.
* No packing in a finite-dimensional tracial algebra has value $s$, even with arbitrary weights on matrix summands.

Here are the precise finite-system inputs from that construction. Its event graph has cliques given by a fixed list of partitions and edges for the remaining conflicts. Every event occurs in a partition, and $e$ is the distinguished event. If the partition sums are identities, the ring identities in the cited §6 give the signs, events, partial maps and equations of its §4 with $F=e$, interpreting a sign as twice its positive event minus identity. The identities include the reversed equations. In the free unital algebra on the events over $\mathbb Z[1/2]$ each required residual is therefore a finite sum of left and right multiples of idempotence, conflict and partition relations, as in the cited §7. Conversely the finite real approximations in §§5–7 give exact projection packings with each partition deficit tending to zero in normalized rank and the normalized rank of $e$ tending to $\theta_c$. These are the only realization inputs used below.

For a rectangular matrix $A$ over the tracial algebra let $\operatorname{rk} A$ be the unnormalized matrix trace, using $\tau$ on entries, of its final support projection. Polar decomposition gives the same number for initial support. Thus multiplication on either side does not increase rank, and block diagonal sums add ranks. Subadditivity follows by factoring $A+B$ through the block diagonal of $A,B$. In particular a change of rank at most $\eta$ changes the rank value by at most $\eta$. These arguments use closed supports and require no closed range assumption.

Let $\delta$ be the sum over the partition lists of $1$ minus the sum of the listed traces. Each deficit is the rank of the residual projection. Since conflicts hold exactly, the ideal expressions above give an effective bound $\eta=C_c\delta$ on the rank of every residual of the system in §4 of the cited construction. Constants throughout this section may depend on $c$.

We detail why the shift estimate works with this rank. The system partitions identity into $F,E_1,\ldots,E_c$. It has partial maps $T$ on $F$ and $S_j$ on $E_j$, with final events $Q,R_j$ respectively. Put $S=S_1$, $R'=R_1$. The relations identify the $S_j$ by intertwining partial maps between $E_1$ and $E_j$. They identify $T$ on $F$ with two copies of $TQ$ on $Q$ by a block row of partial maps onto disjoint events partitioning $F$. Finally $\sum_j S_j$ on $\sum_j E_j$ is intertwined with $T+S^2R'$ on $F+R'$ by a partial map between the supports. The identities asserting support, intertwining and the two inverse products all hold here with rank errors $O(\eta)$.

Put $f(0)=\operatorname{rk}F$, $a(0)=\operatorname{rk}E_1$ and for $h>0$ let $f(h),a(h)$ be the ranks of $T^h,S^h$. Then

$$
\begin{aligned}
f(0)+c a(0)&=1+O(\eta),\\
f(h)&=2 f(h+1)+O((h+1)\eta),\\
c a(h)&=f(h)+a(2h+1)+O((h+1)\eta).
\end{aligned}
\tag{8}
$$

Indeed use the support as zeroth power. A power stays supported to error $O(\eta)$ by its outer factors. Intertwining for the $h$-th power follows by telescoping, with $O((h+1)\eta)$ error. Multiplying by the reverse map on the right or left gives both rank inequalities. For a fixed number of mutually disjoint supports up to rank error, the power of a sum agrees with the sum of powers to $O((h+1)\eta)$ by induction, since the mixed products at each step have rank $O(\eta)$. Rank of that sum agrees with the sum of ranks to $O(\eta)$, by multiplying on the left and right by the block column and row of supports to recover the block diagonal. Finally for $A=T,S$ with final event $P=Q,R'$ and $l=1,2$, the $h$-th power of $A^lP$ on $P$ agrees with $A^{lh}P$ to $O((h+1)\eta)$ by $PA=A$ up to rank error. Its rank differs from that of $A^{lh+1}$ by at most the same order, using $P=AA^*$ and $PA=A$ in opposite directions. This proves (8).

The middle recurrence gives $f(h)=2^{-h}f(0)+O((h+1)\eta)$. Iterating the last along $h_j=2^j-1$ has summable errors since $2/c<1$, and the terminal rank is bounded by one. Therefore

$$
c a(0)=\sum_{j\ge0}c^{-j}f(h_j)+O(\eta)
=2 f(0)\sum_{j\ge0}c^{-j}2^{-2^j}+O(\eta).
$$

The first line of (8) gives $|\tau(e)-\theta_c|\le K\delta$ with an effective positive integer $K$. The bound uses only the finite ideal expressions, rank inequalities and geometric series. Choose the penalty $K$ at least this large. Give each event weight $K$ times its number of partition occurrences, plus one at $e$. With $b$ lists the sum is $K(b-\delta)+\tau(e)\le Kb+\theta_c$. Replace each vertex by as many mutually nonadjacent copies as its weight and each edge by all cross edges. Selecting a largest-trace copy per vertex proves the same upper bound on the new graph $H$. Repeating the finite approximations on the copies gives the matching supremum, with $J_c=Kb$. The numbers $\theta_c$ are algebraically independent by §3 of the cited graph proof. Thus no normalized matrix packing can reach $s$ since its value is rational. Neither can a weighted average of such packings. This proves the claim.

## 5. Equal radii, and why all bounded-dimensional mass disappears

Let $n=|V(H)|$, $L=n$. Use the layer graph $G_c$ of [the graph construction, §2](../TranscendentalGraphRanks/Proof.md). It has a clique of $L$ anchors and vertices $(i,l)$ for $i\in V(H)$, $1\le l\le L$. Such a vertex is adjacent to all anchors except $l$. Each layer induces $H$. Across layers join precisely different first indices.

Let $A_l$ be the anchor projections and $P_{il}$ the other projections of any tracial packing. Put $A=\sum_l A_l$. Each $P_{il}$ is supported in $A_l+(1-A)$. Project its image onto $1-A$ and let $D_{il}$ be the closed range projection. By polar decomposition,

$$
\tau(P_{il})=\tau(P_{il}\wedge A_l)+\tau(D_{il}) .
$$

Indeed the kernel inside $P_{il}$ is exactly the intersection with $A_l$. The intersections within layer $l$ form a packing of $H$ in the anchor corner and so have total trace at most $s\tau(A_l)$. The $D_{il}$ in a selection of distinct layers and distinct first indices are orthogonal. The original spaces were orthogonal and the removed anchor components were themselves orthogonal. Partition all positions into $L$ such selections according to $l-i$ modulo $L$. Each selection has sum of projected traces at most $1-\tau(A)$. This proves the linear inequality

$$
\sum_{i,l}\tau(P_{il})+(L-s)\sum_l\tau(A_l)\le L .
\tag{9}
$$

It is **strict in every finite-dimensional tracial representation**. If any anchor has positive trace, the estimate on its corner is strict by §4. If all anchors vanish, each layer alone has value at most $s<L$, the strict numerical inequality following from irrationality and $s\le n$.

In particular the common lower bound on traces is at most $1/(L+n-s)$. This applies to every limit (7). For the matching finite approximations take a packing of $H$ in dimension $m$ with ranks $r_i$. Use $L$ copies of its space as anchors and one private space of dimension $m-r_i$ per index $i$. At $(i,l)$ use the original projection in anchor $l$ together with identity on the private space of index $i$. All ranks are $m$ and the ambient dimension is $Lm+\sum_i(m-r_i)$. Theorem 1 and the finite supremum in §4 give (2) with $N_c=L+n-J_c$. Rational inversion and subtraction from integers preserve algebraic independence.

If the minimum tends to (2), every limiting tracial representation saturates (9), since all coefficients are positive. By the finite summand lemma failure of (3) would give a limiting trace with a positive finite-dimensional part. Inequality (9) is strict there and valid on the remainder, a contradiction. This proves (3). For any rank-$d$ projection $B$ one has $\operatorname{tr}(BR_l)\le d\|R_l\|_{\rm op}$, and the entropy is at least $-\log\|R_l\|_{\rm op}$. A constant sequence would contradict (3), proving nonattainment even among arbitrary mixtures.

For the endpoint assertion write $t$ for (2). Each individual score must tend to $t$, since (9) has strictly positive coefficients and is saturated by the constant vector of entries $t$. Write $A_i'=P_i R P_i$ for the compression in (6). Its trace tends to $t$ and its operator norm tends to zero. For any rank-$d$ projection $B$, (6) and $\|P_iX_iP_i-X_i\|_1=o(1)$ give

$$
\operatorname{tr}((1-B)X_i)\ge
\operatorname{tr} A_i'-d\|R\|_{\rm op}-o(1).
$$

Thus outside the $d$ largest eigenvalues of $X_i$ the limiting lower mass is at least $t$. The same argument for $Y_i$ uses $1-P_i$ and the deficit for $R-Y_i$, giving lower mass $1-t$. Since all eigenvalues past position $d$ are at most $1/(d+1)$, the corresponding entropy lower limits are at least $t\log(d+1)$ and $(1-t)\log(d+1)$. Both diverge as $d$ increases.

## 6. Fixed rational thresholds, even in the limit of noisy tests

We use the family of [Nonsemidecidable equality with a fixed Lovász number, §§1–4](../FixedThetaHaemersEquality/README.md), taking the graph on which orthogonality is imposed, so our $G$ is the complement of the graph whose Lovász number is fixed there. We will use the underlying ring obstruction to treat limiting traces.

In detail, [the capacity-three construction, §§2–5](../KnownCapacityHaemersSharpness/README.md) associates a graph $X$ (called $H$ in §5 of that proof) to a word in a fixed finitely presented group with undecidable word problem. For a nontrivial word, real equal-rank orthogonal representations approach rank fraction $1/3$. For a trivial word, there cannot be projections for $X$ in any nonzero unital complex algebra satisfying the edge annihilations and summing to identity on every distinguished color triangle. Indeed those triangle sums are exactly the color partitions in §5 there. The passage in §4 to a partition system in a nonzero corner uses the palette and partition identities. The impossible selector side is excluded by §1, and the word side by §2 for a trivial word, since two is invertible. This is the ring contradiction in the cited proof, prior to any finite-dimensional estimate. In particular a tracial representation in (7) for $X$ with all traces at least $1/3$ is impossible for a trivial word. The triangle sums would be projections of trace one, hence identities.

Write $q=N/m$ with $m\ge2$ and $N\ge2m+2$, scaling if necessary. Use all $m$-sets in $[N]$, adjacent under disjointness. Reserve three labels $A$ and write $B=[N]\setminus A$. For each vertex $v$ of $X$ add

$$
U_{v,P}\quad(P\subset B,\ |P|=m-1),\qquad
W_{v,Q}\quad(Q\subset B,\ |Q|=m-2).
$$

Join them to the $m$-sets disjoint from $A\cup P$ and $A\cup Q$ respectively. Join $U_{v,P}$ to $W_{v,Q}$ for disjoint $P,Q$. Join $U_{v,P}$ to $U_{w,P'}$ when $vw$ is an edge and $P,P'$ are disjoint. This is $G$. The cited fixed-number proof gives $\alpha(\overline G)=\lfloor q\rfloor$ and $\vartheta(\overline G)=q$. Its finite constructions give $r(G)\ge1/q$ on nontrivial words by Theorem 1. We prove the needed converse for (7).

### Equality in the disjointness bound

Let $p_S$ be the projections on the $m$-sets in a finite tracial algebra. Write $M$ for the disjointness matrix, $d=\binom{N-m}{m}$ for its degree and $a=\binom{N-m-1}{m-1}$. Its least eigenvalue is $-a$, with eigenspace contained in the span of the single-label indicator functions. Indeed, for $|T|=i$ the function $f_T(S)=\mathbf1_{T\subset S}$, with inclusion allowing equality, satisfies

$$
M f_T=\binom{N-m-i}{m-i}\sum_{R\subseteq T}(-1)^{|R|}f_R .
$$

The spans at successive sizes are nested by summing over one-element extensions. The displayed identity gives successive eigenvalues $(-1)^i\binom{N-m-i}{m-i}$ on their quotients, with strictly decreasing magnitude because $N>2m$. The matrix is symmetric and the final span is the whole space.

Regard $p_S$ as a vector-valued function in the Hilbert space of the trace with uniform measure on the $m$-sets. Put $p=\mathbb E_S p_S$, $t=\tau(p)$. Its squared function norm is $t$ and its quadratic form against $M$ is zero by edge orthogonality. Splitting off constants gives

$$
0\ge(d+a)\|p\|_2^2-a t\ge(d+a)t^2-a t .
$$

Thus $t\le a/(d+a)=m/N$. If every trace is at least $m/N$, both inequalities are equalities. All traces are $m/N$, $p=(m/N)1$ and the nonconstant part lies in the least eigenspace. Consequently

$$
p_S=\sum_{i\in S} D_i,\qquad \sum_{i=1}^N D_i=1
\tag{10}
$$

for self-adjoint elements $D_i$, obtained by real linear combinations of the $p_S$. Equality in the trace Hilbert space gives equality in the algebra by faithfulness.

For fixed $S$, disjointness gives $p_S\sum_{j\in T}D_j=0$ for all $m$-sets $T$ outside $S$. Since $N-m\ge m+1$, exchanging one element and then summing shows $p_S D_j=0$ for every $j\notin S$. Now fix $j$ and vary $S$ avoiding $j$ to obtain $D_iD_j=0$ for $i\ne j$ by the same argument. Thus the $D_i$ are projections by (10), each of trace $1/N$ by exchanging labels in the trace sums.

### Extracting the three-color obstruction

Write $V=\sum_{i\in A}D_i$ and use the added vertex names for their projections. The disjointness neighbors force $U_{v,P}$ to be supported in $V+\sum_{i\in P}D_i$, and similarly for $W_{v,Q}$. Indeed every outside label occurs in a disjoint $m$-set since $N-m-2\ge m$.

If every vertex trace is at least $m/N$, the projections

$$
L_{v,P}=V\wedge U_{v,P},\qquad M_{v,Q}=V\wedge(1-W_{v,Q})
$$

have traces at least $1/N$ and at most $1/N$, respectively. For the first use the rank cost of projecting onto the $m-1$ coordinates outside $V$, as in §5. For the second use that $M_{v,Q}$ and $W_{v,Q}$ are orthogonal inside a support of trace $(m+1)/N$. For disjoint $P,Q$ the first projection lies in the second, so they coincide by faithfulness. Any two $(m-1)$-sets differing by one exchange have a common disjoint $(m-2)$-set in $B$ since $|B|\ge2m-1$. Connectivity by exchanges shows that $L_{v,P}=L_v$ is independent of $P$. For an edge $vw$ choose disjoint $P,P'$, obtaining $L_v L_w=0$. In the corner of $V$ with trace normalized by $3/N$, all these projections have trace $1/3$. This is impossible for a trivial word.

If $r_*(G)\ge1/q$, the limit construction of §3 gives precisely such a representation with traces at least $1/q$. The disjointness bound precludes a larger value. This proves the dichotomy. Nontrivial words are not recursively enumerable, since trivial ones are enumerable and the word problem is undecidable. A computable positive lower bound on the gap when positive would let one semidecide the equality instances by searching finite equal-rank real projection representations with rank fraction strictly above $1/q$ minus a smaller positive rational bound. For fixed dimensions the existence test uses only real polynomial equalities and inequalities. The affirmative finite approximations suffice, and in the negative case $r(G)\le r_*(G)$ rules out a false hit.

Finally, when the fixed-capacity theorem supplies a matching graph $Y$, take the disjoint union of our graph with $\overline Y$. The complementary graph is the join used in §5 there. The negative obstruction survives by restriction. The positive finite approximations combine by repeating to common rank and padding to the larger ambient dimension. The independence, Lovász and capacity statements follow from the cited join argument. This completes Theorem 3.

The arguments are informal. The metric realization uses the signed-mixture observation theorem. The algebraic independence, finite graph realizations and word obstruction use the cited graph constructions. The tracial upper bounds above are proved for these families only. No identification of the exact and vanishing-error optima for arbitrary graphs is needed.
