# A graph normal form for noncommutative rank optimization

## 1. Two exact transfers

Fix a list of rectangular polynomial matrices $M_i$ in finitely many noncommuting letters, with coefficients in $\mathbb Z[1/2]$. Evaluate the letters at arbitrary $m$ by $m$ matrices over a field $K$ of characteristic different from two, for any $m\ge1$. Constants use the identity. Let
$$
 r=(m,\operatorname{rank} M_1,\ldots,\operatorname{rank} M_s)
$$
denote the resulting rank vector. All ranks and operations on ranks are ordinary integers or reals regardless of characteristic.

Let $B$ be a rational linear form on the rank vectors with a specified lower bound $B(r)\ge b m$, $b>0$ rational. The same construction will work in every indicated field where this promise holds. Examples include $B=m$ and $B=m+\sum_i\operatorname{rank} M_i$. Let
$$
 \mathcal R_K=\{r/B(r)\},\qquad
 \gamma_K=\sup_r\min_{1\le j\le t}\frac{A_j(r)}{B(r)}
$$
for any nonempty finite list of rational linear forms $A_j$. The set uses actual finite matrices. No closure is implicit.

For a finite simple graph $J$, a packing consists of idempotents $E_v$ of a common size $d\ge1$ such that $E_v E_w=E_w E_v=0$ along the edges. Its profile is $(\operatorname{rank}E_v/d)_v$. Write $\mathcal P_K(J)$ for all such profiles and $s_K(J)$ for the supremum of their coordinate sum. Write $H_K(G)$ for the fractional Haemers bound, the infimum of rank divided by block size for square block matrices with identity diagonal blocks and zero blocks in both directions on distinct nonedges.

**Theorem 1 (profiles).** The set $\mathcal R_K$ is a linear image of an exposed face of $\mathcal P_K(J)$ for a single effectively constructed graph $J$. The statement holds both before closure and with both sets closed. One can use a positive integer multiple of coordinate selection for the linear map. The face can maximize the unweighted sum on a 2-degenerate graph of maximum degree 27 and any prescribed girth (§4a). If a packing profile misses the defining maximum by $\delta$, the image of the profile is within $C\delta$ in maximum norm of an actual normalized rank vector in dimension at most $d$. Conversely every actual rank vector normalized as above is realized on the face in dimension at most $Cm$.

**Theorem 2 (sharp values).** There are effectively constructed finite simple graphs $L,G$ and integers $a,c$ such that simultaneously
$$
 \gamma_K=s_K(L)-a=c-H_K(G).
$$
One may require maximum degree fourteen, degeneracy at most two and any prescribed girth for $L$. For $G$ one may require that the independence number, Shannon capacity and Lovász number coincide at a specified integer. Each of the three optima is attained in finite dimension exactly when the others are. At **every** accuracy $\epsilon>0$, the least sizes giving error at most $\epsilon$ agree within constant factors independent of $K,\epsilon$. Sizes mean $m$, packing dimension and fitting block size, respectively. Here $c$ is a shift and need not equal the independent set size.

