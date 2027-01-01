# Algebraically independent ranks from one three-entry pattern

There is a sequence of graphs with algebraically independent projective ranks for which the following extremely restricted vectors suffice. Each vector has precisely three nonzero entries, of absolute values

$$
\frac1{\sqrt{2}},\quad \frac{1}{2},\quad \frac{1}{2} .
$$

At each vertex the columns may even be selected from a full basis built from one fixed four-by-four matrix, as shown in §7. The same infima are obtained by fractional Haemers bounds on the complements over every field of characteristic different from two. In characteristic two the bounds exceed those numbers by at least one. The same gap holds over the reals for **flat vectors of arbitrary odd support size**, even with different sizes in the same representation.

There is also a sharp distinction between real and rational amplitudes. Rational unit vectors with at most three nonzero entries always give fractional coloring. Thus the algebraic independence here uses only a quadratic extension of the rationals but cannot be obtained by any rational alphabet of the same sparsity.

## 1. Parameters and statements

In a representation of a nonempty finite graph $G$, each vertex receives $l$ orthonormal columns in dimension $D$, with orthogonal column spaces on adjacent vertices. The infimum of $D/l$ is projective rank $\xi_f(G)$. Complex and real spaces give the same value by realification. Write $\rho_k(G)=\mathcal H_f(\overline G;k)$ for the version with rank-$l$ idempotents over a field $k$, with both products zero on every edge. Indeed factor each idempotent as $U_i V_i$ with $V_iU_i=I_l$. The blocks $V_iU_j$ give a fitting matrix for the complement of rank at most $D$. Conversely factoring a fitting matrix gives these idempotents.

**Theorem 1.** For each integer $c\ge3$ put

$$
g_c(z)=\sum_{i\ge0}c^{-i}z^{2^i},
\qquad
\theta_c=\frac1{1+2g_c(1/2)} .
$$

There are effective finite graphs $G_c$ and integers $N_c$ with

$$
\xi_f(G_c)=\rho_k(G_c)=\inf_F\rho_F(G_c)=N_c-\theta_c
\quad(\operatorname{char}k\ne2).
$$

These numbers are algebraically independent over $\mathbb Q$. Their projective rank infima persist with the exact three-entry pattern above, with arbitrary signs, even with the fixed block rule of §7. They also persist with precisely three entries from the Gaussian rational alphabet consisting of two entries $\pm1/2$ and one entry $(\pm1\pm i)/2$. For every field $k$ of characteristic two,

$$
\rho_k(G_c)\ge N_c+1 .
$$

This last lower bound holds also for representations by idempotents integral in any common local subring of the coefficient field with residue characteristic two. In particular it holds for real orthonormal columns flat on odd supports. None of the displayed projective rank optima is attained in finite dimension. One can increase the gap to any prescribed positive integer, separately for each $c$, by increasing the penalty in §5.

The numerical input and the passage from variable to equal ranks come from [Algebraically independent projective ranks and fractional Haemers bounds](../TranscendentalGraphRanks/Proof.md), denoted T. We change the encoding of its shift relations. In particular the proof does not assume that the projections from its word-sum construction are sparse. The other ingredient is the fixed-side multiplication square of [Three coordinates suffice, §§3–5](../Instant/Rank.md), denoted R. We need its algebraic action over general fields and a way to impose equalities on specified domains.

## 2. Arithmetic at two

**Proposition 2.** For any graph, the projective rank with rational real columns of support at most three is its fractional chromatic number $\chi_f$, with attainment. More generally this holds over any subfield of the reals admitting a field embedding into the 2-adic field $\mathbb Q_2$. At each feasible pair $(D,l)$ there is a coordinate representation at that same pair.

**Proof.** A rational unit column of support at most three has odd common denominator in lowest terms. Otherwise the sum of at most three integer squares is divisible by four, forcing every numerator even. With odd denominator the same congruence forces exactly one odd numerator. More generally embed in $\mathbb Q_2$ and clear any negative valuations by the smallest nonnegative power of two. A positive power gives the impossible first congruence modulo four. Thus reduction modulo two gives precisely one nonzero entry. Orthogonality implies that columns at a common vertex or on opposite ends of an edge reduce to distinct coordinate axes. This is a coordinate representation. Conversely such representations use only zeros and ones. The infimum is $\chi_f$ by taking the independent sets of vertices using each axis, or clearing denominators in a rational optimal fractional coloring.

