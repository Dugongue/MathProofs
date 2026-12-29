# Fixed-radius Moore gaps from two traces and integral points

Let
$$
 M(d,k)=1+d\sum_{i=0}^{k-1}(d-1)^i .
$$
All graphs are nonempty, finite, simple and undirected.

**Theorem.** For every fixed $k\ge6$ the defect below $M(d,k)$ for maximum degree at most $d$ and diameter at most $k$ is $\Omega_k(d)$. The excess above $M(d,k)$ for minimum degree at least $d$ and girth at least $2k+1$ is $\Omega_k(d^{1+\eta_k})$ for some $\eta_k>0$.

More precisely, put $K=k+1$. If $K\notin\{8,10,12\}$, put
$$
 m=\varphi(K)/2,\quad h=m/\gcd(m,2),\qquad
 \delta_K=\frac{1-1/h}{2K}.
$$
In the other cases take
$$
 \delta_8=\frac1{40},\quad \delta_{10}=\frac1{60},\quad
 \delta_{12}=\frac1{90}.
$$
Then, for any
$$
 0<\rho<\rho_k^*:=\frac{k^2\delta_K}{2(1+k\delta_K)},
 \tag{1}
$$
the diameter defect is eventually greater than $d^\rho$ and the girth excess is eventually greater than $d^{2\rho}$. Here $\rho_k^*>1/2$ for every $k\ge6$, and $\rho_k^*/k\to 1/6$ as $k\to\infty$. The large-degree thresholds may depend on $k,\rho$.

