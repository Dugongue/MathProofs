# Which observations can be jointly indispensable?

A world may impose one vector constraint on an answer shared with other worlds. A conflict inside an observation cell forces a question that separates some of its members. The aim here is to determine exactly which sets of worlds can form minimal conflicts, with the linear maps fixed and right sides free. For Euclidean errors the answer involves only ranks of subfamilies. It applies to ordinary translations, isometric transports and arbitrary linear measurements.

## 1. A partition criterion

Let $E$ be finite, $V$ a finite-dimensional real vector space, and $A_e:V\to Y_e$ linear with $Y_e$ a finite-dimensional real Euclidean space. Give each constraint a price scale $l_e>0$. On $F\subseteq E$ put
$$
 R(F)=\operatorname{rank}(x\mapsto(A_ex)_{e\in F}),\qquad
 C_F=\{(s_e)_{e\in F}: \ \sum_{e\in F} A_e^*s_e=0\},\qquad
 g(F)=\dim C_F=\sum_{e\in F}\dim Y_e-R(F).
$$
Use zero extension for spaces of stresses $C_F$ and the inner product to identify each $Y_e$ with its dual. For labels $t_e\in Y_e$ write
$$
 D_t(F)=\min_{x\in V}\max_{e\in F}\frac{\|t_e-A_e x\|}{l_e},\qquad D_t(\varnothing)=0.
$$
The minima exist because linear images in finite dimension are closed. Fix a tolerance $\epsilon>0$. A minimal conflict has $D_t(F)>\epsilon$ and all proper subfamilies have error at most $\epsilon$.

**Theorem.** For nonempty $F$, the following are equivalent.

1. Some choice of labels makes $F$ a minimal conflict.
2. In the ball $K_F=\{s\in C_F: \sum_e l_e\|s_e\|\le 1\}$ there is an extreme point nonzero on every member of $F$.
3. $g(F)>0$ and every partition $\mathcal P$ of $F$ into nonempty blocks satisfies
$$
 \sum_{B\in\mathcal P} R(F\setminus B)
 \ \ge\ (|\mathcal P|-1)(R(F)+1).
$$

The criterion does not depend on the lengths or the chosen positive tolerance. It yields the **smallest list of subfamilies that always contains every minimal conflict**, as the labels vary. In particular every minimal conflict has size at most $R(F)+1$, by using singleton blocks.

**Duality and extremality.** Finite-dimensional quotient norm duality gives
$$
 D_t(F)=\max_{s\in K_F}\sum_e\langle s_e,t_e\rangle.
$$
Indeed the primal norm is the weighted maximum on the product, its dual norm is the displayed weighted sum, and the functionals on the quotient by the joint image are exactly $C_F$. For a minimal conflict, an extreme maximizer must have full support, since a zero entry would certify failure on a smaller set.

For a full-support boundary point $s$, extremality is equivalent to
$$
 \{w\in C_F: \ w_e\in\mathbb R s_e\text{ for every }e\}=\mathbb R s. \tag{1}
$$
A nontrivial midpoint representation requires equality in every triangle inequality, forcing both summands to be nonnegative multiples of $s_e$ in each component. Conversely if the left side has dimension at least two, take a nonzero $w_e=a_e s_e$ in it with $\sum_e l_e a_e\|s_e\|=0$. Both sufficiently small perturbations $s\pm h w$ stay in the ball.

Given an extreme $s$ of full support, take $t_e=l_e s_e/\|s_e\|$. The maximum is one and its maximizer is unique by (1) and equality in Cauchy–Schwarz. Each proper subfamily has error strictly less than one by compactness and zero extension. Scale all labels by a common factor just above $\epsilon$ to obtain condition 1. This proves the equivalence of 1 and 2.

## 2. The rank calculation

We give a proof of the generic hyperplane formula for subspaces, often called the Lovász formula for Dilworth truncation. Let $U_i$ be finitely many nonzero linear subspaces of a real vector space $W$ of finite dimension. Write $U_B=\sum_{i\in B}U_i$. For a generic functional $h$,
$$
 \dim\sum_i(U_i\cap\ker h)
 =\min_{\mathcal P}\sum_{B\in\mathcal P}(\dim U_B-1), \tag{2}
