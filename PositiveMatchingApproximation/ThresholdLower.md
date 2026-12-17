# The critical constant from below

Fix $A>0$, put $h=A/\sqrt n$, $X=A^2/2$, and define
$$
M(X)=\min_{0\le q\le1}\frac{\exp(Xq)+\exp(X(1-q^2))}{2}.
$$

**Theorem.** Suppose a sequence of fan-in-two monotone arithmetic circuits approximates the permanent within two-sided factors $K_n\ge1$ on the center and the matrices $x_{ij}=\exp(hs_it_j)$, with arbitrary signs $s_i,t_j$. If the sizes satisfy $\log(s+1)=o(\sqrt n)$, then
$$
\liminf K_n^2\ge M(X).
$$
In particular, for any fixed $K$ with $K^2<M(X)$, the required size is $\exp(\Omega(\sqrt n))$. Otherwise one could take a subsequence of smaller logarithmic size and repeat the proof. The inputs used have ordinary rank at most two.

## 1. What a large product must look like

Pass to a subsequence realizing a finite lower limit, so $K_n$ is bounded. Sample a monomial from the output $F$ proportionally to its coefficient. The center comparison normalizes this distribution, giving
$$
\frac{F(x)}{F(\mathbf1)}\le K_n^2\frac{\operatorname{per}(x)}{n!}.
$$
At the all-positive and all-negative sign matrices this implies $\mathbb E e^{\pm h(d-n)}\le K_n^2$ for the degree $d$. Thus degrees outside $[n/2,2n]$ have vanishing mass.

Fix $0<\beta<1/4$. Apply the [homogeneous decomposition](Principle.md) with factor degree bound $\beta n$. There are at most $T=\exp(o(\sqrt n))$ products of homogeneous factors, each product containing at most $J=O(1/\beta)$ factors. Ignore products of mass below $1/(nT)$, losing at most $1/n$. All estimates below are uniform over the remaining products for fixed $\beta$.

In one such product let $L^k_{ij}$ be the expected exponent of entry $ij$ in factor $k$, obtained by sampling independently in each factor. Write $L=\sum_k L^k$ and $U_{ij}=1/n$. For all sign vectors $s,t$,
$$
h\sum_{ij}L_{ij}s_it_j
\le \log(nT K_n^2)+h\sum_{ij}U_{ij}s_it_j+2nh^2 .
$$
Indeed Jensen gives the lower estimate for the product, and exposing a uniform permutation successively gives the upper estimate for the target. Pairing completions by a transposition bounds each conditional range by $4h$, giving the stated exponential moment bound by Hoeffding's lemma. Flipping one sign vector gives the reverse estimate. By convexity the same bounds hold with either vector in $[-1,1]^n$. Consequently
$$
\max_{I,H}\left|\sum_{i\in I,j\in H}(L_{ij}-U_{ij})\right|=o(n),
\qquad
\sum_v|m_v-1|=o(n), \tag{1}
$$
where $v$ ranges over rows and columns, $m_{vk}$ denotes the corresponding marginal sum of $L^k$, and $m_v=\sum_k m_{vk}$. For the second claim take one sign vector constant and the other equal to the signs of the marginal deviations.

## 2. Sign averages and independent rounding

For a row $i$ write $N_i$ for its total sampled multiplicity. Average the ratio of the product's normalized value to the normalized permanent over random row signs, taking the column signs all positive. This gives
$$
B_R=\mathbb E\prod_i\cosh(h(N_i-1)).
$$
Define $B_C$ similarly for columns. For each side retain the vertices with $m_v\le2$, and let
$$
R=\frac1n\sum_{i\mid m_i\le2}\sum_k m_{ik}^2,
\qquad C=\frac1n\sum_{j\mid m_j\le2}\sum_k m_{jk}^2,
$$
using row indices for $R$ and column indices for $C$. We claim
$$
\log B_R\ge X(1-R)-o(1),\qquad
\log B_C\ge X(1-C)-o(1). \tag{2}
$$

By Jensen the logarithm is at least the sum of the expectations of $\log\cosh(h(N_v-1))$. Drop the nonnegative terms with $m_v>2$, whose total marginal mass is $o(n)$ by (1). For a single remaining vertex the factor counts are independent nonnegative integers. Replace each by independent rounding to the two nearest integers bracketing its mean, preserving that mean. This can only decrease the expectation of the convex function of their sum, since the chord between consecutive integers extends below all other integer values. This operation is carried out separately for each vertex. No joint rounding across vertices is needed.

The rounded sum $Z$ is bounded by $2J$, and $\operatorname{Var} Z\ge\sum_k(m_{vk}-m_{vk}^2)$ since integer counts satisfy $z^2\ge z$. Taylor expansion gives
$$
\mathbb E\log\cosh(h(Z-1))\ge
\frac{h^2}2\sum_k(m_{vk}-m_{vk}^2)-O_J(h^4).
$$
Summing and using (1) proves (2).

## 3. Orienting the mass

We next realize both concentrations approximately by splitting a uniform square between its row and column endpoints. For every $0<\eta<1$ there are numbers $0\le p_{ij}\le1$ with
$$
a_i=\frac1n\sum_j p_{ij},\quad b_j=\frac1n\sum_i(1-p_{ij}),
\qquad
R\le\frac1n\sum_i a_i^2+E,\quad
C\le\frac1n\sum_j b_j^2+E,\qquad
E=4(\eta+\beta/\eta^2)+o(1). \tag{3}
$$

