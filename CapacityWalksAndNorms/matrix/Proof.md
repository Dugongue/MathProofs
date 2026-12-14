# Hardness of entrywise rank-one approximation away from the Euclidean exponent

Fix any rational $1<p<\infty$, $p\ne2$. It is NP-hard under deterministic polynomial many-one reductions, given a **symmetric rational** matrix $A$ and a positive rational $\epsilon$, to decide
$$
                 \min_{\operatorname{rank} B\le1}\|A-B\|_{p,\mathrm{entry}}<\epsilon .
$$
The competitor may be an arbitrary real matrix. The same reduction works if it is required to be symmetric positive semidefinite. There is an inverse-polynomial gap. Polynomial degrees here may depend on the fixed exponent and can be large.

Together with [Gillis and Vavasis](https://arxiv.org/abs/1509.09236) at one and the singular value decomposition at two, this gives a rank-one polynomial-time versus NP-hard classification for ordinary finite rational norm exponents with unrestricted competitors. The problem is the rank-one restriction of [Schaefer, Cardinal and Miltzow, A-Open8](https://arxiv.org/pdf/2407.18006#page=85). We do not obtain existential-real completeness for these exponents. Hardness with variable rank was already studied in [A PTAS for low-rank approximation](https://arxiv.org/abs/1807.06101). See also [global correlation rounding](https://arxiv.org/abs/2604.22699) for approximation algorithms. We address inverse-polynomial precision, leaving constant relative error untouched.

Write $q=p/(p-1)$, $a=1/(p-1)$. Vector norms on base matrices use counting measure. We first construct a positive semidefinite matrix $W$ for which the bilinear optimum $\Lambda=\|W\|_{p\to q}$ has a hard inverse-polynomial gap. We then replace each entry by a sparse incidence matrix. In the rescaled loss this retains the linear term and makes the nonlinear correction uniformly small even for fits with unbounded individual coordinates.

## 1. The norm source for $p>2$

For positive semidefinite $W$,
$$
 \Lambda=\max_{\|x\|_p,\|y\|_p\le1} x^tWy
         =\max_{\|x\|_p\le1}x^tWx
$$
by duality and Cauchy–Schwarz. For a graph with $n$ vertices use $W=I+\tau L$ with $L$ its graph Laplacian. Scale to $\sum |x_i|^p=n$, multiplying $\Lambda$ by $n^{2/p}$. The maximum of $\sum x_i^2$ is $n$, attained precisely by signs. Put $s_i=\mathrm{sign}(x_i)$, choosing one at zero. There is a constant $c_p>0$ with
$$
 n-\|x\|_2^2\ge c_p\|x-s\|_2^2.
$$
Indeed $(2/p)(u^p-1)+1-u^2$ divided by $(u-1)^2$ on $u\ge0$ is strictly positive away from one by strict convexity in $u^2$, has positive limit at one and tends to infinity at infinity. Sum at $u=|x_i|$. Since $\|L\|_{\rm op}\le 2n$, replacing $x$ by $s$ changes the Laplacian term before scaling by at most $4n^{3/2}\|x-s\|_2$. Completing the square gives, with $C$ the maximum cut size,
$$
 n+4\tau C\ \le\ n^{2/p}\Lambda
 \ \le\ n+4\tau C+4n^3\tau^2/c_p .
$$
Take $\tau=c n^{-4}$ for a sufficiently small positive rational constant. The integer MAX CUT gap survives.

## 2. The norm source for $1<p<2$

Here $q>2$. We give an inverse-polynomial CLIQUE hardness argument for the $2\to q$ norm, including nonintegral exponents. The classical $2\to4$ case and connections to other hardness questions appear in [Barak et al.](https://arxiv.org/abs/1205.4484). For a matrix $B$ constructed below, use $W=BB^t$. Then $\Lambda=\|B\|_{2\to q}^2$ by the preceding quadratic identity and duality.

### 2.1 A finite distribution with a strictly isolated maximum

Write $\sigma_0=(q-1)^{-1/2}$. We need a centrally symmetric distribution on $Z\in\mathbb R^d$ of polynomial support, computable in polynomial time for fixed $q$. Its coordinate bound is constant. For every Euclidean unit vector $v$, $X=Z\cdot v$ has second moment one and fourth moment three. It has bounded absolute moments up to a fixed even order $j>\max(q+2,6)$ uniformly in $d,v$. In addition,
$$
               \mathbb E|t+\sigma_0 sX|^q < 1
               \quad(t^2+s^2=1,\ s>0,\ t\ge0),                  \tag{1}
$$
with a uniform gap on each compact arc away from $s=0$.

In a single layer choose with probability $1/3$ the symmetric sign law, otherwise the law with probabilities $1/8,3/4,1/8$ at $-2,0,2$. Conditional on this choice use $K$-wise independent samples across coordinates with $K\ge j$. Both laws have variance one. The mixed fourth moment is $(1+2\cdot4)/3=3$, and distinct coordinate squares have mixed moment one. Multiply the layer by an independent common sign for central symmetry. Sum $m$ independent layers and divide by $\sqrt m$. The fixed integer $m$ may be taken square. For each layer, evaluation of random polynomials of degree below $K$ at distinct elements of a binary field of size between $\max(8,d)$ and $2\max(8,d)$ gives the required independence by interpolation. Use three bits per output to realize the conditional laws. Irreducible binary polynomials of the required degree can be found by trial division in time polynomial in $d+1$. Enumerate all choices with probabilities. For fixed $K,m$ this takes polynomial time.

The moments follow by expansion. At fixed even order $h\le K$ the conditional layer expansion contains only even multiplicities. The sum of their absolute contributions is bounded in terms of $h$ alone by grouping equal indices and using $\sum v_i^2=1$, $|v_i|\le1$. Expansion for normalized independent layers gives bounded moments and convergence, as $m,K$ grow, to standard normal moments at every fixed order, uniformly in $v,d$. Only paired layers contribute in the limit.

For a standard Gaussian $G$, $F(u)=\mathbb E|t+\sqrt u G|^q$ satisfies
$$
       F'(u)=q(q-1)\mathbb E|t+\sqrt u G|^{q-2}/2
                  < q(q-1) F(u)^{1-2/q}/2
$$
for $u>0$, by Gaussian integration by parts and strict power means. Integration for $F^{2/q}$ gives strict (1) at $u=s^2/(q-1)$. On any compact arc $s\ge s_0>0$ this transfers uniformly for large fixed $m,K$. Otherwise take a violating sequence with both tending to infinity and converging arc parameters. Moment convergence gives weak convergence to the Gaussian by moment determinacy (tightness follows from variance, and higher moments give uniform integrability). A bounded moment above $q$ then gives convergence of the expectations, a contradiction.

Near zero use $r=s/t$. Uniformly for small $r$,
$$
 (1+r^2)^{q/2}-\mathbb E|1+\sigma_0 rX|^q
       = d_q r^4+O_q(r^5),\qquad d_q=\frac{q(q-2)}{4(q-1)}>0.       \tag{2}
$$
This follows from the second and fourth moments and symmetry. The Taylor remainder on $|z|\le1/2$ is bounded by a constant times $|z|^5$. Elsewhere it is bounded by a constant times $|z|^5+|z|^j$ using the degree-four Taylor polynomial at zero of $|1+z|^q$. Thus the small arc can be fixed before choosing the constants in the compactness argument. Only existence of fixed integers depending on the fixed exponent is used in the polynomial-time assertion.

### 2.2 A cubic perturbation

For a simple graph on $n$ vertices assign one coordinate per vertex and one per edge, so $d=n+|E|$. Put
$$
 H(v)=\sum_{ij\in E} v_i v_j v_{ij}.
$$
The squared maximum on the unit sphere is $h_\omega^2=(2/27)(1-1/\omega)$ for clique number $\omega$. Indeed, allocating mass $u$ of the squared norm to vertices gives maximum squared value $u^2(1-u)\max\sum_{ij\in E}z_i z_j$ by Cauchy–Schwarz, with $z$ in the probability simplex. For nonadjacent vertices move all mass of the pair to whichever has the larger neighbor sum. This does not decrease the objective and ends on a clique, where uniform weights are optimal. Now maximize at $u=2/3$.

For a CLIQUE threshold $2\le k\le n$ put
$$
 b=q(q-1)(q-2)\sigma_0^3,\qquad
 A=\frac{b^2}{8d_q}(h_k^2+h_{k-1}^2),\qquad
 \sigma=\sigma_0\sqrt{1-2A\eta^2/q}.
$$
Here $\eta=c n^{-5}$ for sufficiently small fixed positive rational $c$. Tilt each probability by multiplying by $1+\eta H(Z)$. This lies between $1/2$ and $3/2$ by the coordinate bound and has mean one. Write $\mathbb E_*$ for the new expectation. For a unit $v$ the even moments do not change, the first moment stays zero and
$$
                  \mathbb E_* X^3=6\eta H(v).
$$
Indeed in each product of up to six coordinates any odd coordinate multiplicity gives zero by conditional independence and symmetry through order six. Products of three distinct squared coordinates have mean one, since conditional on all layer types their variances are one and these three coordinates are independent (common signs may also be conditioned on).

Take a row $(1,\sigma Z)$ multiplied by the $1/q$ power of its new probability for every outcome. The resulting matrix $B$ satisfies
$$
 \|B\|_{2\to q}^q=\max_{t^2+s^2=1,\ t,s\ge0,\ \|v\|_2=1}
                   \mathbb E_* |t+\sigma s X|^q.
$$
On each fixed compact arc away from zero this is strictly below one for small $c$ by (1), bounded moments and the uniform $O(n^2\eta)$ tilt. Near zero the difference from one, multiplied by $(1+r^2)^{q/2}$, is
$$
 r^2\left[-A\eta^2+b\eta r H(v)-d_q r^2+
                 O_q(\eta^3 r+\eta^2 r^2+r^3)\right].                \tag{3}
$$
This follows from (2) with the changed second and third coefficients and unchanged fourth moment. In particular the third coefficient is nonzero also for $q=3$.

For a sufficiently small fixed arc and $r\ge C_q\eta$ in that arc the bracket is negative by the quadratic term, choosing $C_q$ large. For $0<r\le C_q\eta$, divide the bracket by $\eta^2$ and put $z=r/\eta$. The result is
$$
            -A+bz H(v)-d_q z^2+O_q(\eta).
$$
The maximum of the main part over $z\ge0,v$ is $-A+b^2h_\omega^2/(4d_q)$, separated from zero on either side by at least a positive constant times $n^{-2}$. Thus for NO inputs the norm power is exactly one, attained at $s=0$. For YES inputs choose $z=bh_\omega/(2d_q)$, bounded above and bounded away from zero, to obtain at least $1+c_q\eta^4/n^2$ for some fixed $c_q>0$. This is the required inverse-polynomial gap. Optimum values and coefficients have polynomial bounds. To work with rational $B$ round its entries to sufficiently high inverse-polynomial precision before forming $BB^t$. The norm changes by at most the Frobenius norm of the rounding error since $q>2$. All fixed rational powers can be approximated by bisection. Use a smaller rational lower bound on the gap and reserve a quarter of it for rounding.

## 3. A sparse matrix encoding of the bilinear norm

Let $W$ now be a symmetric positive semidefinite rational matrix of order $l$ with $\Lambda$ and its entries polynomially bounded. Define
$$
            D_{ij}=\operatorname{sign}(W_{ij}) |W_{ij}|^{a}.
$$
We can achieve any prescribed inverse-polynomial additive accuracy in the following identity, using a polynomial-size symmetric target $A$. Write $\delta=1/P$ for reciprocal prime $P$ and $N=P^{h+1}$ for fixed positive integer $h$. Then
$$
 \frac{\|A\|_{p,\mathrm{entry}}^p-
        \min_{\operatorname{rank} B\le1}\|A-B\|_{p,\mathrm{entry}}^p}
      {N^2\delta^q}
       =(p-1)\Lambda^q+o(1).                                        \tag{4}
$$
Here the error is controlled by the choice of $P,h$ as specified below. The same estimate holds for positive semidefinite competitors.

Index a symmetric zero-one matrix $M$ by $(x,u)\in\mathbb F_P^h\times\mathbb F_P$, joining $(x,u),(y,v)$ exactly for $u+v=x\cdot y$, including diagonal positions. Each row has density $\delta$. Two distinct rows with different first coordinates have $P^{h-1}$ common ones, and rows with the same first coordinate have disjoint supports. Consequently $(M-\delta J)(M-\delta J)^t$ is block diagonal with blocks $P^h(I-J_P/P)$, where $J$ denotes all ones of the indicated size.

Write $\mathbb E$ for uniform averaging over the two independent indices and use probability norms on each index. For any fixed $r>1$ this gives
$$
 |\mathbb E (M-\delta)fg|\le 3N^{-\gamma_r}\|f\|_r\|g\|_r,\qquad
 \gamma_r=\min((r-1)/8,1/4).
$$
Indeed after normalization truncate both functions at magnitude $N^{1/8}$. The lost terms cost at most $2N^{-(r-1)/8}$ by independence and first moments. The remaining expectation is bounded by $N^{1/4}\sqrt{P^h}/N\le N^{-1/4}$.

Use target blocks $D_{ij} M$. Write an arbitrary rank-at-most-one competitor in blocks $\delta^a f_i g_j^t$. Set $u_i=\|f_i\|_p$, $v_j=\|g_j\|_p$, $R=\|u\|_p\|v\|_p$. The means are denoted by bars. For a scalar $z=f_i g_j$, the loss minus baseline divided by $\delta^q$ at an entry is
$$
 |z|^p-p\delta^{-1}M W_{ij} z + M E_{ij}(z),
$$
where with $t=\delta^a z$,
$$
 E_{ij}(z)=\delta^{-q}(|D_{ij}-t|^p-|D_{ij}|^p+
                          pW_{ij}t-|t|^p).
$$
Choose $0<\beta<\min(1,p-1)$. By convexity $E_{ij}\ge-|z|^p$. For $|t|\ge1$ the mean value theorem instead bounds the negative part before division by a constant polynomial in $1+\max|D_{ij}|$ times $|t|^{\max(p-1,1)}$. Combining the two ranges,
$$
               E_{ij}(z)\ge -C\delta^{-a\beta}|z|^{p-\beta}.
$$
Average and sum over all blocks. For the linear term apply mixing with $r=p$. For the error term apply it to $|f_i|^{p-\beta},|g_j|^{p-\beta}$ with $r=p/(p-\beta)$. With $\gamma$ the smaller exponent, the rescaled loss difference is at least
$$
 R^p-p\bar f^t W\bar g
 -C'\left[\delta^{-1} N^{-\gamma}R+
        \delta^{-a\beta}(\delta+N^{-\gamma})R^{p-\beta}\right],       \tag{5}
$$
where $C'$ is polynomially bounded, absorbing at most $l^2$ terms. This estimate includes factors supported on a single position.

Choose fixed $h$ with $(h+1)\gamma>2$. Both error coefficients decay as fixed positive powers of $\delta$ times polynomial bounds since $a\beta<1$. First make each at most one. As $\bar f^t W\bar g\le\Lambda R$, any competitor beating or tying zero has $R^p\le(p\Lambda+1)R+R^{p-\beta}$, forcing $R$ polynomially bounded (absorb the last term when $R^\beta\ge2$). Increase $P$ further so the errors on this range are below the requested accuracy. The minimum of $R^p-p\Lambda R$ on $R\ge0$ is $-(p-1)\Lambda^q$.

For the opposite direction take $f_i=g_i$ constant on each block, the constants given by a maximizing unit vector for the quadratic form times $\Lambda^{a/2}$. The linear term is exact by regularity. For bounded $|z|\le\Lambda^a$, the absolute nonlinear correction averaged over the block is at most a polynomial times $\delta^{\min(1,a)}$. Indeed for $p\ge2$ the first-order Taylor remainder on the relevant bounded interval is polynomial times $|t|^2$, and for $1<p<2$ it is at most a constant times $|t|^p$ by Hölder continuity of the derivative. Include the subtracted $|t|^p$ and use density $\delta$. This proves (4) with inverse-polynomial accuracy by taking $P$ sufficiently large but polynomially bounded. Such a prime can be found by trial division and Bertrand's postulate.

## 4. The strict threshold and scope

The gaps from §§1–2 persist under $\Lambda\mapsto(p-1)\Lambda^q$ because the source thresholds stay bounded away from zero. Choose the accuracy in (4) below one tenth of the resulting guaranteed gap. Subtract its mapped midpoint times $N^2\delta^q$ from the baseline to set the loss threshold. The baseline is $N^2\delta\sum |W_{ij}|^q$, so for sufficiently large $P$ the threshold is positive (the norm is polynomially bounded and some entry has at least inverse-polynomial magnitude). Both the unscaled powered gap and the gap after taking the $p$th root remain at least inverse polynomial since all scales are polynomially bounded above and below where needed.

Finally round each $D_{ij}$ symmetrically and round the rooted threshold to rationals within a sufficiently small fraction of this gap. Distance to either competitor set is one-Lipschitz in the ambient entrywise norm, so the target rounding is harmless with a further factor $(lN)^{2/p}$ in the precision. Baseline and powers are computed to the same required accuracy by rational bisection. All quantities need only polynomially many bits. This gives one rational strict-threshold instance for the original decision problem. Scaling to clear common dyadic denominators is also possible. No exact equality test of irrational quantities is required.