$$
where the minimum ranges over partitions of the index set. The right side bounds the left from above for every $h$ nonzero on each $U_i$, by grouping the subspaces.

**Proof of the lower bound.** Work over the field of real rational functions in the coordinates of $h$, taken as independent indeterminates. Extend all subspaces to this field. Write $L_i=U_i\cap\ker h$, $L=\sum_i L_i$. For each $\theta\in L^\perp\subset W^*$ there is a scalar $\alpha_i(\theta)$ with $\theta|_{U_i}=\alpha_i(\theta)h|_{U_i}$. Group indices into blocks according to equality of the linear functionals $\alpha_i$ on $L^\perp$. Choose one $\theta$ distinguishing every pair of distinct blocks, possible over this infinite field.

In fixed coordinates write $h=(h_1,\ldots,h_n)$ and $\theta=(\theta_1,\ldots,\theta_n)$ as rows. Form the linear map $M$ with matrix $M_{jk}=\partial\theta_k/\partial h_j$. For $i$ in block $B$, differentiate the identity
$\theta u=\alpha_B(\theta)h u$
on constant basis vectors of $U_i$. By linear extension to $U_B$ this gives
$$
 M u=\alpha_B(\theta)u+(h u)\nabla(\alpha_B(\theta)).
$$
Thus $U_B\cap\ker h$ lies in the eigenspace for $\alpha_B(\theta)$. It also lies in $L$, since every $\theta'\in L^\perp$ restricts to a single multiple of $h$ throughout $U_B$. These spaces for different blocks are independent by the distinct eigenvalues. Their direct sum contains all $L_i$, proving (2) over the function field.

To specialize, in each $U_i$ choose a fixed basis $v_1,\ldots,v_k$ and span $L_i$ by $h(v_1)v_j-h(v_j)v_1$ for $j>1$, away from $h(v_1)=0$. A nonzero maximal minor stays nonzero off a proper polynomial zero set. This proves the generic real assertion, including the zero-rank case by the empty minor.

**Application to the theorem.** Let $W=C_F^*$ and let $U_e$ be the image in $W$ of the coordinate functionals on $Y_e$. For $B\subseteq F$,
$$
 \dim U_B=g(F)-g(F\setminus B)=\sum_{e\in B}\dim Y_e-R(F)+R(F\setminus B).
$$
Indeed the annihilator in $C_F$ consists of stresses vanishing on $B$. For $s\in C_F=W^*$ of full support, (1) is exactly that the spaces $U_e\cap\ker s$ span a subspace of dimension $g(F)-1$, by taking annihilators. Formula (2) and its upper bound turn this into the partition condition in 3. More explicitly, for a partition into $p$ blocks,
$$
 \sum_B(\dim U_B-1)-(g(F)-1)=
 \sum_B R(F\setminus B)-(p-1)(R(F)+1).
$$
If $|F|>1$, the two-block partition separating $e$ implies $R(F\setminus\{e\})+\dim Y_e\ge R(F)+1$, and hence $U_e\ne0$. If $|F|=1$ this follows from $g(F)>0$. Thus under 3 a generic $s$ has full support and satisfies (1). Normalize it to the boundary to get 2. Conversely every full-support extreme point satisfies the upper bounds in (2), so 3 follows. This completes the proof.

## 3. A dimension threshold for graph observations

Suppose $A_e x=x_j-x_i$ along an oriented graph edge $e:i\to j$ with answers in $\mathbb R^d$. Loops and parallel edges are allowed. Put $r(T)=|V_{\rm graph}|-c(T)$ with $c(T)$ counting components including isolated vertices. Assignments in the kernel are constant on components, so $R(T)=d\,r(T)$. For a proposed support $F$ let $k=|F|-r(F)$ be its cycle rank. If $k=0$, every choice of labels fits exactly. For $k>0$, set
$$
 p_F(B)=|B|-r(F)+r(F\setminus B),\qquad
 a(\mathcal P)=\sum_{B\in\mathcal P}p_F(B)-k .