There is a different arithmetic restriction even when the vectors themselves are not rational. A rank-$l$ idempotent over a local subring of a field still has rank $l$ over the residue field. Its characteristic polynomial is $t^{D-l}(t-1)^l$ and an idempotent splits into image and kernel in every characteristic. All annihilations survive. For a real flat unit column on $s$ axes the rank-one projection has entries $0,\pm1/s$. For odd $s$ these lie in the rationals integral at two, and this holds also for sums of the rank-one projections. This will prove the arithmetic gap once we prove the characteristic-two bound.

## 3. The shift problem

We record the specific parts of T, §§3–5 used below. A partial map $T$ has the form $uP$ for an invertible word $u$ and an idempotent $P$. Its reverse is $Pu^{-1}$. Its domain and range projections are $P$ and $uPu^{-1}$. We will only use words that are permutations in the witnessing models. For the upper estimates over fields, word letters can be required to be involutions, by using a pair of involutions for each permutation. The reverse on expressions reverses products and fixes the letters and the original events.

Partition identity into $F,E_1,\ldots,E_c$. Use a partial shift $T_0$ within $F$ of range $Q$, and $S_j$ within $E_j$ of range $R_j$. Write $S=S_1$, $R_1=R'$. Containment of projections means absorption in both orders. In addition use these maps and equations, including their reverses.

1. $V_j$ maps $E_1$ onto $E_j$ and $S_j V_j=V_j S$ for $j>1$.
2. Partition $F$ into $F_1,F_2$. The map $W_j$ takes $Q$ onto $F_j$, with $T_0 W_j=W_j T_0 Q$ for $j=1,2$.
3. $U$ maps $F+R'$ onto $\sum_j E_j$, with