Orient each contribution $L^k_{ij}$ toward the endpoint with larger $m_{vk}$, breaking ties arbitrarily. Write $z_{vk}$ for the mass received and $z_v=\sum_k z_{vk}$. For a retained vertex $m_v\le2$, the loss $m_{vk}^2-z_{vk}^2$ is at most $2\eta m_{vk}$ when $m_{vk}<\eta$, and otherwise at most $4(m_{vk}-z_{vk})$. In the latter case every lost contribution joins two vertices whose marginals in factor $k$ are at least $\eta$. Such rows and columns number at most $d_k/\eta$ on each side, for factor degree $d_k$. By (1) the mass of $L^k$ in that rectangle is bounded by $d_k^2/(n\eta^2)+o(n)$ since $L^k\le L$. Summing gives at most $\beta(n+o(n))/\eta^2+o(n)$ by $d_k\le\beta n$ and $\sum_k d_k=n+o(n)$. On either side we can therefore replace the sum of squares by $\sum_{v\mid m_v\le2}z_v^2$ at a loss bounded by $nE$, using $\sum_k z_{vk}^2\le z_v^2$.

To transfer these demands $z_v$ to uniform cell capacities, send flow from a source through vertex nodes of capacities $z_v$ to incident cell nodes with unrestricted connecting arcs, then to the sink with capacity $1/n$ per cell. For any subset of vertices its demand is at most the $L$-mass of all incident cells. That union is the complement of a rectangle, so the demand exceeds the available uniform capacity by at most $o(n)$ uniformly by (1). The max-flow min-cut theorem leaves at most $o(n)$ total unmet demand, since a finite cut with those vertices on the source side must include all their incident cells there. Assign unused capacity arbitrarily to incident endpoints. The resulting row and column receipts have the form $a_i,b_j$ in (3), with $p_{ij}$ the fraction sent to row $i$. On retained vertices $z_v\le2$, so the loss in squares from unmet demand is at most four times the unmet amount. This proves (3).

## 4. The extremal square

Let $W$ be a uniformly sampled row share $a_i$, let $W'$ be an independent copy and put $r=\mathbb EW^2$. Then
$$
\frac1n\sum_j b_j^2\le 1-\mathbb E\max(W,W'),
\qquad
\mathbb E\max(W,W')\ge \min(\sqrt r,2r-r^2). \tag{4}
$$
The first bound follows by averaging $(1-p_{ij})(1-p_{i'j})$ over columns for each row pair. The average is at most the smaller of $1-a_i,1-a_{i'}$.

For the second bound, the expectation of the maximum is $\int_0^1(1-F_W(t)^2)\,dt$, concave in the law of $W$. On its finite support with second moment fixed, the minimum is attained at a vertex of the probability polytope, supported on at most two points because there are two linear equality constraints. A single atom gives $\sqrt r$. For atoms $u<v$ bracketing $\sqrt r$, the expectation equals
$$
v-\frac{(v^2-r)^2}{(v-u)(v+u)^2}.
$$
For fixed $v>\sqrt r$ the denominator is log-concave in $u$ on $[0,\sqrt r]$, hence minimized at an endpoint. The endpoint $u=\sqrt r$ gives $\sqrt r$. At $u=0$ the value is $2r/v-r^2/v^3$, whose derivative has sign given by $3r-2v^2$ for $r>0$. Its minimum over $[\sqrt r,1]$ is at an endpoint. This yields (4), with $r=0$ immediate.

By (4), the mean of $\exp(X(1-r))$ and $\exp(X(1-n^{-1}\sum_j b_j^2))$ is at least $M(X)$. Indeed the first branch uses $q=\sqrt r$, the second $q=1-r$. These choices correspond to assigning a strip of the square to one endpoint class, with the two coordinate directions interchangeable.

Combining (2) and (3), every retained product has $(B_R+B_C)/2\ge e^{-XE-o(1)}M(X)$. Averaging over products with their original coefficient masses gives a lower bound for the circuit's mean normalized ratio on the two sign experiments. That ratio is at most $K_n^2$, and the retained mass tends to one. Take $n$ to infinity first, then $\beta$ to zero with $\eta=\beta^{1/3}$. This proves the theorem.

## 5. The factor-two value

The function $M$ is continuous and strictly increasing, since every objective is strictly increasing in $X$ and the minimum is attained. Also $M(0)=1$ and $M(X)\ge e^{X/2}$ by the arithmetic-geometric mean inequality. Thus there is a unique $X_*$ with $M(X_*)=4$. It lies in $(2,3)$ by testing $q=0.65$ at $X=2$ and using the lower bound at $X=3$.

For $2\le X\le3$, the derivative in $q$ of the objective has the sign of
$$
X(q^2+q-1)-\log(2q).
$$
This expression is strictly convex, positive near zero and at one, and negative at $1/2$. Hence only the larger zero can be an interior minimum. Both endpoints give $(1+e^X)/2>4$, so at the threshold the minimizing $q_*$ is the unique zero in $(1/2,1)$. Bisection there and then in $X$ gives
$$
q_*\approx0.676414043,\qquad
X_*\approx2.256045379,\qquad
A_*=\sqrt{2X_*}\approx2.124168251.
$$