$$
Here $p_F(B)$ is the rank of restricting scalar circulations to $B$, by subtracting the dimension of those supported on $F\setminus B$. In particular $a(\mathcal P)\ge0$. The least dimension that permits a minimal conflict on precisely $F$ is
$$
 d_{\min}(F)=\max\left\{1,\ \max_{|\mathcal P|\ge2}
 \left\lceil\frac{|\mathcal P|-1}{a(\mathcal P)}\right\rceil\right\}.
$$
Use infinity for a zero denominator and omit a maximum over an empty family. Indeed condition 3 is exactly $d\,a(\mathcal P)\ge|\mathcal P|-1$.

**When is it finite?** Every bipartition of $F$ into nonempty parts must be crossed by a simple cycle, meaning a simple cycle in $F$ using edges of both parts. This is also sufficient, and then $d_{\min}(F)\le k$.

For a bipartition, $a=0$ precisely when the circulation space is the direct sum of its restrictions supported on each side. A crossing simple cycle precludes this, since restriction to a nonempty proper subset of that cycle fails flow balance. Conversely, if no simple cycle crosses, every circulation splits because simple cycles span the space. One can obtain this spanning statement by subtracting fundamental cycles for all edges off a spanning forest.

If every bipartition is crossed, every partition with $p\ge2$ parts has $a\ge1$ by merging parts down to two, since restriction ranks are subadditive. Also every part has positive restriction rank, giving $a\ge p-k$. Thus $k a\ge p-1$ for $p\le k+1$ by the first inequality and for $p\ge k+1$ by the second, since $k(p-k)-(p-1)=(k-1)(p-k-1)$. The one-edge case with $k>0$ is a loop and needs dimension one.

**Sharpness.** For $m\ge2$ parallel edges joining two vertices, $k=m-1$. The singleton partition forces $d\ge m-1$ and the bound just proved suffices. For scalar answers, only simple cycles can be minimal conflicts. Indeed the singleton partition requires $k\le1$ and the bipartition condition forbids any edge off the unique cycle.

**Isometric transport.** If $A_ex=x_j-U_ex_i$ with $U_e$ orthogonal, the same criterion applies with
$$
 R(T)=d|V_{\rm graph}|-\sum_{\text{components }H\text{ of }T}
 \dim\operatorname{Fix}(\Gamma_H),
$$
where $\Gamma_H$ is the group of products of linear transports around closed walks at a chosen root, using inverses for reversed edges. A kernel element is freely determined on each component by a root vector fixed by all closed transports, since then path transport is independent of the path. For coordinate permutations the fixed dimension is the number of orbits, as invariant vectors are constant on each orbit.

## 4. Exact answers and actual repairs

At zero tolerance the correct criterion is different. A nonempty $F$ can be a minimal conflict exactly when
$$
 \sum_{e\in F} C_{F\setminus\{e\}}\ \ne\ C_F .
$$
Indeed the labels fitting every proper subfamily annihilate the left side. Those fitting the full family annihilate the right side. Separation of linear spaces proves the equivalence. In the graph translation case only simple cycles can occur in every dimension, since simple cycles with vector coefficients span all stresses. Thus three parallel edges can all be indispensable in the plane for a positive tolerance and never for zero tolerance.

For an actual labeled family, let a world be an index $e$ and a valid answer at $e$ be any $x$ meeting its constraint. For each minimal conflict form the set of available binary questions taking both values on that conflict. A fixed finite question family suffices exactly when it meets all these sets. An unseparated conflict prevents any common leaf answer. Conversely every bad cell contains a minimal conflict by finiteness. In an adaptive tree the same criterion of containing no conflict applies to each leaf separately. The partition test limits which supports need consideration. Whether a candidate actually fails for the specified labels still requires its error or a separating stress. The number of constraints certifying failure and the price of learning a valid answer measure different tasks.