The diameter results are upper bounds in [ProofAtlas 500](https://www.proofatlas.ai/data/open-problems/top500-v36-status-12.json). They leave the extremal orders and constructions open. See [Garbe](https://arxiv.org/abs/2611.26037) for the spectral approach at radii three and five, and [OpenAI and Cinna Davis](https://itsdavis.com/) for [positive powers at every fixed radius at least three](https://itsdavis.com/solved-conjectures/results/moore-fixed-radius/proof/). We develop the method of [*Linear Moore gaps for diameter five and girth eleven*](../LinearMooreGaps/Radius.md). At larger radii the constants in the two traces generally become irrational. We show that the possible trace expansions are restricted by integral points on plane curves. This replaces a small-exponent rationality argument by a quantitative separation from the endpoint weights of the path spectrum.

## 1. Moving repeats for general radius

In the diameter problem with $f=M(d,k)-n=o(d)$, $n$ the order, the graph is $d$-regular of girth at least $2k-1$ for large $d$. Indeed a degree shortfall at the root loses at least $1+\dots+(d-1)^{k-1}$ positions in the tree of nonbacktracking walks. A shortest cycle of length at most $2k-2$ gives two arcs of lengths at most $k-1$ joining the same endpoints, which can be extended together in $d-2$ ways at the far end.

Let $E_{xy}$ count walks without backtracking from $x$ to $y$ of lengths zero through $k$ in excess of one. This symmetric nonnegative matrix commutes with the adjacency matrix $A$, by the walk polynomial identity of §3. Its row sums are $f$. Then
$$
 \frac{\operatorname{tr}(E^2)}n=O(f).
 \tag{2}
$$

Here is the extension of [the repeat sequence method of OpenAI and Cinna Davis](https://github.com/1337isnot1337/solved-conjectures/blob/main/results/moore-fixed-radius/diameter-three/SEQUENCES.md) and [the two moves at radius five](../LinearMooreGaps/Radius.md). An edge is bad if on a $(2k-1)$- or $2k$-cycle. Each vertex meets at most $2f$ bad edges, since each starts a walk of length $k$ to a repeat, that is, an endpoint with positive $E$ entry. At most $2f$ walks from the vertex go to repeats. A length-$k$ nonbacktracking walk containing a nonbad edge is unique between its endpoints among walks under consideration. In fact two different walks would be simple paths whose edge sets have nonempty symmetric difference decomposing into cycles. There is room for exactly one cycle and no shared edge, so the interiors would be disjoint and all edges bad.

Set $a=1$ for odd $k$ and $a=2$ for even $k$, and $r=(k-a)/2$. Let $A_a$ be the distance-$a$ matrix. Then
$$
 (d-18f-2)^r\operatorname{tr}(A_a E^3)\le nf^3 .
 \tag{3}
$$
To verify this, take sequences $v_0,v_1,v_2,v_3$ weighted by the product of the three consecutive entries of $E$. Start with positive weight and ends at distance $a$. Move all vertices to neighbors, using a matrix for each consecutive pair $u,v$ with $e=E_{uv}>0$. The block of $E$ on their two neighborhoods has all row and column sums at least $e$ since $AE=EA$. Its total is at most $de+f$ since $AEA=A^2E$ and $A^2$ is at most one off the diagonal. Decrease entries nonnegatively to give all rows sum $e$, then trim columns exceeding $e$ down to $e$, losing at most $f$ in this second step. Zero rows and columns for bad steps and any column indexed by a neighbor of a repeat of $u$ other than $v$. This costs at most $5f$ lines by uniqueness of common neighbors for distinct vertices. Divide by $e$ to obtain a matrix with row and column sums at most one and total at least $d-6f$.

For the move, multiply the weight by the three matrix entries for the chosen neighbors. Thus transferred weight does not exceed the new sequence weight. At each end exclude reversal along the original joining path or, later, the previous step. The sum of the transfer factors is at least $d-18f-2$, since multiplying the three matrices starting from the identity loses at most $6f$ in total per multiplication by the row deficits and deleting one end row and column costs at most two. After $r$ moves the final ends determine the nonbacktracking length-$k$ path formed by the two end histories and original joining path. Indeed this path used a nonbad edge. Now reverse each move. Knowing the previous first vertex $u$ and the next vertex in the moved sequence determines the previous second vertex $v$ as the unique repeat of $u$ adjacent to that next vertex. Continue along the sequence. Thus all positive histories give distinct final sequences, proving (3) since $nf^3$ is their unrestricted weight bound.

For a pair $x,y$ with $b=b_{xy}$ paths of length $k$, let $u_i,v_i$ be the vertices respectively $r$ steps from the two ends on path $i$, starting with $u_i$ on the $x$ side. For every ordered triple $i,j,l$ of distinct indices,
$$
 u_i,\ v_j,\ u_l,\ v_i
$$
is a sequence counted by the trace, since consecutive pairs are opposite on $2k$-cycles. Its ends are at distance $a$. The vertices $x,y$ are recovered as midpoints of the unique length-$2r$ paths between $u_i,u_l$ and between $v_j,v_i$, since $2r\le k-1$. Disjointness of path interiors then determines the three paths. Thus
$$
 \sum_{x,y} b_{xy}(b_{xy}-1)(b_{xy}-2)\le\operatorname{tr}(A_a E^3).
$$
There is at most one shorter walk, so $E_{xy}\le b_{xy}$. This proves (2) by $E_{xy}^2\le 2 E_{xy}+b_{xy}(b_{xy}-1)(b_{xy}-2)$ and $r\ge2$.

## 2. A restriction on quadratic approximations

Write $\mathcal A$ for averaging over the embeddings of a number field, allowing any common field containing the arguments.

**Lemma.** Suppose integer pairs $T,V$ with $|T|\to\infty$ satisfy
$$
 V=P(T)+D/T+B/T^2+O(|T|^{-3+\epsilon})
 \tag{4}
$$
for a polynomial $P$ of degree at most two, with all coefficients and $D,B$ real algebraic, and $\epsilon<1/2$. The coefficients of $P$ lie in a common field of degree at most two and $\mathcal A D=0$.

**Proof.** We first put infinitely many pairs on a fixed algebraic curve by [Schmidt's subspace theorem](https://pub.math.leidenuniv.nl/~evertsejh/Subspace.pdf#page=3). Use as coordinates of an integral vector all $T^j V^i$ with $2i+j\le N$, for a sufficiently large fixed $N$. They have size $O(|T|^N)$. Set $R=V-P(T)$. Changing the coordinates to $T^jR^i$ is invertible by triangularity.

If $D\ne0$, put
$$
 Y=TR-D-(B/D)R=O(|T|^{-2+\epsilon}).
$$
Use the linear forms in the original coordinates given by
$$
 T^{j-l} R^{i-l}Y^l,\qquad l=\min(i,j).
$$
These have leading terms $T^j R^i$ by weighted degree with weights one and two. Thus the forms are independent. Taking $0<\epsilon<1/2$ by increasing it if necessary, each is bounded by a constant times $|T|$ to the power
$$
 j-i-(2-\epsilon)l.
$$
The mean exponent divided by $N$ tends to $1/6-(2-\epsilon)/9<0$. Indeed over the triangle $x,y\ge0$, $2x+y\le1$, the means of $x,y$ are $1/6,1/3$ and that of $\min(x,y)$ is $\int_0^{1/3}(1-3u)^2\,du=1/9$, by translating the smaller triangles. The lattice averages converge by Riemann sums.

If $D=0$, use $Y=T^2R-B=O(|T|^{-1+\epsilon})$, $l=\min(i,\lfloor j/2\rfloor)$ and the independent forms $T^{j-2l} R^{i-l} Y^l$. The exponents are now $j-2i-(1-\epsilon)l$ with strictly negative limiting normalized mean as well.

Thus for large fixed $N$ the product of the absolute values of the forms is bounded by a negative power of the norm of the integral vector. The subspace theorem gives finitely many proper rational subspaces covering the vectors apart from finitely many exceptions. We get a nonzero polynomial relation for infinitely many pairs. Choose an absolutely irreducible component with infinitely many pairs. It is defined over $\mathbf Q$ because any distinct conjugate would intersect it in only finitely many points.

By [Siegel's theorem, as stated by Bilu, Fuchs, Luca and Pintér, Theorem S](https://real.mtak.hu/10012/1/dectcf50305.pdf#page=8), there are at most two geometric points at infinity on the smooth projective model, counting all poles of either coordinate. Pass to a subsequence tending to a fixed such point where $T$ has a pole. In the Puiseux series for $V$ in $1/T$ there, the coefficients through $T^{-2}$ agree with (4) and the intermediate fractional powers vanish, by uniqueness of an asymptotic expansion along the subsequence. Indeed take a local parameter $u$ with $T^{-1}=u^e$, $e$ the pole order, and use the Laurent expansion. These integral-power coefficients are fixed by every automorphism stabilizing the point. Equivalently they are the successive residue values obtained by subtracting higher terms and rescaling by integral powers of $T$. Thus the field of these coefficients has degree at most two.

If $P$ is rational, $V-P(T)$ has bounded denominators and tends to zero, giving $D=0$. Otherwise there are two conjugate points at infinity, both poles of $T$ with the same order $e$. The function field trace of $V$ over $\overline{\mathbf Q}(T)$ has no finite pole, hence is a polynomial. Its $T^{-1}$ coefficient is $e$ times the sum of $D$ and its conjugate, by summing the series over the $e$ branches at each pole of $T$. This proves the lemma. $\square$

## 3. Spectral reduction

Fix $k\ge6$ and put $z=d-1$. We consider three hypothetical sequences as $d\to\infty$.

1. Diameter at most $k$, maximum degree at most $d$, defect $o(d)$.
2. The same conditions with defect at most $d^\rho$, $\rho$ as in (1).
3. Girth at least $2k+1$, minimum degree at least $d$, excess at most $d^{2\rho}$.

In the first case set $\rho=1/2$. This satisfies (1), since $\delta_K>1/(k(k-1))$. For the three exceptional $K$ this follows by substitution. Otherwise $h\ge2$ since $K\ge7$ and the only such $K$ with $\varphi(K)\le4$ are $8,10,12$ by the totient formula. Thus $\delta_K\ge 1/(4K)>1/(k(k-1))$. Also $\rho_k^*<k/6$ since $\delta_K\le1/(2K)$, and $h\to\infty$ as $K\to\infty$, proving the asymptotic assertion in the theorem.

Write $f=|M(d,k)-n|$. The graphs are $d$-regular by counting nonbacktracking walks from a vertex with degree deviating from $d$, since $f=o(d^{k-1})$. The girth is at least $k$. Indeed in the diameter cases a shortest cycle of length below $k$ would give two arcs of lengths at most $\lceil k/2\rceil$. Append to each the same nonbacktracking extensions of length $\lfloor k/2\rfloor$, starting off the cycle. The two families have different initial edges and give at least $(d-2)z^{\lfloor k/2\rfloor-1}$ pairs of duplicated walks. Even if several pairs have the same endpoint they cost at least one unit of defect per pair.

Write $P_0=1$, $P_1=X$, $P_j=XP_{j-1}-zP_{j-2}$, $F=P_k+P_{k-1}$. The sum of the nonbacktracking walk matrices through length $k$ is $F(A)$, since at lengths $j\ge2$ the individual matrices are $P_j(A)-P_{j-2}(A)$ by subtracting immediate reversals. For diameter take $E=F(A)-J$ as in §1 and for girth take $E=J-F(A)$, where $J$ is all ones. Both matrices are symmetric nonnegative of row sum $f$. Over the $n-1$ adjacency eigenvalues perpendicular to the constants put $\mu=F(\lambda)$. Then
$$
 |\mu|\le f,\qquad
 \sum_\lambda\mu^2\le \operatorname{tr}(E^2)\ll n d^{2\rho}.
 \tag{5}
$$
The second bound follows from (2) in the first case, the row sum in the second case, and the zero-one property in the third case.

Write $t=z^{-1/2}$ and $p_j(Y)=t^jP_j(Y/t)$. By the determinant-one recurrence in [GLn, Chebyshev traces](https://github.com/constantterm/gln/blob/2e2c0bfdd88ec0fd0bc137d3b503558aeb2d7474/Reciprocity/FontaineMazur/SatoTate/RankTwo/ChebyshevTraces.lean),
$$
 p_j(2\cos\theta)=\sin((j+1)\theta)/\sin\theta .
$$
Indeed the geometric sum of the monomials of degree $j$ in $e^{i\theta},e^{-i\theta}$ satisfies the same recurrence. For $1\le i\le k$ write
$$
 \theta_i=\pi i/K,\quad \alpha_i=2\cos\theta_i,\quad
 u_i=\alpha_i^2,\quad h_i=4-u_i,\qquad
 c_i=h_i/(2K)=(1-\cos(2\theta_i))/K .
$$
The $\alpha_i$ are the simple roots of $p=p_k$. With $g=p_{k-1}$, let $\xi_i$ be $1/t$ times the root near $\alpha_i$ of $p(Y)+t g(Y)$. These are the roots of $F$. Assigning each $\lambda$ to its closest root yields
$$
 |\lambda-\xi_i|\ll |\mu| z^{-(k-1)/2}
 \tag{6}
$$
by the separation of the other roots. The proportions of eigenvalues in these clusters tend to $c=(c_i)_i$. Indeed the normalized moments through order $k-1$ of $A/\sqrt z$ tend to those at the endpoint of a path on $k$ vertices. Each contributing closed walk reduces to the empty walk by girth. For each possible distance sequence on the tree every step out has $d$ or $z$ choices and each return one choice, so after normalization the sequence contributes $1+o(1)$. The constant mode is negligible since $n\sim d^k$. The path has the eigenvectors with coordinates $\sqrt{2/K}\sin(j\theta_i)$, of eigenvalues $\alpha_i$ and squared first entries $c_i$. As $f=o(z^{k/2})$, (6) and invertibility of the Vandermonde matrix give the asserted proportions.

The centers have convergent expansions
$$
 \xi_i=\alpha_i/t-c_i+w_i t+e_i t^2+O(t^3),\quad
 w_i=\beta\alpha_i c_i,\quad e_i=\gamma c_i(1-u_i),
$$
$$
 \beta=\frac{2K-3}{4K},\qquad
 \gamma=\frac{(K-1)(K-2)}{3K^2}.
 \tag{7}
$$
Here and below further coefficients are algebraic by simple-root recursion. To check the formulas, suppress the index and evaluate all derivatives at $\alpha$. Equate coefficients of $t,t^2,t^3$ in the root equation as in [the radius-five argument](../LinearMooreGaps/Radius.md), obtaining
$$
 p'c=g,\qquad p'w=g'c-p''c^2/2,\qquad
 p'e=p''cw+p'''c^3/6-g'w-g''c^2/2 .
$$
Substitution gives (7) using
$$
 g(Y)=\frac{(4-Y^2)p'(Y)+kYp(Y)}{2K},\qquad
 (4-Y^2)p_j''(Y)-3Yp_j'(Y)+j(j+2)p_j(Y)=0
$$
from the sine formula.

## 4. Removing large factors

Choose $\rho<\sigma<\rho_k^*$. Discard from the monic irreducible factors $Q$ over $\mathbf Q$ of $\det(XI-A)/(X-d)$ those for which the average of $1+\mu^2$ over their roots exceeds $d^{2\sigma}$. This discards $o(n)$ eigenvalues with multiplicities by (5). Let $v_Q$ be the vector of cluster proportions of the roots of $Q$, with $b=\deg Q$.

For factors of degree tending to infinity the discriminant estimate gives
$$
 \limsup\|v_Q\|^2\le\frac1{k-2\sigma}.
 \tag{8}
$$
Indeed the fraction of ordered pairs of roots that are distinct but in the same cluster is $B=\|v_Q\|^2-1/b\ge 1/k-1/b$, with denominator $b^2$. Their root mean square difference is $O(d^{\sigma-(k-1)/2})$ by (6), since each root occurs at most $2b$ times. Other differences are $O(\sqrt d)$. Bounding the geometric mean by the root mean square in the first group, then taking logarithms of the nonzero integral discriminant, gives
$$
 0\le \tfrac12(1-(k-2\sigma)B)\log d+O(1).
$$

Choose a fixed large degree cutoff so that for all remaining factors above that cutoff, eventually
$$
 \|v_Q-\mathbf u\|^2\le \delta'<\delta_K,\qquad \mathbf u=(1/k,\ldots,1/k).
 \tag{9}
$$
Indeed take $\delta'$ strictly between $1/(k-2\sigma)-1/k$ and $\delta_K$ using (1) and apply (8). Call the others small. On a subsequence the finite set of cluster count vectors of small factors is fixed. Write $W$ for the real span of these count vectors.

We shall prove
$$
 \operatorname{dist}(c,W+\mathbf R\mathbf u)^2\ge\delta_K .
 \tag{10}
$$
This suffices. In fact the weighted average of all the $v_Q$, with weights $b\,\operatorname{mult}(Q)/(n-1)$, tends to $c$. Distance to a subspace is convex, so (9) would give an upper bound $\sqrt{\delta'}$ on the distance in (10).

## 5. Restrictions on the small factors

Let $v=(v_i)$ be any integer linear combination of their fixed count vectors. Choose one representative factor of each type along the sequence, and take the same integer combinations of the sums of the roots and of their squares. The resulting values $T,Y$ are integers. Define the following linear forms in $v$, with summation over $i$.
$$
 \begin{gathered}
 L=\sum v_i\alpha_i,\quad R=\sum v_i u_i,\quad
 \tau=-\sum v_i c_i,\quad B=\sum v_i w_i,\quad X=\sum v_i e_i,\\
 H=-2\sum v_i\alpha_i c_i,\qquad
 P=2\sum v_i(\alpha_i e_i-c_i w_i).
 \end{gathered}
$$
Put $x=\sqrt z$. Equations (6)–(7) give
$$
 T=Lx+\tau+B/x+X/x^2+\cdots,\qquad
 Y=R x^2+H x+J+P/x+\cdots ,
 \tag{11}
$$
where $J$ is a fixed algebraic constant. More precisely $T$ has the expansion through $x^{-3}$ with error $O(x^{-4+\epsilon})$, and $Y$ through $x^{-2}$ with error $O(x^{-3+\epsilon})$, for some $\epsilon<1/2$. Indeed each small-factor $|\mu|\ll d^\sigma$ by bounded degree. The resulting error in $T$ is $O(x^{1-k+2\sigma})$. For $k\ge7$ use $\sigma< k/6$, and for $k=6$ use $\sigma<\rho_6^*=2/3$. The error for $Y$ costs just one additional power of $x$.

If $L=0$, then $T$ stabilizes, $\tau$ is integral and $B=X=0$. Otherwise express $z=x^2$ and $Y$ in terms of $T$ by series inversion. In particular
$$
 \begin{aligned}
 z&=(T-\tau)^2/L^2-2B/L-2X/T+O(T^{-2}),\\
 Y&=Rz+(H/L)(T-\tau)+J+(PL-HB)/T+O(T^{-2}).
 \end{aligned}
$$
Both expansions continue through $T^{-2}$ with error as in (4), since $L\ne0$ and $x\asymp |T|$. For instance, substitute a trial series beginning with $(T-\tau)/L$ in the first expression of (11) and solve successively for the coefficients through $T^{-3}$. The derivative of that truncated expression in $x$ tends to $L$, so the inversion error is $O(|T|^{-4+\epsilon})$.

Apply §2 to the pairs $(T,z)$ and $(T,Y)$. From the leading and linear coefficients for $z$, $\tau$ has degree at most two. From the coefficients of $1/T$ we have
$$
 \mathcal A X=0,\qquad
 \mathcal A(2R X-PL+HB)=0 .
 \tag{12}
$$
These conclusions also hold in the case $L=0$ by the preceding observations.

All the numbers $\tau$ for the integral combinations lie in **one** field of degree at most two. Otherwise some two would generate distinct quadratic fields, and their sum would have degree four by the independent conjugations. Moreover (12) consists of linear and quadratic identities on the integer span of the chosen count vectors. Averaging means applying the embeddings to coefficients, so the identities extend by polynomial uniqueness to real $v\in W$. They hold also on $W+\mathbf R\mathbf u$. To see this, include the all-ones count vector among the generators from the outset. The roots of $F$ itself give integral power sums for this vector with zero error in (6).

## 6. Projection off the small factors

The field generated by the $c_i$ is the real cyclotomic field of order $K$, of degree $m=\varphi(K)/2$. Let $G$ be the subgroup of its Galois group fixing all the $\tau$ in §5. Its order is at least $h=m/\gcd(m,2)$. All vectors $c-gc$ for $g\in G$ annihilate $W+\mathbf R\mathbf u$.

Write $c^{(a)}_i=(1-\cos(2a\theta_i))/K$ for the conjugates, with $a$ a unit modulo $K$ up to sign. Their squared norms are $3/(2K)$ and distinct ones have inner product $1/K$. Indeed one can include $i=0$ in the sums and use character orthogonality. Consequently, with $\bar c$ the average over $G$,
$$
 (c-\bar c)\cdot c=\|c-\bar c\|^2=\frac{1-1/|G|}{2K}.
$$
This proves (10) for $K\notin\{8,10,12\}$.

## 7. Three quadratic cases

Suppose $K=8,10,12$. In this section $\bar c$ denotes the **full** Galois average. Write $c'=c-\bar c$, so $\|c'\|^2=1/(4K)$. Define
$$
 E_i=(4-u_i)(1-u_i),\quad E(v)=\sum v_i E_i,\quad
 M=\sum v_i\alpha_i h_i,\quad N=\sum v_i\alpha_i h_i^2,\quad
 \epsilon_0=\frac{\beta}{2K\gamma}.
$$
Here $E_i$ are scalars unrelated to the walk matrix. We have $0<\epsilon_0<1/5$. Substituting (7) into (12) gives for every $v\in W+\mathbf R\mathbf u$
$$
 \bar E\cdot v=0,\qquad
 -\mathcal A(R E(v))=
 \mathcal A\big[L(3M-(1-\epsilon_0)N)-\epsilon_0 M^2\big],
 \tag{13}
$$
where $\bar E_i=\mathcal A E_i$. All signs of the $\alpha_i$ are included in taking embeddings of the real cyclotomic field of order $2K$.

The table lists the possible $u_i$. The value zero occurs once and each other value twice, once for each sign of $\alpha_i$.
$$
\begin{array}{c|c|c|c}
 K & u_i\ \text{in groups} & \bar E_i\ \text{in those groups} &\|\bar E\|^2\\ \hline
 8&0,\ 2,\ 2\pm\sqrt2 &4,-2,0&24\\
10&0,\ (3\pm\sqrt5)/2,\ (5\pm\sqrt5)/2&4,0,-1&20\\
12&0,\ 1,\ 2,\ 3,\ 2\pm\sqrt3&4,0,-2,-2,1&36
\end{array}
$$
These follow from $u_i=2+2\cos(2\theta_i)$. In all three cases $c\cdot\bar E=1/2$.

Let $d_j$ be the difference of the two entries of $v$ at each positive value $u_j$, in the order positive $\alpha$ minus negative $\alpha$, and put $D_2=\sum_j d_j^2$. The right side of (13) is at most $20D_2$. Indeed in each embedding the coefficient vectors in the $d_j$ for $L$ and $3M-(1-\epsilon_0)N$ have squared norms
$$
 K-2,\qquad K(18-30(1-\epsilon_0)+14(1-\epsilon_0)^2)\le3K .
$$
For the second formula the sums of $u_j h_j^b$ over positive values for $b=2,3,4$ are $2K,5K,14K$, by expanding $u_j=2+2\cos(2\theta_j)$ and $h_j=2-2\cos(2\theta_j)$ and taking constant terms. The frequencies are less than $K$, the term at index zero vanishes and opposite signs contribute equally. Cauchy–Schwarz gives the bound since $\sqrt{3K(K-2)}<20$.

For $K=8$ we use the better bound $4D_2$. In the averaged quadratic form, products between $\sqrt2$ and $\sqrt{2\pm\sqrt2}$ vanish by the automorphism changing both nested radical signs and fixing $\sqrt2$. The mixed term between the two nested radicals contains their product $\sqrt2$ times a rational number, since the remaining coefficient is symmetric in $2\pm\sqrt2$. It averages to zero too. Each diagonal coefficient is $-\mathcal A(u_j E_j)$, giving $4$ at $2$ and $2$ at the other two values.

For a conjugate pair of irrational $u$ values, denote by $\Delta$ the sum of the entries of $v$ at the smaller value minus the sum at the larger. For $K=10$ use $\Delta_1,\Delta_2$ in table order. Consider the subspace $U$ spanned by the coefficient vectors of these differences and all the $d_j$. They are orthogonal, of squared norms four for $\Delta$ and two for $d_j$. Write $v_U$ for the orthogonal projection. The space $U$ is perpendicular to $\bar E$, and $c_U=c'$. Thus
$$
 \|c-v\|^2\ge \frac{1}{4\|\bar E\|^2}+\|c'-v_U\|^2 .
 \tag{14}
$$
Whenever $(c'\cdot v)^2\le C\|v_U\|^2$, the second term is at least $1/(4K)-C$ by completing the square.

For $K=8,12$ respectively put $b=2,3$ and $C_0=4,20$. In both cases $E(v)=\sqrt b\,\Delta$ by the first equation of (13), while $R-\mathcal A R=-\sqrt b\,\Delta$. Thus (13) gives $b\Delta^2\le C_0 D_2$. Consequently
$$
 \|v_U\|^2\ge\left(\tfrac14+\tfrac{b}{2C_0}\right)\Delta^2,
 \qquad c'\cdot v=\frac{\sqrt b}{2K}\Delta.
$$
The right side of (14) is therefore at least
$$
 \frac{1}{4\|\bar E\|^2}+\frac1{4K}
 -\frac{b}{4K^2(1/4+b/(2C_0))}.
$$
For $K=8$ this is $1/96+1/64>1/40$, and for $K=12$ it is $1/144+1/208>1/90$.

Finally let $K=10$ and $S=\Delta_1+\Delta_2$. Now $E(v)=\sqrt5\,\Delta_1$ and $R-\mathcal A R=-(\sqrt5/2)S$. Thus $(5/2)\Delta_1 S\le20D_2$. This implies
$$
 \|v_U\|^2=\tfrac14(\Delta_1^2+\Delta_2^2)+D_2/2
 \ge\tfrac14(\Delta_1^2+(S-\Delta_1)^2)+\Delta_1 S/16
 \ge \tfrac3{20} S^2 .
$$
Since $c'\cdot v=\sqrt5 S/40$, (14) gives
$$
 \|c-v\|^2\ge 1/80+1/40-\frac{5}{40^2(3/20)}=1/60 .
$$
This proves (10) in all remaining cases, finishing the proof.
