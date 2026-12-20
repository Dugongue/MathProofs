# A constant-radius gap around sparse symmetric cubics

We strengthen [the binary construction](CubicGap.md). Write $\rho$ for ordinary complex border rank. The proof also works for complex border cactus rank by the common-subspace theorem of [Ganz, *Constant-factor hardness of complex tensor border rank*, Theorem 2.3](https://hexagonmath.org/pdf/2612.02657v1#page=10). We adapt his perturbation method from [Section 14](https://hexagonmath.org/pdf/2612.02657v1#page=59) and give a compactness and packing argument for diagonal completions.

**Theorem.** There are constants $\gamma>1$ and $\theta>0$ for which it is NP-hard to distinguish the following alternatives on the symmetric zero-one inputs $T$ of [the gap proof](CubicGap.md), with threshold $r$.

* The real Euclidean symmetric border rank of $T$ is at most $r$.
* Every complex three-tensor $X$ with $\|X-T\|_F\le\theta\|T\|_F$ has $\rho(X)>\gamma r$.

The Frobenius norm uses the full tensor array. Even perturbations breaking symmetry are covered. The estimates do not require a bound on the sizes of individual summands.

## A compact description of diagonal completion

Let $Q$ be the final zero-diagonal adjacency matrix of size $N$, so $T=T_Q$. For each index independently choose $\alpha_i,\beta_i\in\mathbb C$ with $|\alpha_i|^2+|\beta_i|^2=1$. Write

$$
 R=\operatorname{diag}(\alpha)Q+\operatorname{diag}(\beta).
$$

Then $b(Q)=\min\operatorname{rank}R$. Indeed, a row with $\alpha_i=0$ gives a private pivot clearing column $i$ at cost one. On all remaining indices one can scale rows to realize any diagonal change. The same interpretation holds on every principal submatrix.

We first prove the following numerical consequence of the negative instances. Let $m$ be the number of clauses and $K=3M+g$ the sum of the private costs in the gap proof. There exist fixed $\delta,\nu>0$ such that **every** choice of row parameters on a negative instance gives at least $K+\nu m$ singular values of $R$ at least $\delta$. Singular values use the usual Hermitian Euclidean norm. All identities of tensor coefficients and matrix completions use bilinear transpose.

### Partition into bounded parts

Keep all the probe indices separate. Call each of the following sets of internal indices a part.

1. For each original or additional five-row block, take its five indices together with every private triangle used to implement its internal entries and its connections to the probes. Include the triangles used in the second sign-removal step as well.
2. For each nonzero prescribed probe-pair entry before sign removal, group all the triangles realizing that entry into one part.

There are no direct edges between different parts and none between probes in the final graph. The sizes, numbers of incident probes and numbers of parts touching a probe are bounded by constants. There are only finitely many local types, including the roles of terminals and their coefficients before sign removal. If $s>0$ is the fixed common denominator multiplier, the entries before sign removal are $s$ times the rational entries in the first construction.

For a part $I$ let $r_I$ be its number of triangles plus three in case 1, or just its number of triangles in case 2. Then $b(Q_{II})=r_I$ and $\sum_I r_I=K$. Indeed, the triangle elimination in [the gap proof](CubicGap.md) works also if one or both endpoints are omitted, since its contribution is the corresponding restriction of the rank-one correction. Thus in case 1 the old problem on the interior reduces to $sB$ and in case 2 it reduces to the empty matrix. By compactness on each part and finiteness of types, the $r_I$-th singular value of $R_{II}$ is uniformly bounded below by a positive constant.

### What a part can transmit at minimum rank

Suppose $A=R_{II}$ has rank $r_I$. For probe $p$ let $h_p=Q_{I,p}$ and call $p$ admissible if $\operatorname{diag}(\alpha_I)h_p$ lies in the image of $A$. For two admissible probes set

$$
 g_{pq}=h_p^\top u_q,\qquad A u_q=\operatorname{diag}(\alpha_I)h_q.
$$

This is independent of the choice and symmetric. Indeed $u_q$ vanishes at deleted coordinates, and on the remaining coordinates the equation becomes a symmetric linear system with right side the restriction of $h_q$. Also $g_{pq}$ varies continuously on the closed set of rank-$r_I$ choices admitting both probes. Rank at least $r_I$ holds automatically, so admissibility at that rank is a closed minors condition. Near any such point solve using a fixed nonzero minor of size $r_I$ to see continuity, including at changes of the deleted set.

All admissible probes can be adjoined simultaneously without increasing the deletion-plus-rank cost, provided their entire mutual block is set to $(g_{pq})$. This follows by taking their column combinations in the symmetric retained system and then the matching row combinations. Undo the triangles in the part with these probe indices present. The triangle lower bound shows that the corresponding old system costs at most three in case 1 and zero in case 2.

* In case 1 the old matrix has internal block $sB$ and probe columns $sc_{ip}v$. The probe-pair entries remain $g_{pq}$ since no triangle in this part originally implemented a direct pair of probes. If any admissible probe has $c_{ip}\ne0$, the six-index lemma of [the complete cubic proof](CubicDiagonal.md) forces one common bit $b_i\in\{0,1\}$ for every pair of distinct admissible probes, so
  $$
  g_{pq}=s\,c_{ip}c_{iq}(\lambda-b_i).
  $$
  Indeed the three-unit floor already exhausts the old budget. Divide by $s$, use any nonzero probe coefficient to extend the retained $B$ by the corresponding normalized column $v$, and apply the lemma. All other columns are multiples of this one. If every coefficient vanishes, the same formula holds with either bit.
* In case 2, when both endpoints are admissible, $g_{pq}=-s q_{pq}$ where $q_{pq}$ is the original prescribed rational pair entry. Undoing the triangles adds $s q_{pq}$ to $g_{pq}$, and the resulting cost-zero matrix must have zero off-diagonal entries.

For a fixed original bit part, the two sets of parameters realizing different bits on **some** equation pair incident to it are disjoint compact sets. Each is a finite union over its incident equation pairs, requiring rank $r_I$, admissibility of both probes and the displayed value with $c_{ip}c_{iq}\ne0$. They are disjoint by the simultaneous argument. Choose disjoint relatively open neighborhoods of the two sets on the parameter space of that part, with the empty neighborhood for an empty set. Decode the bit according to those neighborhoods and assign any default elsewhere. Make these choices once per local type.

### Testing one clause

For clause $j$ take the two probes $X_j,Y_j$ and all parts touching either probe. Denote this index set by $J_j$ and the sum of the private floors in it by $k_j$. The matrix $R_{J_jJ_j}$ has rank at least $k_j$ by the interior blocks. At equality both probe row multipliers $\alpha$ must be nonzero, since a zero multiplier would add a private pivot. All interior ranks attain their floors and both probes are admissible for each part. Indeed, the interior columns restricted to the interior rows already attain the entire rank.

Subtract the corresponding combinations of interior columns from the probe columns. On each probe row divide by its nonzero multiplier. Since these columns must now vanish, the off-diagonal equation is

$$
 \sum_I g_{X_jY_j}=0.
$$

Contributions from a part touching only one endpoint are zero. The two types of parts above show that this is exactly the prescribed equation on the decoded bits. Each bit incident to the equation lies in its designated open neighborhood. The additional five-row parts do not touch both members of any equation pair.

This conclusion persists whenever the $(k_j+1)$-st singular value of $R_{J_jJ_j}$ is below a fixed positive constant. Indeed the union of products of the chosen open neighborhoods over satisfying incident bit assignments is open and contains the entire rank-$k_j$ locus. On its compact complement the singular value is positive. The local test has only finitely many types, since even the other incident probe labels of each part can be retained as a pattern of bounded size. This gives a single $\delta>0$, decreased if necessary to include the interior singular-value bounds.

### Packing the extra directions

On a negative instance at least $\eta m$ equations fail under the one global decoded assignment. For every such clause its local test has at least $k_j+1$ singular values at least $\delta$. The graph on clauses joining any two that touch a common part has bounded degree. Greedy selection gives at least $\nu m$ failed clauses with pairwise disjoint sets of incident parts for a fixed $\nu>0$. Restrict $R$ to the principal submatrix consisting of all internal indices and just the probes of these selected clauses. It is block diagonal, with the selected local tests and every unused interior part. Thus it has at least $K+\nu m$ singular values at least $\delta$. Coordinate projections cannot increase any singular value. This proves the numerical consequence for $R$ itself.

## From a perturbed tensor to a nearly low-rank matrix

We now show that for any symmetric zero-diagonal $Q$ with entries zero or one and uniformly bounded graph degree, a tensor $X$ at distance $e=\|X-T_Q\|_F$ gives row parameters and a matrix $R_*$ satisfying

$$
 \operatorname{rank}R_*\le\rho(X)-N+O(1+e^2),\qquad
 \|R-R_*\|_F^2\le O(\sqrt N\,e). \tag{1}
$$

The constants depend only on the graph degree bound. The proof adapts the choice of phases and repair in [Ganz, Lemmas 14.3 and 14.4](https://hexagonmath.org/pdf/2612.02657v1#page=60).

As in the lower bound for the cubic, restrict the first and third slots to their $N$ old coordinates. On contraction by $y$ write the resulting matrix as

$$
 \binom{D(y)+E(y)}{b(y)+e_0(y)},\qquad
 D(y)=\operatorname{diag}(y),\qquad b(y)=(Qy)^\top .
$$

The squared Hilbert-Schmidt norms of the two errors sum to at most $e^2$. Take a vector $u$ of independent uniform complex phases and set $v=b(u)D(u)^{-1}$. Then some choice satisfies

$$
 \|E(u)\|_F+\|e_0-vE\|_{\rm HS}\le C e .
$$

For the first term use independence. For the second, the entries $v_i=\sum_{j\ne i}Q_{ij}u_j\overline{u_i}$ have orthogonal character supports for different $i$, and bounded second moments by the degree bound. Summing over the coefficients of $E$ proves the estimate in mean square.

Subtract $v$ times the top rows from the bottom row. The ideal bottom row is now $w_0=b-vD$, with $w_0(u)=0$, and the error $F=e_0-vE$. Put $\ell(y)=u^*y/N$. Remove $\ell(y)F(u)$ from the bottom, a change costing at most one simple tensor. The new bottom row $w$ vanishes at $u$ and differs from $w_0$ by at most $Ce$ in Hilbert-Schmidt norm by orthogonal projection. For the top, split $E(u)=A+J$ by singular values, putting those above $1/2$ into $J$. Remove $\ell(y)J$ from the top only. This costs at most $4 C^2 e^2$ simple terms. Its remaining error $\widetilde E=E-\ell J$ has Hilbert-Schmidt norm at most $e$ by orthogonality. The normalized top block is

$$
 M(y)=(D(u)+A)^{-1}(D(y)+\widetilde E(y)).
$$

Write $M_0(y)=D(u)^{-1}D(y)$. The inverse in $M$ has norm at most two, and $\|A M_0\|_{\rm HS}=\|A\|_F$, so $\|M-M_0\|_{\rm HS}\le C' e$. All increases of the rank budget have been bounded by the number of simple terms added. For border cactus rank one may implement these modifications on the full array and keep the unused rows of the first slot and columns of the third outside the selected test, then intersect the common subspace with the first-slot coordinate hyperplane.

By the common-subspace argument there is a subspace $L$ of codimension at most $\rho(X)-N+O(1+e^2)$ on which $w(y)M(t)=w(t)M(y)$. Intersect $L$ with the orthogonal complement of the right singular directions of $w-w_0$ having singular value above one, paying at most $O(e^2)$ more codimension. Retain the name $L$. Now $\|w|_L\|_{\rm op}$ is bounded by a constant since both $Q$ and $\operatorname{diag}(v)$ have bounded operator norms. The bilinear map on $L\times L$

$$
 w(y)M(t)-w_0(y)M_0(t)
  =(w-w_0)(y)M_0(t)+w(y)(M-M_0)(t)
$$

has Hilbert-Schmidt norm $O(e)$. For the first term use the unit-modulus diagonal normalization, and for the second sum first over an orthonormal basis of $y$ using the operator bound, then over $t$. Hence

$$
 \sum_i\left\|\big((Qy)_i t_i-(Qt)_i y_i\big)|_{L\times L}\right\|_{\rm HS}^2
 \le C''e^2,
$$

since the $v_i$ terms cancel in antisymmetrizing and $|u_i|=1$.

For each $i$ take the two-row map on $L$ with entries $(Qy)_i,y_i$ and singular values $a_i\ge b_i\ge0$, allowing zeros. The corresponding squared alternating norm is $2a_i^2b_i^2$ by the two-row Gram determinant. Choose the unit linear combination $(\alpha_i,\beta_i)$ of the rows attaining norm $b_i$. The resulting matrix $R$ satisfies

$$
 \|R|_L\|_{\rm HS}^2=\sum_i b_i^2
 \le\sqrt{N\sum_i a_i^2 b_i^2}\le C'''\sqrt N\,e .
$$

Taking $R_*=R\Pi_{L^\perp}$ for the Hermitian orthogonal projection proves (1).

## Conclusion

The negative instances satisfy $\|T_Q\|_F^2=O(N)$ and $N=O(m)$. If $e\le\theta\|T_Q\|_F$, (1) gives an approximation of squared error $O(\theta m)$. The singular-value count forces its rank to be at least $K+\nu m-O(\theta m/\delta^2)$, since each missing singular direction costs at least $\delta^2$. Consequently

$$
 \rho(X)\ \ge\ N+K+\nu m-O(1+\theta^2m+\theta m/\delta^2).
$$

Choose a fixed sufficiently small $\theta>0$, and exclude bounded sizes as in the gap proof. The result exceeds $\gamma(N+K+2)$ for some constant $\gamma>1$ because $N+K+2=O(m)$. The affirmative bound is unchanged.
