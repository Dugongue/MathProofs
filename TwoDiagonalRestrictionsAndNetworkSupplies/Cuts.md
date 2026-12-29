# The two-cut frontier with both arithmetic errors

Here the budgets measure ranks **available in a decomposition of the image**. There is no fixed supply tensor in the frontier theorem. This distinction matters for (QX).

For a graph of fixed finite size, let $Y_n$ be its product of wires with edge dimensions $d_{e,n}$ satisfying $\log_2 d_{e,n}=nw_e+o(n)$. Group the labels at each vertex. Fix two cuts $J,K$. Let $u,v$ be the total weights crossing only $J$, only $K$, respectively. Label a vertex by its two side bits. Let $t,z$ be the total weights between $00,11$ and between $01,10$, respectively, and put $P=t+z$.

We use the exact frontier of [Zhu, Ren and Liu, Theorems 2.2 and 7.3](https://arxiv.org/pdf/2612.31998#page=2), who also treat fixed relative Frobenius error. We transfer the frontier to simultaneous divisibility and small errors by using [Arithmetic tensor geometry, Theorems 5.8 and 8.1](https://mathcommunity.github.io/oai-math-revised/papers/Arithmetic-tensor-geometry-December-11-2026/paper.pdf#page=27). The large error below may have arbitrarily large norm.

## Statement

Allow
$$
 Y_n=M_n+L_n+G_n,\qquad 2^{B_n}M_n\text{ integral},\qquad
 G_n\in2^{Q_n}\mathbb Z^{\rm format}
$$
with $B_n\ge0$, $Q_n\ge1$ integers. Suppose
$$
 \log_2(1+B_n/Q_n)=o(n),\qquad
 \|L_n\|_F/\|Y_n\|_F\le2^{-\Omega(n)} .
$$
There is no bound on the absolute entries of $M_n$. Seek $M_n=A_n+C_n$ with ranks on $J,K$ respectively at most $2^{na+o(n)},2^{nb+o(n)}$, $a,b\ge0$. The decomposition can even be taken in the complex Zariski closure of the set of sums at the stated ranks, although $M_n$ itself must have the stipulated arithmetic form.

**Theorem.** The feasible region is exactly
$$
 a\ge u+P \quad\text{or}\quad b\ge v+P
 \quad\text{or}\quad
 \left[tz>0,\quad(a-u)_+^2+(b-v)_+^2\ge 2(t^2+z^2)\right].
$$
For $Y_n=X_{2^{kn}}$ and the two balanced cuts separating both pairs, this gives $a^2+b^2\ge4k^2$. In particular the least common exponent is $\sqrt2\,k$. The result includes any integral tensor congruent to $Y_n$ modulo two as a test for the lower bounds. The exact upper bounds choose the image to be $Y_n$.

## Proof

We give the lower bound also for a fixed finite family of cuts with separate budgets $a_I$. Split the vertex legs back into their incident labels. Give the two ends of each edge opposite unit directions $u_{ie}$ in the plane. Use distinct points initially and pass to coincident directions in the final continuous inequality. A vertex cut is interpreted as the cut of all its corresponding endpoint labels. Splitting preserves that flattening rank.

Write $H_n=\sum_e\log_2 d_{e,n}$. The target wire value on these sites is $2H_n$. In Theorem 8.1 of the cited arithmetic tensor geometry paper use base two, the indicated denominator and divisibility exponents, and the ordinary complex plane supremum $\mathcal P$. Both excess costs vanish, since creating all endpoints at the origin costs exactly $2H_n$ by the wire law. Put
$$
 \alpha=\log_2(1+3\|L_n\|_F/\|Y_n\|_F),\quad
 \beta=B_n/(B_n+Q_n),\qquad \theta=1-\alpha-\beta.
$$
Then $\theta>0$ eventually and
$$
 2H_n-\mathcal P(M_n)
   \le \Delta\,\mathcal H(\theta,\alpha,\beta)/\theta=o(n),
$$
where $\Delta$ is the bounded mean width of the endpoints and $\mathcal H$ denotes entropy in bits. Indeed $s=1-\beta=2^{-o(n)}$, $\alpha=o(s)$, $\theta\sim s$ and the entropy is at most $h_2(s)+s$ by splitting the mass $s$ into two parts. Here $h_2$ is binary entropy. The quotient is $O(1+\log(1/s))$. The case of no positive total weight is immediate from the first alternative of the theorem.

For any cut $I$ put
$$
 f_I=\sum_{i\in I}\sum_{e\ni i}w_e u_{ie}.
$$
As in [Zhu, Ren and Liu, Lemma 2.1](https://arxiv.org/pdf/2612.31998#page=5), a term with rank budget $a_I$ can be made at two auxiliary points $\pm\tau v$, where $v=f_I/\|f_I\|$ if $f_I\ne0$. Join the points by a wire with dimension the rank, and ship all endpoints to their prescribed sites. The two centers prepare the factors of a matrix rank decomposition. The estimate $\|u-\tau v\|\le1-\tau\langle u,v\rangle+\tau^2/2$ for unit vectors gives the upper bound
$$
 2H_n-2n\tau(\|f_I\|-a_I)+H_n\tau^2+o(n)
$$
for fixed $\tau$. If every budget is strictly below its norm, a fixed small $\tau$ saves a positive multiple of $n$ on every term. The finite sum costs only a bounded extra amount. These estimates hold uniformly over all ordinary plane functionals.

For clarity, the same bound applies to border sums. At fixed $n$ the sum is a restriction of a fixed direct sum of the indicated wire networks with trivial auxiliary outputs. The closure of this image still satisfies its spectral upper bound. Indeed a point of the closure can be reached by Laurent-series maps with regular output and the given constant term. To see this, compactify the parameter space projectively, take the closure of the graph over the affine output space and lift the point by properness. Cut an irreducible curve through a lift meeting the dense open graph (successive general hyperplane sections through the lift), normalize it and take a local parameter. A point already in the image needs no curve. Truncate the Laurent maps high enough that no coefficient through degree zero changes, using the finite lower degrees of the other maps. Clear poles by a common total shift. In the $l$-th power, the leading coefficient is the desired power and can be extracted by interpolation using $O_n(l+1)$ copies. Taking $l$-th roots gives the spectral bound. No arithmetic control of these auxiliary decompositions is needed.

Comparison with the lower bound on $\mathcal P$ now proves that for **every** choice of unit directions at least one $a_I\ge\|f_I\|$. For two cuts align each of the two common crossing bundles in one direction, giving vectors $U,V$ of lengths $t,z$. Align the exclusive edges with their respective common sums. The norms become $u+\|U+V\|,v+\|U-V\|$. If $tz=0$, these are the two single-cut thresholds. Otherwise the squared lengths range over the line segment of sum $2(t^2+z^2)$ with both coordinates between $(t-z)^2$ and $(t+z)^2$. When both single-cut budgets fail and the circle inequality fails, a point on that segment exceeds both squared residual budgets strictly. This contradicts the necessary condition. Endpoints and coincident directions follow by continuity or an arbitrarily small perturbation retaining strict failure.

Conversely the rational exact constructions of the cited two-cut theorem give the budgets with both errors zero, using base dimension $2^n$ and the indicated asymptotic weights. For alphabet rounding one may enlarge dimensions by padding, with $2^{o(n)}$ extra factors paid for by expansion. $\square$

For (QX) the arithmetic hypotheses follow at high enough fixed precision from the height bound and the fixed number of legs. The estimate rules out certain decompositions of a witness. Exact synthesis from an arbitrary fixed supply imposes the additional requirement that the whole target be made by local maps from that supply.
