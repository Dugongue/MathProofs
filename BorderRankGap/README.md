# Constant-factor hardness of complex tensor border rank

**Research proof for independent review**

A graph with $m$ edges gives a three-way tensor with exactly $3m$ ones. Its complex border rank and ordinary rank are both $m$ plus the minimum vertex-cover size. The lower bound uses a common subspace on which one row of a normalized matrix pencil satisfies a bilinear identity. This subspace can be passed to a limit even when the individual terms of a decomposition diverge.

## 1. Main results

Write $R$ for ordinary tensor rank over $\mathbb C$ and $\underline R$ for complex border rank, defined using the Zariski closures of sums of simple tensors. Decompositions are unrestricted. A binary tensor has entries in $\{0,1\}$ regarded over $\mathbb C$.

**Theorem 1.** Given a binary three-way tensor $T$ and a positive integer $r$, it is NP-hard under deterministic polynomial-time many-one reductions to distinguish

$$
R(T)\le r
\qquad\text{from}\qquad
\underline R(T)>\frac{261}{260}r .
$$

In both cases $R(T)=\underline R(T)$ and each slice in the third direction has three ones. In a second version, for an absolute $\delta>0$, the two promises are $R(T)=\underline R(T)=r$ and $\underline R(T)\ge(1+\delta)r$.

An estimate guaranteed to lie between the border rank and $261/260$ times the border rank would decide the first promise. For estimates allowing a multiplicative factor $c$ in either direction, the same conclusion holds if $c^2<261/260$.

The threshold $r$ is supplied by the reduction. The stronger promise that it equal the largest flattening rank is left open. For example, the triangle below gives rank five and largest flattening rank four.

