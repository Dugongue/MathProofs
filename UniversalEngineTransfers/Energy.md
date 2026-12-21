# The first possible change of topology in a constraint energy

Let $P$ be a finite product of probability simplices. Row $i$ has $d_i\le d$ letters. A forbidden pattern $e$ specifies a letter $a_{ei}$ at each of a nonempty set $I_e$ of at most $k$ distinct rows. Give it weight $w_e>0$. For a finite nonempty list put

$$
q_e=w_e\prod_{i\in I_e}p_i(a_{ei}),\qquad E=\sum_e q_e,\qquad P_t=\{p\in P:E(p)\le t\}.
$$

Thus $E$ is the expected total cost under independent sampling. Its zero set is a complex of products of faces, one for each nonempty support box on which every assignment is legal.

**Theorem.** For unit weights and $0\le t<d^{1-k}$, $P_t$ strongly deformation retracts onto $P_0$. The homotopy never increases energy and never introduces a letter absent from its starting point. It respects every symmetry permuting rows and letters and preserving the weighted list. For every $k,d\ge2$, the bound is sharp for homology.

This tolerance uses total cost. With average cost over $M$ unit tests the tolerance is divided by $M$.

## A weighted version

Choose positive numbers $b_i$ and for each pattern of size $m_e\ge2$ put

$$
Z_e=\frac{\sum_{i\in I_e} b_i}{m_e-1}.
$$

Require $b_i\le Z_e$ on that pattern. Define $L_e=w_e\prod_{i\in I_e}d_i^{-b_i/Z_e}$ for these patterns, and $L_e=w_e$ for unary patterns. The theorem holds whenever $t<\min_e L_e$. Taking every $b_i=1$ proves the uniform guarantee. For a single binary table concentrate the weights arbitrarily close to the row with fewer letters to get the open range below the smallest positive entry divided by the smaller alphabet size.

## Entropy at a stationary point

Work on the relative interior of any product face. Write $D_i(a)=\partial E/\partial p_i(a)$ and $E_i=\sum_{e:i\in I_e}q_e$. Stationarity along the face means $D_i(a)=E_i$ for all supported letters, since the derivative is constant there and its mean is $E_i$. The $q_e$-mass of incident patterns using $a$ is then $p_i(a)E_i$.

Suppose $0<E<\min_e L_e$ at such a point. Ignore zero terms. For each remaining term and each of its rows,

$$
q_e/p_i(a_{ei})\le E_i\le E.
$$

This rules out positive unary terms. Write $s_{ei}=-\log p_i(a_{ei})$. For every $i\in I_e$,

$$
\sum_{j\in I_e\setminus\{i\}}s_{ej}\ \ge\ \log(w_e/E)\ >\ \sum_{j\in I_e}(b_j/Z_e)\log d_j.
$$

Average over the omitted row $i$ with probabilities $1-b_i/Z_e$, which sum to one. Multiplication by $Z_e$ gives

$$
\sum_{i\in I_e} b_i s_{ei}>\sum_{i\in I_e} b_i\log d_i .
$$

Multiply by $q_e$ and sum. The left side becomes $\sum_i b_i E_i H(p_i)$, where $H$ is entropy in natural units. The right side is $\sum_i b_i E_i\log d_i$. The entropy bound gives a contradiction. Thus no such stationary point exists, including on the boundary.

## From the gap to a relative deformation

First use the polynomial vector field

$$
\dot p_i(a)=p_i(a)(E_i-D_i(a)).
$$

Row sums are preserved and coordinate hyperplanes are invariant. Solutions on the compact product exist for all positive time. Along them

$$
\dot E=-\sum_i\sum_a p_i(a)(D_i(a)-E_i)^2 .
$$

Fix $0<\eta<(\min_e w_e)d^{-k}$. On the compact band $\eta\le E\le t$ the rate of decrease has a positive minimum if the band is nonempty. Stop each trajectory when it first reaches $\eta$, with stopping time zero for points already below. The stopping time is continuous by strict crossing and the rate bound. Running for a fraction of this time deforms $P_t$ into $P_\eta$ and fixes exact points.

For the second stage start at $p$ with $E(p)\le\eta$. Increase $s$ from zero to $r=(E(p)/\min_e w_e)^{1/k}<1/d$. In each row replace the coordinates by $(p_i(a)-s)_+$ and normalize by their sum. This is continuous, including at $E=0$. Every term has an initial factor at most $r$, so all vanish at the end.

Take any term of size $m$ still positive and write $g$ for the geometric mean of its initial factors $x_j$. We have $g\le r$. Between changes of support the logarithmic derivative of its normalized product is at most

$$
\frac{m}{1/d-s}-\sum_j\frac1{x_j-s}
\ \le\ \frac{m}{1/d-s}-\frac{m}{g-s}<0.
$$

Indeed a row with $h$ surviving letters has normalizer at least $1-hs$, so its contribution from normalization is at most $h/(1-hs)$. The geometric mean of $x_j-s$ is at most $g-s$ by concavity of $u\mapsto\log(\exp(u)-s)$ on its domain, and the arithmetic mean of reciprocals dominates their geometric mean. Terms that vanish stay zero. Both stages commute with the stated symmetries.

## Sharpness

Forbid the $d$ constant words on $k$ rows of size $d$. On the diagonal of identical rows, convexity gives $E=\sum_a p(a)^k\ge d^{1-k}$. On the affine slice with column sums $k/d$, the arithmetic–geometric mean inequality gives $E\le d^{1-k}$, strictly except at the uniform point.

A sufficiently small closed ball centered at that point in the slice has dimension $(k-1)(d-1)$. Its boundary lies in some strictly lower sublevel by compactness. Throughout the open sublevel below the threshold, subtract the average row from every row and normalize the resulting matrix to unit length. This is defined off the diagonal and maps to the unit sphere parallel to the slice. On the boundary sphere it is radial identification. Hence the boundary gives a nonzero reduced integral homology class at every level from its maximum energy up to the threshold, exclusive. The ball kills it at the threshold.

## What transfers

Vertices of the zero complex are satisfying assignments. Two are joined by an edge exactly when they differ in one variable. Every cell has connected edge graph, so connectivity in the entire sublevel below the bound agrees on these vertices with legal single-variable reconfiguration. All higher homotopy groups at exact base points also agree. The guarantee survives adding arbitrary further patterns satisfying the same bounds, with no dependence on their number. The proof gives no uniform running time for tracing the deformation.

For related continuous Boolean objectives see Kyrillidis, Shrivastava, Vardi and Zhang, [FourierSAT](https://arxiv.org/abs/1912.01032). For reconfiguration of constraints see Kimura, [Towards an algebraic approach to the reconfiguration CSP](https://arxiv.org/abs/2511.22914). The arguments here are direct. This is a mathematical proof in prose, with no claim of priority.