All constants can be computed from the data and the promise bound. If the promise holds in every characteristic different from two, the graph $G$ can moreover be taken with $H_K(G)>c+\sup_{K'\,:\,\operatorname{char} K'\ne2}|\gamma_{K'}|$ in characteristic two. Thus taking the infimum of its bound over all fields gives the same shifted supremum as using all fields of characteristic different from two.

These descriptions go both ways. For packing profiles use letters $X_v$, impose $X_v^2-X_v=0$ and $X_vX_w=0$ on ordered edges by setting the sum of their normalized error ranks to its minimum zero, and read the ranks of $X_v$. This describes the actual profile set. For the numerical description $c-H_K(G)$ use one polynomial matrix having the required identity and zero blocks, with a distinct free letter in every remaining block, and the objective $c-\operatorname{rank}(M)/m$. Thus even maxima of the indicated minima with signed coefficients and variable denominators admit a normal form with just one fitting matrix and an integer shift.

The proof builds on [Ganz, *Real algebraic closure and universality of fractional graph ranks*](https://hexagonmath.org/2612.09426v1), denoted [A], and [Grenfell, *A finite graph with a noncomputable fractional Haemers bound*](https://hexagonmath.org/2701.00550v1), denoted [B]. We need the algebraic signs-to-events theorem and equal-rank construction of [A], and adapt the four-corner argument of [B, §6]. No computational gap theorem or noncomputability assumption is used.

## 2. Rank comparisons with a variable unit of normalization

Multiply all the forms $B,A_j$ by the same positive integer $h$ to clear denominators and ensure $D=hB\ge m$. Write $r_0=m$. From the fixed matrix sizes there is an integer $C_0$ with
$$
 m\le D(r)\le C_0m,\qquad 0\le r_i\le C_0m.
$$
We shall impose finitely many polynomial matrix equations of ordinary ambient order $N$, with designated output variables $T_j$ that can be diagonal idempotents in exact constructions. In approximate assignments call the largest unnormalized rank of any equation error $\eta$.

A comparison $\operatorname{rank}U\le\operatorname{rank}V$ is imposed by $U=YVZ$ with fresh auxiliary rectangular matrices, whose entries in block notation are new letters. This works by rank factorization. With error of rank at most $e$, the comparison holds up to additive $e$. Thus integer linear inequalities in ranks, including signed coefficients and the ambient order, are imposed by block sums, moving negative terms to the other side. Equalities use both directions. If needed use a zero block for an empty sum. A fixed finite block equation is just its individual entries as equations, with full rank error at most the sum of their error ranks.

Impose $E^2=E$ and evaluate all original matrices on $EX_iE$ with $E$ in place of the identity, including for the rank $r_0$. Write $r'$ for the ranks so obtained on the ambient space and impose $D(r')=N$ by comparisons. There are two possible output specifications.

* For profiles choose an integer $l\ge C_0$. Impose $l\operatorname{rank} T_i=r'_i$ for $0\le i\le s$.
* For optimization choose an integer $u\ge1$ with $|h A_j(r)|\le uD(r)$ for all $j$, using the size bounds. Impose
$$
 2u\operatorname{rank} T\le h A_j(r')+uD(r')\quad(1\le j\le t)
$$
on a single output $T$.

Impose idempotence of each output. Given the original tuple, repeat by direct sum $l$ times for profiles or $2u$ times for optimization, take $N$ equal to $D$ of the repeated rank vector and use its repeated input space as the corner of $E$. Thus $N$ is bounded by a fixed multiple of $m$. All prescribed profile ranks or the largest allowed output rank are integers between zero and $N$. The outputs can be chosen simultaneously diagonal. The rank comparisons then lift exactly.

Conversely suppose the equations hold with rank error $\eta$. Replace $E$ by an idempotent $E'$ differing by rank at most $\eta$. Indeed $\ker(E^2-E)$ is invariant, with idempotent action, so extend its restriction by zero on a complement. Evaluations of each fixed polynomial change in rank distance by at most a fixed multiple of $\eta$, by telescoping products and adding the block estimates. Read the original tuple on $\operatorname{im}E'$ by restriction of the compressed letters. The resulting rank vector $r$ agrees with the corrected ambient ranks, since everything is zero off the corner. In particular
$$
 |D(r)-N|\le C_1\eta .
$$
If the corner is zero this forces $N\le C_1\eta$ and one may use an arbitrary original tuple of size one in the bounds below. Otherwise use the actual compressed tuple of size at most $N$. The profile outputs satisfy
$$
 \left|\operatorname{rank}T_i-N\frac{r_i}{lD(r)}\right|\le C_2\eta .
$$
For optimization put $f(r)=\min_j A_j(r)/B(r)$ and $\theta(r)=(f(r)+u)/(2u)\in[0,1]$. Then
$$
 \operatorname{rank}T\le N\theta(r)+C_2\eta .
$$
Indeed the block inequalities hold up to fixed multiples of $\eta$, and replacing $D(r)$ by $N$ outside each normalized fraction costs at most $C_1\eta$ since all the fractions used are between zero and one. All constants here and below are uniform and effective by the indicated finite sums and products of bounds.

## 3. Packing graphs with a controlled face

Here are the details passing from ordinary matrix equations to packings. They apply separately to either output specification. For signs, meaning involutions, impose the reversal of each equation as well, reversing products and fixing letters and scalars. Work over $\mathbb Z[1/2]$.

Take signs $Z_1,Z_2,X_1',X_2'$ commuting across indices and anticommuting in the pair at each index. Put
$$
 P_\sigma=(I+\sigma_1Z_1)(I+\sigma_2Z_2)/4,\qquad
 P=P_{(+,+)},\qquad U=X_1' .
$$
Impose explicitly $P_\sigma P_\tau=\mathbf1_{\sigma=\tau}P_\sigma$ and $X_i'P_\sigma X_i'=P_{\sigma^{(i)}}$ for the flip $\sigma^{(i)}$ of sign $i$. Substitute in the expanded ordinary equations as follows. Replace the identity by $P$, each output by $T_*=(I+S_T)/2$ for its own sign, and each other variable $A$ by $P S_A U P$ using another sign. Impose $P T_* P=T_*$ for each output and include the reversals.

Every exact ordinary construction above lifts in dimension $4N$. Use the two bit diagonals and flips in four blocks ordered with $P$ first and $U$ interchanging the first two blocks. Pad each diagonal output by zeros on the other blocks and take $S_T=2T_*-I$. For other variables use
$$
 L_A=\begin{pmatrix}0&A\\ A^{\mathsf T}&0\end{pmatrix},\qquad
 S_A=\begin{pmatrix} L_A&I\\ I-L_A^2&-L_A\end{pmatrix}.
$$
This squares to the identity. The compressed expression reads $A$ in the first block and the reversed expression reads its transpose. Thus the reversed equations hold, because transpose reverses multiplication and the diagonal outputs are symmetric. This is the four-corner construction of [B, §6.1] with several outputs allowed.

For exact signs in size $d$ with sign equation errors of rank at most $e$, each of the four ranks of $P_\sigma$ differs from $d/4$ by $O(e)$. Indeed they differ pairwise by at most $2e$ by the flips. Their sum is at least $d$ since the matrices sum identically to the identity, and at most $d+16e$ by comparing their block diagonal to the block matrix $(P_\sigma P_\tau)_{\sigma,\tau}$ of rank at most $d$. Correct $P$ to an idempotent as in §2 and compress the substituted variables by that idempotent instead. This changes each by rank at most $3e$, using the support equations for outputs. Restricted to the corrected corner, the ordinary equations have errors of rank $O(e)$ by telescoping. Consequently there is an actual original tuple of order at most $d$ with
$$
 \left|\operatorname{rank}T_{i,*}-\frac d4\,\frac{r_i}{lD(r)}\right|\le C_3 e,
 \qquad\text{or}\qquad
 \operatorname{rank}T_*\le \frac d4\,\theta(r)+C_3 e
$$
respectively. An empty corrected corner causes no issue since then $d=O(e)$ and one takes order one. These estimates use no spectral assumptions on approximate solutions.

Apply [A, Theorem 9.1 and §11](https://hexagonmath.org/pdf/2612.09426v1#page=30). The event presentation consists of idempotents with partition lists summing to the identity and conflicts requiring zero products in both orders, including all distinct pairs in each list. Each event occurs in some list. In every unital $\mathbb Z[1/2]$-algebra solution the recovered signs, twice their positive events minus the identity, satisfy the sign system. Conversely exact sign solutions lift by a fixed matrix amplification repeating the positive events on the diagonal. We request the additional characteristic-two contradiction of that theorem.

Let $J$ have events as vertices with the indicated conflicts as edges, $q$ be the number of lists, and $w_v$ be the number of lists containing $v$. In a packing of size $d$ on this graph put
$$
 \Delta=qd-\sum_v w_v\operatorname{rank} E_v.
$$
This is the sum of the ranks of the partition sum errors, since each list consists of mutually annihilating idempotents. In characteristic different from two the recovered signs are exact involutions and their equation errors have rank at most $C_4\Delta$. Indeed in the free associative algebra of the events over $\mathbb Z[1/2]$ each sign residual belongs to the two-sided ideal of the defining relations, by applying the algebra assertion to the quotient. A finite expression as a sum of products of a relation with left and right factors therefore bounds the rank by the number of terms times $\Delta$. In characteristic two apply this same argument over $\mathbb F_2$ to the identity instead, giving $d\le C_5\Delta$. These constants can be found by enumeration of finite algebraic identities as in [A, Lemma 12.1].

In the profile case the functional $w$ takes maximum $q$ by the exact lifts. The selected positive event coordinates multiplied by $4lh$ give precisely $r/B(r)$ on this face by the preceding bounds and $D=hB$. Off the face the error in these scaled coordinates is at most $4lh C_3 C_4\Delta/d$. The exact lifts have dimension at most a fixed multiple of $m$. This proves Theorem 1 before closure. Profiles are closed under rational convex combinations by repetition and direct sum, so their closures are convex. Any point on the maximizing face in the closure is a limit with $\Delta/d\to0$, and the linear estimate puts its selected image in $\overline{\mathcal R_K}$. The converse follows by compactness of the closed profile set. Here an exposed face means a maximizing slice, allowing the whole set. If a proper slice is wanted, a redundant singleton partition on a fresh event suffices.

## 4. Without face constraints

In the optimization case let $v_*$ denote the designated positive event. Choose an integer $M$ with
$$
 M>8u C_3 C_4,\qquad M>8u C_5 .
$$
Give vertex $v$ weight $M w_v+8u\mathbf1_{v=v_*}$. The weighted sum of normalized ranks in a packing is bounded in characteristic different from two by
$$
 Mq-M\Delta/d+2u\theta(r)+8u C_3 C_4\Delta/d
 \le Mq+u+f(r).
$$
Every original tuple gives equality on the right for some packing by the exact lifts. In characteristic two the weighted value is at most $Mq-M/C_5+8u<Mq$. As in [A, §12.3] replace each vertex by an independent set of its weight and each edge by a complete bipartite graph across the copies. Repeating and conversely selecting a largest-rank copy of each vertex transfers these bounds with dimension unchanged.

If desired apply [Exact sparsification of idempotent packings](../GraphRanksAndUniversality/SparsePackings.md) to the resulting graph. This adds an explicitly known integer to the optimum in every fixed dimension after normalization, in every field. Denote the final graph by $L$ and put $a=Mq+u$ plus that shift. In every dimension $d$, each packing score on $L$ minus $a$ is bounded by the score of some original tuple of order at most $d$ in the indicated characteristics. Every original score is achieved or exceeded after translation in dimension at most $Cm$. In characteristic two $s_K(L)<a-u$.

Use [A, Theorem 8.2](https://hexagonmath.org/pdf/2612.09426v1#page=27) with $n=|V(L)|$ layers. The complement $G_0$ of the constructed graph satisfies
$$
 H_K(G_0)=2n-s_K(L).
$$
In fact a packing in dimension $d$ gives a fitting matrix of block size $d$ and cost at most $2n$ minus its score. Conversely a fitting matrix of block size $d$ gives a packing in dimension $d$ scoring at least $2n$ minus its cost, by the elimination proof there. Thus $c=2n-a$ works. The characteristic-two bound follows from $|\gamma_K|\le u$ in the other fields.

Finally for $v=|V(G_0)|$ replace $G_0$ by
$$
 (G_0\sqcup 10v\,C_5)\vee I_{24v},
$$
where $I_t$ is edgeless. As in [B, §6.4], the fractional Haemers bound increases by $25v$ since the bound of the five-cycle is $5/2$ over every field, and independence, Shannon capacity and Lovász number equal $24v$ by $v+10v\sqrt5<24v$. For the five-cycle bound one can use the kernel proof in [Eight independent degrees, §2](../ExactSpectraAndTensorProducts/EightGraphDegrees.md), valid in every characteristic. Passing to this graph doubles fitting block size at most by repeating to accommodate the two-dimensional cycle construction and padding a rank factorization on the join. Conversely restrict to the disjoint union, removing cost at least $25v$ in the cycle blocks with block size unchanged. Increase $c$ by $25v$. All transfers preserve or improve the error, proving the dimension and attainment assertions.

## 4a. The entire profile on an unweighted sparse graph

In Theorem 1 one can even use the face maximizing the **unweighted sum** of all ranks on a 2-degenerate graph of maximum degree 27 and any prescribed girth. The maximum normalized sum is a known integer. We prove this strengthening because exact preservation of a supremum alone does not ensure that coordinates can be read from arbitrary optimizers.

First replace each event by $w_v$ independent copies, as in §4. The new maximum is $q$. In dimension $d$ measure a graph packing's shortfall as the maximum normalized sum times $d$ minus its rank sum. For shortfall $g$ on this first graph, selecting largest copies gives a packing on the event graph with weighted shortfall at most $g$. Each prespecified copy has rank within $g$ of that of its selected copy, by summing these nonnegative differences.

Use the chain construction of [Exact sparsification, §1](../GraphRanksAndUniversality/SparsePackings.md) with eight vertices on each side at a node, except seven on the first $B$ side. Recall that a vertex of degree $k$ is replaced by a chain of $\max(1,k)$ complete bipartite graphs with incidences assigned to distinct nodes. Use **four** matching edges instead of two between consecutive nodes (from earlier $A$ to later $B$), and four between assigned $A$ sides at every old edge. All outside endpoints are distinct since at most eight are needed per side. The maximum degree is nine. The forward packing puts the old idempotent on all $A$ vertices of a chain and its complement on all $B$ vertices, gaining $d$ per $B$ vertex.

At each node $i$ let $a_i,b_i$ be the largest ranks on its two sides, $t_i=d-a_i-b_i$, $c_i$ the number on the $B$ side, and $d_z$ the deficit of vertex $z$ from its side's maximum. After subtracting $d$ per $B$ vertex, the rank sum equals
$$
 \sum_{\text{first nodes }i}a_i-\sum_i c_i t_i-\sum_z d_z .
$$
For each outside matching retain the two edges of smallest combined endpoint deficits. Apply the image and row restriction proof of the cited §1 using just those two edges. The recovered ranks are at most the respective first-node maxima and their total loss from those maxima is bounded by
$$
 \sum_i k_i t_i+\tfrac12\sum_z d_z,\qquad
 k_i=4\ \text{at first nodes},\quad k_i=6\ \text{otherwise}.
$$
Indeed each end of a retained edge costs at most its deficit plus the node slack, since the corresponding space lies in the opposite maximum idempotent's kernel. Each transition and each incidence uses two endpoints per participating node. The retained deficits sum to at most half the total by selection. The earlier proof gives idempotents by taking nonsingular minors of the surviving pairings. Thus the maximum is shifted exactly as claimed. With shortfall $g$ on this graph the preceding graph has recovered shortfall at most $g$, and
$$
 \sum_i(c_i-k_i)t_i+\tfrac12\sum_z d_z\le g .
$$
Consequently the loss in recovered rank from any first maximum is at most $7g$ and the deficit of any prespecified first $A$ vertex is at most $2g$. Its rank is therefore within $9g$ of the recovered one.

Lastly replace each edge by **three** internally disjoint paths of the same sufficiently large odd length $2k+1$, $k\ge1$, with fresh interiors. The extra rank sum is $kd$ per path as in §2 of the cited proof. Indeed, if the internal ranks of each path fall short of $kd$ by $e$, the rank of the endpoint product in either order is at most $e$ by that proof's telescoping estimate. Both endpoint restrictions together therefore cost at most twice the smallest of the three shortfalls. With $S$ the total path shortfall, this costs at most $2S/3$ over all edges. Hence the new shortfall $g$ dominates $S/3$, the recovered shortfall is at most $g$ and any old vertex loses at most $2g$ in rank. The degree is at most 27. Every cycle traverses at least two paths and every subgraph with edges has a vertex of degree at most two.

Read a fixed first $A$ vertex of a fixed copy for each designated event. In the forward construction all these ranks are preserved. In the reverse direction each differs from the corresponding recovered event rank by at most $(2+9+1)g$ and the recovered weighted shortfall is at most $g$. Combining with §3 proves both the exact and quantitative conclusions, also after closure. All three graph operations kept the dimension unchanged.

## 5. Consequences

**Every sharp linear rank constant.** For subspaces $U_i$ write $r_S=\dim\sum_{i\in S}U_i$. Take any rational linear form $\ell$ and the least constant in
$$
 \ell((r_S)_S)\le t\,r_{[n]},\qquad n\ge1.
$$
It is an integer minus one fractional Haemers bound, with the same finite attainment at nonzero total rank. Indeed use $U_i$ equal to the image of a free matrix of order $m$, and ranks of horizontal concatenations. Replace $r_S$ by $r_S+\mathbf1_{1\in S}(m-r_{[n]})$. This adds a complement of the total span to $U_1$, so all profiles now span, and every spanning profile occurs. Use denominator $m$. In particular the sharp constants of completely general signed linear rank inequalities can equally be written, up to integers, using just sums of local conditional ranks on high-girth graphs of degree at most fourteen, by Theorem 2 and [the packing formula in §3 here](../GraphRanksAndUniversality/Haemers.md). This also gives a passage to rank-distance inequalities by [Grenfell, *Graph distances and matrix rank*, Theorem 11](https://hexagonmath.org/2701.00552v1) in the models covered there.

**Reciprocal and rational transforms.** For a nonempty graph $W$ and scalars $a,b,c,d$ rational, assume $cx+d>0$ on $[1,|V(W)|]$ and $(ax+b)/(cx+d)$ is nonincreasing there. Then
$$
 \frac{aH_K(W)+b}{cH_K(W)+d}
$$
is an integer minus a fractional Haemers bound, uniformly in characteristic different from two. Substitute a free fitting matrix as in §1. For a strictly decreasing transform the construction preserves finite attainment. In particular $1/H_K(W)$ has this representation. The identity uses a new graph and a computable integer. It does not require that the input value be computable.

**A constrained version.** One can also impose finitely many rational linear inequalities $g_i(r)/B(r)\ge0$ in Theorem 2 given a positive rational $\sigma$ and a strictly feasible profile having $g_i/B\ge\sigma$ for every $i$. For the dimension bounds assume also a bound on the order of one such witness. Use
$$
 f(r)-P\max(0,\max_i(-g_i(r)/B(r)))
$$
for an integer $P>2u/\sigma$. This is still a minimum of finitely many allowed fractions by distributing the minima. For a violation of size $v>0$, mix the normalized profile with the strict witness in proportion $v/(\sigma+v)$ of the witness. The mixture is feasible and loses at most $2uv/(\sigma+v)$ in $f$ by concavity, strictly less than the penalty. It is achieved by direct sums of order $O(m)$: write $v=g/D(r)$ with the numerator $g$ a positive integer after a fixed common rescaling of numerator and denominator. For witness rank vector $r^*$, the ratio of witness copies to input copies is then $g/(\sigma D(r^*))$, with the same rescaling on $D(r^*)$. Its denominator is bounded and numerator $O(m)$. This proves the asserted transfer including near-optimal sizes. The unconstrained theorem needs no strict witness.

*Status.* Informal proof. All reductions concern finite matrices and their suprema or infima. In particular the construction does not assume that approximate solutions of arbitrary noncommutative polynomial equations can be corrected to exact ones.