$$
\left(\sum_j S_j\right)U=U(T_0+S^2R').
$$

All partial maps have prescribed initial and final events, allowing the indicated sums. Use a separate original event for each domain needed.

The estimate of T, §4 is as follows. In dimension $D$ over any field with two invertible, if the ranks of the residuals of the system are at most $\eta$, then

$$
|\operatorname{rank} F-D\theta_c|\le C_c\eta
\tag{1}
$$

for an effective constant. Here too all sign and event identities are included. To recall why this estimate is linear, put $f(h),a(h)$ equal to the ranks of the $h$th powers of $T_0,S$, using $F,E_1$ at zero. Intertwining and reversing, with telescoping on powers, gives

$$
f(0)+ca(0)=D+O(\eta),\quad
f(h)=2f(h+1)+O((h+1)\eta),\quad
ca(h)=f(h)+a(2h+1)+O((h+1)\eta).
$$

For the middle identity the two copies of $T_0 Q$ have $h$th power of rank $f(h+1)$ up to the stated error, since $Q$ is the range of $T_0$. For the last use the same rule on $S^2 R'$ and the direct sum of the $S_j$. Iteration gives $f(h)=2^{-h}f(0)+O((h+1)\eta)$ and the remaining iteration along $h=2^i-1$ has summable errors since $2/c<1$. This gives (1).

The models of T, §5 have diagonal coordinate events and permutation words. All the required matches are exact except that the two subevents of $F$ miss a part of dimension $o(D)$. Explicitly the chain multiplicities are proportional to

$$
X=\sum_{t=1}^k 2^{k-t}[t],\qquad
Y=\sum_{j\ge0}c^{-j-1}B^j X,\qquad
B[t]=[\lceil(t-1)/2\rceil]+[\lfloor(t-1)/2\rfloor]
$$

with $[0]=0$. Place $X$ on $F$ and $Y$ on each $E_j$, clearing denominators. The ordinary forward chain shifts work because $cY=X+BY$. The shortened $X$ chains taken twice fill precisely the chains below length $k$ in $X$, so the missing fraction is at most $k/2^{k-1}$. Matching the chains gives the partial bijections, extended arbitrarily to permutations. Every permutation is a product of two involutions by reversing cycles. These models have $\operatorname{rank} F/D\to\theta_c$ by (1).

## 4. Reading a word on part of its domain

We build a finite system of partitions and conflicts. Entries are called events. A partition means idempotents annihilating one another in both orders and summing to identity. A conflict requires both products zero. A context for a list of binary signs has one event per allowed joint answer. Conflicts against inconsistent individual signs identify the marginal sums with the individual events, by multiplying the two partition sums. A sign is its positive event minus its negative event. No division is used in identifying marginals. In the following algebraic decoding we work in any unital algebra over $\mathbb Z[1/2]$.

**Squares.** Use the square of R, §3, with first four entries $a,b,c',d$ in the upper left two-by-two array. Each row and column is a context of product $+1$ except the last column of product $-1$. The square forces $a,d$ and $b,c'$ to anticommute, with the other pairs commuting. Indeed the remaining entries in reading order are $ab,c'd,ac',bd,(ac')(bd)$, with $(ac')(bd)=-(ab)(c'd)$, giving the assertions by cancellation and commutation of $ab,c'd$. These relations also suffice by the same formulas.

Start with $(a,b,c',d)=(X_1,X_2,Z_2,Z_1)$. Write $e_{uv}$ for the four joint $Z_1,Z_2$ events with signs $(-1)^u,(-1)^v$. The commuting flips $X_1,X_2$ transport them by changing bits. Thus the algebra is a four-by-four matrix algebra over the corner $e_{00}$, using the matrix units

$$
X_1^u X_2^v e_{00} X_2^{v'} X_1^{u'}
$$

from $(u',v')$ to $(u,v)$. In particular every data entry repeated on all four diagonal blocks is an explicit polynomial in the generators whenever the given matrix is. Reversal exchanges the matrix units.

For a word symbol $s$ introduce a square $(H_s,X_2,Z_2,Z_1)$. It forces $H_s$ to flip the first bit by an invertible data entry $U_s$ from zero to one, with inverse on the return, independently of the second bit. Indeed the anticommutation with $Z_1$ and commutations with $Z_2,X_2$ force that form, and $H_s^2=1$ gives invertibility. The empty word uses $X_1$.

Impose products as in R. Use a shared $B_s$ in squares $(A,Z_2,B_s,Z_1)$ with fresh $A$. The first row contains $A,Z_2$ and the second contains $B_s,Z_1$. Thus $A$ flips the first bit and $B_s$ the second. Conditional comparisons fix the horizontal forward maps $H_0',H_1'$ on bits $v=0,1$ to specified horizontal symbols, and the left vertical forward map on $u=0$ to identity by comparison with $X_2$. Such comparisons are conflicts of joint answers with disagreeing individual answers on the indicated control bit. Multiplying out the partitions gives equality on the control subspace in both orders. The right vertical map $V_s$ satisfies $V_s H_0'=H_1'$ by commutation. With $H_0'=1,H_1'=U_s$ identify $V_s=U_s$. With $H_0'=U_t,H_1'=U_w$ impose $U_sU_t=U_w$. Prefixes and comparison of final horizontal symbols now impose arbitrary word equalities. The reverse of the repeated data entry $U_s$ is its inverse since the reflection is fixed by reversal.

**Masks.** Use signs for the coordinate events, including $F$. For an event $P$ use a data symbol $z_P$ with square one and set $P=(1+U_{z_P})/2$ in the data algebra. Conjugates by words represent the transported events. Any finite list of these sign words can be required to commute by using a joint context of $X_1$ and their horizontal reflections. For a sign word $z$ the decoded sign $X_1 H_z$ is just $U_z$ repeated four times, since $U_z^2=1$. Conflicts enforce truth tables on these bits. More precisely, keep the whole joint partition and require a forbidden outcome to conflict with a singleton unit. Any Boolean combination of the bits can be read as a binary event by adding its two outcomes and conflicts with inconsistent joint answers. In particular designate an event $p_F$ reading $F$ in all four blocks.

Here we may impose mutual commutation on every finite list of masks that occurs. In the witnessing models all transported events are diagonal. A product of partial words is again a word times a mask, by

$$
(uP)(vQ)=uv(v^{-1}Pv)Q .
$$

Use the masks for all domain, range, partition and inclusion relations of §3. For example a prescribed range $Q$ of $uP$ is enforced by the equality of the masks $uPu^{-1}$ and $Q$. This also gives the reversed product equations for a partial map. Sums of disjoint masks are unions. In the last intertwining equation the separate terms on either side have disjoint input domains within that side. On the left these are pulled back by $U$ from the separate $E_j$ supports, and on the right the supports lie in $F$ and $R'$. In the other intertwining equations there is only one term per side. Thus equality of the domain unions is a Boolean condition. On intersections of domains of opposite terms it remains to impose

$$
uP=vP
\tag{2}
$$

for the intersection mask $P$ and two invertible words $u,v$.

Use the joint context containing $X_1$ and the sign words determining $P$. When its decoded bits place the answer in $P$, require its $X_1$ sign to agree with the individual $H_{v^{-1}u}$ sign. Indeed the two sums of context answers in this event with $X_1$ sign $\pm1$ are the repeated mask times $(1\pm X_1)/2$. The conflicts give $H_{v^{-1}u}P=X_1P$ and the reversed equality, viewing $P$ as repeated. On the forward block this gives (2). Conversely permutation words agreeing on the domain give these conflicts since $v^{-1}u$ and its inverse both fix that domain pointwise. This test needs no reflection for a long sum of words.

It follows that the repeated data matrices satisfy every relation in §3 and their reverses. Indeed the defining partition and conflict relations are invariant under reversal. All decoded signs of involutions and their events are fixed by it, so reversing the deductions gives the required opposite equations.

## 5. Paying for violations

Let $H_0$ have the events as vertices and all conflicts and within-partition pairs as edges. Use distinct event names in each partition. We can use fresh names for repeated measurements, with conflicts to identify their parts. Let $b$ be the number of partitions, counted with multiplicity. In a packing of $H_0$ by arbitrary idempotents $P_i$ in dimension $D$ over a field, ranks need not be equal. Put

$$
\delta=\sum_{\text{partitions }L}\left(D-\sum_{i\in L}\operatorname{rank}P_i\right).
$$

Every summand is exactly the rank of the defect of the sum identity because of the edge products. There are effective positive integers $K_1,K_2$ such that

$$
\begin{aligned}
\operatorname{rank}P_{p_F}&\le D\theta_c+K_1\delta
      &&(\operatorname{char}k\ne2),\\
D&\le K_2\delta &&(\operatorname{char}k=2).
\end{aligned}
\tag{3}
$$

Indeed in the unital free algebra over $\mathbb Z[1/2]$ modulo the partition and conflict relations all the identities decoded in §4 are exact. Every residual is therefore a finite sum of left and right multiples of defining relations. Such expressions can be obtained effectively by searching finite polynomial identities. Evaluating them on the packing gives rank errors at most a constant times $\delta$. Use (1) on the repeated matrices in the **whole** dimension, avoiding any need to choose a corner when relations are inexact. This proves the first estimate.

For the second estimate, already the calibration square is impossible in characteristic two. In each of its six lines the sum of the three negative events is the parity of the prescribed line times identity. This follows by writing each event as the sum of the matching joint events. Summing the six equations counts every negative event twice and the identity once. Thus the identity lies in the relation ideal over $\mathbb F_2$. The same finite rank argument proves the second estimate.

Take an integer $K\ge\max(K_1,2K_2)$. Replace each vertex $i$ by independent copies in number $K$ times its number of partition occurrences, plus one extra copy at $p_F$. Put all cross edges above each edge. Call the result $H$. Write $s(H)$ for the supremum of the sum of the vertex ranks divided by dimension, in the model under consideration. By selecting a maximum-rank copy per vertex, its numerator is bounded by the maximum of

$$
K(bD-\delta)+\operatorname{rank} P_{p_F}.
$$

Consequently $s(H)\le Kb+\theta_c$ in characteristic different from two and $s(H)\le Kb+1-K/K_2\le Kb-1$ in characteristic two. In particular we can replace the final one-unit deficit by any positive integer $h$ by taking $K\ge(h+1)K_2$.

## 6. Sparse packings with the matching value

Take the chain models from §3. Every original sign is a diagonal sign or an involutive permutation, every word is a signed permutation, and the masks are diagonal. Make the fourfold amplification and use the squares and measurements of §4 over the reals. Each individual partition and each context is genuine, including the complement and union readouts. The only failure in the chain models is the omitted tail in the partition of $F$. A Boolean violation there is supported on a subspace of dimension $o(D)$, where $D$ now includes the amplification. In particular forbidden assignments that should conflict with a singleton have total rank $o(D)$. All word comparisons are exact on the specified domains, since the partial bijections match entire chains on those domains. Equivalently one can discard the missing coordinates and their preimages under the finitely many words in the tests, still $o(D)$ coordinates. Thus the product of the projections on each edge has rank $o(D)$.

For precision about the bases, use the common change of R, Lemma 3. In the fourfold amplification write the two bits as $(u,v)$. At each data coordinate apply the normalized two-by-two Hadamard transform to the two axes with $u=0$, called left axes, and keep the axes with $u=1$, called right axes. Each question has a full orthonormal basis refining its outcomes, with the following two possibilities on each four-axis block.

* All four vectors have the three-entry pattern of §1. The largest entry in each vector is on one side, the two other entries on the opposite side.
* There are two singleton columns on one side and two columns with entries $\pm1/\sqrt{2}$ on the same pair of axes on the other side.

Indeed the two coordinate flips of each square act transitively on four axes and the two left axes there have the same data label because the left vertical map is identity. Sign contexts use diagonal data signs and preserve each four-axis block of the data basis. Within a block the underlying permutations of a question act by translations of the two bits. A joint eigenvector on any transitive orbit has constant absolute entries, since all these operators are signed permutations. A four-element orbit or two mixed pairs give the first case after rotation. The trivial subgroup and the vertical flip give the second. Boolean answer groupings use the same joint basis. These facts apply also to the auxiliary entries of the squares since they are products of the square reflections. For singleton unit questions choose either permitted full basis.

In particular every nonzero inner product between any two chosen basis columns has magnitude bounded below by an absolute positive constant, since supports have size at most three and the entry set is fixed and finite. For an edge with projections $P,Q$ the sum of squared absolute inner products is $\operatorname{Tr}(PQ)\le\operatorname{rank}(PQ)=o(D)$. Delete all participating columns of every nonzero pair. The fixed finite number of edges means each vertex loses only $o(D)$ columns. All conflicts now hold exactly. Keep the full old bases as records of the selected subsets.

This packing has partition deficits $o(D)$ and readout rank $D\theta_c+o(D)$, using (1) on the original chain models. Repeating it on the copies in $H$ gives

$$
s(H)=Kb+\theta_c
\tag{4}
$$

over the reals. We will produce the equal-rank witnesses directly before transferring to other fields.

## 7. The extra dimensions in the layer construction

Write $n=|V(H)|$ and $L=n$. Use the layer graph of T, §2. Take a clique of $L$ anchors. Each layer $j$ has a copy of $H$ with vertices $(i,j)$ adjacent to all anchors except $j$. Across layers join exactly pairs with different first indices. Denote this graph by $G_c$.

The layer lemma of T, §2 gives, in each model separately,

$$
\rho_k(G_c)=L+n-s(H),
$$

and the same identity for projective rank with the orthogonal packing value. In particular the characteristic-two lower bound follows with $N_c=L+n-Kb$. This lemma applies to general idempotents, including nonsymmetric ones. For the upper construction, from a packing in dimension $D$ with ranks $r_i$, use $L$ mutually orthogonal anchor spaces of dimension $D$ and a private space of dimension $D-r_i$ for each $i$. At $(i,j)$ take the packing space of $i$ inside anchor $j$ together with the entire private space of $i$. This gives common rank $D$ and ratio $L+n-\sum_i r_i/D$.

We now use these private dimensions to ensure that **every selected column has exactly three entries**, even for vertices whose rank before the layer construction was very small. First take four identical copies of the packing in orthogonal direct sum, so every relevant count is divisible by four. Keep the notation $D,r_i$ for the new dimensions.

Fix $i$. In the old full basis the counts of singleton and pair columns are equal, summing over all blocks. Among the $r_i$ selected columns let these counts be $s,p$. Since the unselected columns supply the opposite imbalance,

$$
|s-p|\le D-r_i .
$$

Keep the existing three-entry vectors. Match as many singletons with pairs as possible, without regard to which side the two occupy. For the real version their supports are disjoint because all singletons come from axes disjoint from all pair supports within this full basis. In the private space use $p-s$ extra singleton axes if $p>s$, or $s-p$ extra pair columns if $s>p$, using two Hadamard columns for every two axes in the latter case. This matches all remaining singletons and pairs. Replace every matched singleton $e$ and pair vector $v$ by the two columns

$$
(e+v)/\sqrt{2},\qquad(e-v)/\sqrt{2} .
\tag{5}
$$

The result is orthonormal and spans exactly the original selected space plus the used private axes. The unused private dimension is divisible by four. On groups of four use the orthogonal matrix

$$
\frac{1}{2}
\begin{pmatrix}
\sqrt{2}&-\sqrt{2}&0&0\\
0&0&\sqrt{2}&-\sqrt{2}\\
1&1&1&1\\
1&1&-1&-1
\end{pmatrix}.
$$

Use this matrix also on all anchors. This proves the real assertion by (4).

For the Gaussian rational and field assertions we ensure the large entry is always opposite the two small entries under a common marking of the axes. In the preceding matching work **separately** for left singletons with right pairs and for right singletons with left pairs. In the full basis the counts are balanced in each class separately by §6. Thus the sum of the two absolute imbalances is still at most $D-r_i$, by counting the unselected columns in the two disjoint classes. Use the same private construction, marking new axes on the required side. All layers for this $i$ use identical copies of its packing basis, so its private marking is common. In remaining groups and the anchors take two axes on either side, possible because every original block had two of each. This yields the promised pattern of sides.

**One fixed block rule.** The preceding witnesses can be required to use at each vertex a subset of a full orthonormal basis made of signed row and column permutations of the displayed four-by-four matrix. This is a further condition on how the supports meet. We explain the completion because the selected subsets in §6 need not be balanced.

Use the separate matching by sides just described. Each old block consisting entirely of three-entry columns already has the required form, by the sign argument in R, §6. For each two-axis support used in (5) either both pair columns or only one of them is selected. In the first case group its two axes with the two singleton axes assigned by the matching. In the second, group its axes with its assigned singleton and one fresh unused axis. Use the other Hadamard column on the pair and that fresh singleton to complete the four-axis basis by (5), leaving both extra columns unselected. Such axes are always available for the vertex $(i,j)$. It uses only anchor $j$ and its own private space. Inside all these spaces it started with at most $D$ selected columns, so at most $D$ fresh axes are needed, and one other anchor supplies $D$ untouched axes. No consistency of **unselected** columns between different vertices is required. The prescribed sides matter for the selected columns in the field transfer, and the fresh axes may be used in the real completion regardless of their sides.

The resulting blocks are disjoint within the vertex, since every matched singleton uses its own axis disjoint from all pair supports. Formula (5) gives exactly the displayed matrix up to the allowed signs and permutations. The remaining number of unused axes is divisible by four by the initial amplification. Complete them with arbitrary copies of the matrix. At the anchors themselves use whole blocks on the anchor space and arbitrary blocks on its complement. This proves the block claim without changing a single selected projection.

For the Gaussian rational witnesses multiply the left rows by $(1+i)/\sqrt{2}$. For each vector whose large entry is on the right multiply that column by the conjugate phase. The two small entries are now real and the large entry has the required Gaussian rational form. The common row transformation preserves all edge equations.

For a field of characteristic different from two, start instead with the real witnesses. Divide all left rows by $\sqrt{2}$ and use diagonal weights two on the left and one on the right. This preserves the form. Scale each column separately to have unsigned entries $1$ on the left and $1,1$ on the right, or $1,1$ on the left and $2$ on the right, according to the side of the large entry. The squared lengths are four and eight. All orthogonality identities are now integer identities and these lengths stay nonzero over the field. For a matrix $U$ of selected columns with diagonal weight matrix $M$, use the rank-$D$ idempotent

$$
U(U^{\mathsf T} M U)^{-1} U^{\mathsf T} M .
$$

Both edge products vanish. This gives the matching upper bound over every such field, including characteristic three.

Finally T, §3 proves algebraic independence of the $\theta_c$ by the Mahler series above. Subtraction from the integers $N_c$ preserves algebraic independence. No finite ratio equals any of these optima. This finishes Theorem 1.

## 8. Rank distance from integral fitting matrices

The arithmetic gap also excludes large cancellations of denominators. Let $h$ be the chosen integer deficit in §5, let $v=|V(G_c)|$, and let $M$ be any fitting matrix for $\overline{G_c}$ over a field $F$ with diagonal blocks $I_l$. Fix any local subring $\mathcal O\subset F$ with residue characteristic two. If $A$ is an arbitrary matrix over $\mathcal O$ of the same size, then

$$
\operatorname{rank}_F(M-A)
\ \ge\
\frac{(N_c+h)l-\operatorname{rank}_F M}{1+v^2}.
$$

Indeed put $t=\operatorname{rank}_F(M-A)$. Reduction of $A$ has rank at most $\operatorname{rank}_F M+t$ by the minors. Each block required to be zero or identity differs from its prescribed value after reduction by rank at most $t$, again by the minors. Correcting all these blocks raises rank by at most $v^2t$. Apply the characteristic-two bound to the resulting fitting matrix. Thus along every optimizing sequence in characteristic zero admitting such a subring, the distance in rank from **every** integral matrix is bounded below by a positive multiple of the block size.

Likewise, in any real orthonormal representation of dimension $D$ and common rank $l$, let $b_i$ count the columns at vertex $i$ whose rank-one projections fail to be integral in a common such ring. Deleting them and thinning to rank $l-\max_i b_i$ gives

$$
\max_i b_i\ge l-\frac{D}{N_c+h}.
$$

This holds trivially if the retained rank is zero. Thus at some vertex a positive fraction of the columns must escape integrality along any optimizing sequence, even if the coordinates or the local ring change with the representation.