[Swernofsky](https://doi.org/10.4230/LIPIcs.APPROX-RANDOM.2018.26) proved constant-factor hardness for ordinary tensor rank. [Ganz](https://hexagonmath.org/2612.02001v1) gives threshold hardness for complex border rank on binary tensors. An ordinary rank lower bound alone need not hold on the closure. We prove the lower bound directly on that closure.

## 2. A one-row extension of a diagonal matrix space

Let $G$ be a finite simple graph on $n$ vertices with $m\ge 1$ edges. Orient each edge arbitrarily and write its endpoints as $a(i),b(i)$. Write $A$ with basis $e_v$ indexed by vertices, $B$ with basis $f_1,\ldots,f_m,z$, and $C$ with basis $c_1,\ldots,c_m$. Over the complex numbers define

$$
T_G=\sum_{i=1}^{m}\big((e_{a(i)}+e_{b(i)})\otimes f_i+e_{b(i)}\otimes z\big)\otimes c_i .
$$

**Theorem 2.** Ordinary and border rank of this binary tensor both equal $m+\tau(G)$, where $\tau$ is the size of a minimum vertex cover.

**Proof of the upper bound.** Choose a minimum cover $S$ and designate one endpoint in $S$ on every edge. In slice $i$ write $a=a(i)$ and $b=b(i)$. If $b$ is designated, subtract $e_b\otimes z$ to obtain the simple matrix $(e_a+e_b)\otimes f_i$. If it is $a$, add $e_a\otimes z$ to obtain $(e_a+e_b)\otimes(f_i+z)$. The entire list of slices is therefore contained in the span of $m$ simple matrices and the $|S|$ corrections $e_v\otimes z$. Expanding in the slice index gives an ordinary rank decomposition of length at most $m+|S|$.

**Proof of the lower bound.** Contract the first mode against $y\in A^*$. The result is an $(m+1)\times m$ matrix with top block $\operatorname{diag}(y_{a(i)}+y_{b(i)})$ and last row $(y_{b(i)})_i$. Put $u=(1,\ldots,1)$. At $u$ the top block is $2I_m$, so the border rank is at least $m$ by matrix rank closedness.

Suppose the border rank is $s=m+k$. If $k\ge n$ there is nothing to prove. Otherwise take a sequence of sums of $s$ decomposable tensors converging to $T_G$. Such a sequence exists for complex border rank because the image of the polynomial summation map is constructible by Chevalley's theorem and has the same Euclidean and Zariski closures. Within each approximant we may require each first factor to be nonzero at $u$. Indeed these restrictions define a dense open subset of the parameter space, and continuity permits perturbing the image by less than the reciprocal of the sequence index. There is no boundedness assumption on individual factors.

Let $B_j(y), b_j(y)$ be the top matrix and last row of the $j$-th approximant. Discard finitely many approximants to ensure $B_j(u)$ is invertible. Set

$$
 M_j(y)=B_j(u)^{-1} B_j(y),\qquad
 w_j(y)=b_j(y)-b_j(u) M_j(y).
$$

These row operations give $M_j(u)=I_m,\ w_j(u)=0$. The normalized blocks converge for each $y$ to

$$
 M(y)=\tfrac12\operatorname{diag}(y_{a(i)}+y_{b(i)}),\qquad
 w(y)=\tfrac12(y_{b(i)}-y_{a(i)})_i .
$$

The convergence of linear maps holds in coefficient space.

Rescale the first linear factors of the approximant to take value one at $u$, absorbing the nonzero rescalings into the second factors, and apply the preceding row operations to those second factors. Then for this approximant

$$
 M_j(y)=P D(y) Q,\qquad w_j(y)=p D(y) Q ,
$$

where $D(y)$ is diagonal of size $s$, linear in $y$, $D(u)=I_s$, and $P,Q,p$ have sizes $m\times s,s\times m,1\times s$. In particular $P Q=I_m$ and $p Q=0$. The matrix $K=I_s-QP$ is a projection of rank $k$ because $QP$ projects onto the $m$-dimensional image of $Q$. The map $y\mapsto pD(y)K$ takes values in its $k$-dimensional row space. Thus its kernel contains a subspace $L_j\subseteq A^*$ of dimension $n-k$.

For $y,t\in L_j$, the diagonal factors commute and

$$
 w_j(y)M_j(t)
   =pD(y)(I_s-K)D(t)Q
   =pD(y)D(t)Q
   =w_j(t)M_j(y).
$$

Here $P,Q,p,D,K$ may all depend on $j$. The subspaces $L_j$ have a convergent subsequence in the compact complex Grassmannian. Call its limit $L$. For any $y,t\in L$ choose $y_j,t_j\in L_j$ tending to $y,t$, for example by orthogonal projection. The last identity passes to the limit because it uses only the convergent normalized matrices and rows. At each edge $i$ this gives

$$
 0=(w(y)M(t)-w(t)M(y))_i
   =\tfrac12(y_{b(i)}t_{a(i)}-y_{a(i)}t_{b(i)}).
$$

Consequently the two coordinate functionals on $L$ at any adjacent vertices are dependent. Coordinate restrictions span $L^*$, so select $n-k$ of them forming a basis. Their vertices are an independent set. Its complement is a cover of size $k$, proving $k\ge \tau(G)$. This proves Theorem 2. $\square$

## 3. The two reductions

**Explicit gap.** We use the partial decision problems in the proof of Theorem 17 and the constants in Corollary 18 of [Chlebík and Chlebíková, *Complexity of approximating bounded variants of optimization problems*, pp. 23–24 of the author version](https://pure.port.ac.uk/ws/portalfiles/portal/1887750/3DM_JOURNAL_revision_old.pdf#page=24), [journal version](https://doi.org/10.1016/j.tcs.2005.11.029). For graphs of maximum degree four the gap in the vertex-cover number exceeds $53/52$. In particular it is NP-hard to distinguish $\tau(G)\le K$ from $\tau(G)>(53/52)K$. One may take the floor of the computable upper threshold in their completeness case. The soundness inequality persists because rounding down decreases the threshold.

We can assume $m>0$ and $m\le 4K$. An edgeless graph is a trivial positive instance, and $m>4K$ rules out the positive case since a vertex covers at most four edges. Use the fixed graph instances below on these branches. On the other inputs put $r=m+K$. By Theorem 2 a positive instance has ordinary rank at most $r$. In a negative instance

$$
\underline R(T_G)=m+\tau(G)>r+K/52\ge r+r/260 ,
$$

since $r\le5K$. To preserve the three-ones condition on the trivial branches, use the single-edge graph with threshold two for a positive output and the triangle with threshold four for a negative output.

**Exact positive rank.** Use the bounded-occurrence perfect three-dimensional matching gap in [Gálvez, Grandoni, Jabal Ameli and Sornat, Theorem 5](https://doi.org/10.1007/s00224-020-10025-6), attributed there to [Petrank](https://doi.org/10.1007/BF01202286). The three classes have size $N$ and each element occurs in at most five triples. Distinguishing a perfect matching from matchings of size at most $(1-\epsilon)N$ is NP-hard for an absolute $\epsilon>0$. Decrease $\epsilon$ to at most $1/2$ if necessary. With $q<N$ triples output the triangle with threshold four, a valid negative instance. Henceforth $q\ge N$. Make a vertex per triple and join any two intersecting triples. The graph has $q\le 5N$ vertices, degree at most twelve, and $m\le 6q$ edges. Its independence number is the matching number. Adjoin a disjoint single edge to keep the tensor nonempty. Its rank by the theorem is

$$
 m+2+q-\nu,
$$

where $\nu$ is the matching number. Thus the computable positive threshold $r=m+2+q-N\le36N$ is attained exactly in the perfect case. In the negative case the border rank is at least $r+\epsilon N\ge(1+\epsilon/36)r$. The tensor has polynomial dense size and all entries are zero or one. This proves the second claim with $\delta=\epsilon/36$. $\square$

## 4. Stability under entrywise perturbations

**Proposition 3.** If $T'$ has the same format as $T_G$ and

$$
 \max_{v,j,i}|T'_{vji}-(T_G)_{vji}|\le\frac1{100nm^2},
$$

then $\underline R(T')\ge m+\tau(G)$.

**Proof.** Use the maximum absolute row sum for square matrices, and maximum absolute entry for individual rows. Set $\eta=1/(100m)$. For $\|y\|_\infty\le1$ the perturbed top block $B'(y)$ differs from the original $B(y)$ by at most $\eta$ in matrix norm, and the bottom row $b'(y)$ differs by at most $\eta$ in row norm. The reference top block $B'(u)$ is invertible with inverse of norm at most $1/(2-\eta)$. Consequently the border rank is at least $m$.

Normalize the perturbed pencil at $u$ as in Section 2, writing $M',w'$ for its normalized blocks. The unperturbed diagonal $M(y)$ has norm at most one and $w(y)$ has maximum entry at most one. Using $B(y)=2M(y)$ we get

$$
 \|M'(y)-M(y)\|_\infty
 \le \frac{2\eta}{2-\eta}\le2\eta.
$$

In particular $\|M'(y)\|_\infty\le2$. For a row $h$ and a matrix $D$, every entry of $hD$ has absolute value at most $m\|h\|_\infty\|D\|_\infty$. Thus the three errors in $b'(y)-b'(u)M'(y)$ give

$$
 \|w'(y)-w(y)\|_\infty
 \le \eta + 2m\eta+2m\eta\le5m\eta.
$$

To bound the product use the diagonal unperturbed matrix in the first term of

$$
 w'(y)M'(t)-w(y)M(t)
 =(w'(y)-w(y))M(t)+w'(y)(M'(t)-M(t)).
$$

For $\|y\|_\infty,\|t\|_\infty\le1$ this costs at most $5m\eta+4m\eta$ per entry since $\|w'(y)\|_\infty\le2$. The skew difference therefore changes by at most $18m\eta<1/2$.

Suppose $\underline R(T')=m+k<m+\tau(G)$. The subspace argument of Section 2 through the limiting identity uses only invertibility of the reference block. It gives an $(n-k)$-plane $L$ on which the perturbed skew difference vanishes. Represent $L$ by a full-column-rank basis matrix. Choose $n-k$ rows maximizing the absolute determinant of their minor, and change the column basis to make these rows the identity. Every entry is now bounded in modulus by one by the row replacement determinant formula. The pivot vertices outnumber the independence number and hence contain an edge. Take the two basis columns for its endpoints. The unperturbed skew difference at that edge has absolute value $1/2$, contradicting the perturbation bound. $\square$

## 5. A general formula for two-dimensional subspaces

Let $g_i,h_i$ be independent vectors in a finite-dimensional complex vector space $A$ for each $1\le i\le m$. Set $P_i=\operatorname{span}(g_i,h_i)$. Let $d$ be the smallest dimension of a linear subspace $W\subseteq A$ meeting every $P_i$ nontrivially. Then

$$
 \underline R\left(\sum_i (g_i\otimes f_i+h_i\otimes z)\otimes c_i\right)=m+d.
$$

For the lower bound, take $u$ nonzero on each $g_i$. The same calculation gives a common subspace $L$ of codimension $k$ at border rank $m+k$ (the claim is immediate if $k\ge\dim A$). The skew difference on column $i$ is

$$
 \frac{y(h_i)t(g_i)-t(h_i)y(g_i)}{u(g_i)}.
$$

Hence the restrictions of $g_i,h_i$ to $L$ are dependent and its annihilator meets every $P_i$.

For the upper bound, fix an optimal $W$. If a chosen nonzero intersection vector is proportional to $h_i+\lambda_i g_i$, subtract $(h_i+\lambda_i g_i)\otimes z$ from the slice. The remainder is simple. If instead the chosen direction is $g_i$, use

$$
 (g_i+s h_i)\otimes(f_i+s^{-1}z)-s^{-1}g_i\otimes z
 \ \longrightarrow\ g_i\otimes f_i+h_i\otimes z
$$

as $s$ tends to zero. At each nonzero $s$ all corrections combine using a basis of $W\otimes z$, at cost at most $d$ in addition to the $m$ simple remainders. This proves the formula. The graph construction chooses $g_i=e_{a(i)}+e_{b(i)}$ so that both coordinate endpoints admit finite corrections, giving the ordinary rank upper bound as well.

[Finite checks and source](Checks.md)
